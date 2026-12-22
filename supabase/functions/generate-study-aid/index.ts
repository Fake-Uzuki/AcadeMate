import "jsr:@supabase/functions-js/edge-runtime.d.ts";
import { createClient } from "npm:@supabase/supabase-js@2";

const corsHeaders = {
  "Access-Control-Allow-Origin": "*",
  "Access-Control-Allow-Headers": "authorization, x-client-info, apikey, content-type",
};

const MODEL = "gemini-2.5-flash";
const MAX_TEXT_CHARS = 120000;
const MAX_FILE_BYTES = 10485760;

interface GenerateRequest {
  request_id: string;
  note_id: string;
  outputs: Array<"summary" | "flashcards" | "quiz">;
  length_preset: "short" | "medium" | "detailed";
  language: string;
  flashcard_count?: number;
  quiz_count?: number;
  question_types?: Array<"mcq" | "true_false" | "short_answer">;
}

function jsonResponse(body: unknown, status = 200) {
  return new Response(JSON.stringify(body), {
    status,
    headers: { ...corsHeaders, "Content-Type": "application/json" },
  });
}

function detectMagicMime(bytes: Uint8Array): string | null {
  if (bytes.length >= 4 && bytes[0] === 0x25 && bytes[1] === 0x50 && bytes[2] === 0x44 && bytes[3] === 0x46) {
    return "application/pdf";
  }
  if (bytes.length >= 3 && bytes[0] === 0xff && bytes[1] === 0xd8 && bytes[2] === 0xff) {
    return "image/jpeg";
  }
  if (bytes.length >= 8 && bytes[0] === 0x89 && bytes[1] === 0x50 && bytes[2] === 0x4e && bytes[3] === 0x47) {
    return "image/png";
  }
  if (
    bytes.length >= 12 &&
    bytes[0] === 0x52 && bytes[1] === 0x49 && bytes[2] === 0x46 && bytes[3] === 0x46 &&
    bytes[8] === 0x57 && bytes[9] === 0x45 && bytes[10] === 0x42 && bytes[11] === 0x50
  ) {
    return "image/webp";
  }
  return null;
}

function toBase64(bytes: Uint8Array): string {
  let binary = "";
  const chunk = 0x8000;
  for (let i = 0; i < bytes.length; i += chunk) {
    binary += String.fromCharCode(...bytes.subarray(i, i + chunk));
  }
  return btoa(binary);
}

function validateGeneratedPayload(
  data: unknown,
  outputs: string[],
): { ok: true; value: Record<string, unknown> } | { ok: false; error: string } {
  if (!data || typeof data !== "object") {
    return { ok: false, error: "Root response must be a JSON object." };
  }
  const obj = data as Record<string, unknown>;

  if (obj.readable === false) {
    return { ok: false, error: "UNREADABLE_IMAGE" };
  }

  if (outputs.includes("summary")) {
    const s = obj.summary as Record<string, unknown> | undefined;
    if (!s || typeof s !== "object") return { ok: false, error: "Missing summary object." };
    if (typeof s.title !== "string" || s.title.trim().length < 1) return { ok: false, error: "Invalid summary.title." };
    if (typeof s.summary_markdown !== "string" || s.summary_markdown.trim().length < 20) {
      return { ok: false, error: "Invalid summary.summary_markdown." };
    }
    if (!Array.isArray(s.key_concepts) || s.key_concepts.length < 1) {
      return { ok: false, error: "summary.key_concepts must be a non-empty array." };
    }
    if (!Array.isArray(s.takeaways) || s.takeaways.length < 1) {
      return { ok: false, error: "summary.takeaways must be a non-empty array." };
    }
  }

  if (outputs.includes("flashcards")) {
    const f = obj.flashcards as Record<string, unknown> | undefined;
    if (!f || typeof f !== "object") return { ok: false, error: "Missing flashcards object." };
    if (typeof f.suggested_deck_title !== "string" || !f.suggested_deck_title.trim()) {
      return { ok: false, error: "Invalid flashcards.suggested_deck_title." };
    }
    if (!Array.isArray(f.cards) || f.cards.length < 1 || f.cards.length > 30) {
      return { ok: false, error: "flashcards.cards must contain 1..30 items." };
    }
    for (const c of f.cards) {
      const card = c as Record<string, unknown>;
      if (typeof card.front !== "string" || !card.front.trim() || typeof card.back !== "string" || !card.back.trim()) {
        return { ok: false, error: "Each flashcard requires non-empty front and back strings." };
      }
    }
  }

  if (outputs.includes("quiz")) {
    const qz = obj.quiz as Record<string, unknown> | undefined;
    if (!qz || typeof qz !== "object") return { ok: false, error: "Missing quiz object." };
    if (typeof qz.suggested_quiz_title !== "string" || !qz.suggested_quiz_title.trim()) {
      return { ok: false, error: "Invalid quiz.suggested_quiz_title." };
    }
    if (!Array.isArray(qz.questions) || qz.questions.length < 1 || qz.questions.length > 20) {
      return { ok: false, error: "quiz.questions must contain 1..20 items." };
    }
    for (const item of qz.questions) {
      const q = item as Record<string, unknown>;
      const qType = q.question_type;
      if (typeof q.prompt !== "string" || !q.prompt.trim()) return { ok: false, error: "Invalid question prompt." };
      if (typeof q.explanation !== "string" || !q.explanation.trim()) {
        return { ok: false, error: "Each question requires explanation." };
      }
      if (qType === "mcq") {
        if (!Array.isArray(q.options) || q.options.length !== 4 || new Set(q.options.map((x) => String(x).trim())).size !== 4) {
          return { ok: false, error: "MCQ must have exactly 4 distinct options." };
        }
        if (typeof q.correct_option_index !== "number" || q.correct_option_index < 0 || q.correct_option_index > 3) {
          return { ok: false, error: "MCQ correct_option_index must be 0..3." };
        }
      } else if (qType === "true_false") {
        if (!Array.isArray(q.options) || q.options.length !== 2) {
          return { ok: false, error: "true_false must have 2 options [True, False]." };
        }
        if (q.correct_option_index !== 0 && q.correct_option_index !== 1) {
          return { ok: false, error: "true_false correct_option_index must be 0 or 1." };
        }
      } else if (qType === "short_answer") {
        if (!Array.isArray(q.accepted_answers) || q.accepted_answers.length < 1) {
          return { ok: false, error: "short_answer requires >= 1 accepted_answers." };
        }
      } else {
        return { ok: false, error: `Unsupported question_type: ${String(qType)}` };
      }
    }
  }

  return { ok: true, value: obj };
}

async function callGeminiWithRetries(
  apiKey: string,
  parts: Array<Record<string, unknown>>,
  temperature: number,
): Promise<{ text: string; promptTokens: number; completionTokens: number }> {
  const endpoint = `https://generativelanguage.googleapis.com/v1beta/models/${MODEL}:generateContent?key=${apiKey}`;
  let lastError = "Gemini API failed";

  for (let attempt = 0; attempt < 3; attempt++) {
    const controller = new AbortController();
    const timeout = setTimeout(() => controller.abort(), 45000);
    try {
      const res = await fetch(endpoint, {
        method: "POST",
        signal: controller.signal,
        headers: { "Content-Type": "application/json" },
        body: JSON.stringify({
          contents: [{ role: "user", parts }],
          generationConfig: {
            responseMimeType: "application/json",
            temperature,
          },
        }),
      });
      clearTimeout(timeout);

      if (res.status === 429 || res.status === 503) {
        lastError = `Upstream HTTP ${res.status}`;
        await new Promise((r) => setTimeout(r, attempt === 0 ? 1500 : 3000));
        continue;
      }
      if (!res.ok) {
        const errBody = await res.text();
        throw new Error(`Gemini error ${res.status}: ${errBody.slice(0, 200)}`);
      }

      const payload = await res.json();
      const text = payload?.candidates?.[0]?.content?.parts?.[0]?.text ?? "";
      const usage = payload?.usageMetadata ?? {};
      return {
        text,
        promptTokens: Number(usage.promptTokenCount ?? 0),
        completionTokens: Number(usage.candidatesTokenCount ?? 0),
      };
    } catch (err) {
      clearTimeout(timeout);
      lastError = err instanceof Error ? err.message : String(err);
      if (attempt < 2) {
        await new Promise((r) => setTimeout(r, attempt === 0 ? 1500 : 3000));
      }
    }
  }
  throw new Error(lastError);
}

Deno.serve(async (req: Request) => {
  if (req.method === "OPTIONS") {
    return new Response("ok", { headers: corsHeaders });
  }
  if (req.method !== "POST") {
    return jsonResponse({ error: "METHOD_NOT_ALLOWED" }, 405);
  }

  const startedAt = Date.now();
  const authHeader = req.headers.get("Authorization");
  if (!authHeader?.startsWith("Bearer ")) {
    return jsonResponse({ error: "UNAUTHORIZED" }, 401);
  }
  const token = authHeader.replace("Bearer ", "").trim();

  const supabaseUrl = Deno.env.get("SUPABASE_URL") ?? "";
  const supabaseAnon = Deno.env.get("SUPABASE_ANON_KEY") ?? "";
  const serviceRoleKey = Deno.env.get("SUPABASE_SERVICE_ROLE_KEY") ?? "";
  const geminiKey = Deno.env.get("GEMINI_API_KEY") ?? "";

  const userClient = createClient(supabaseUrl, supabaseAnon, {
    global: { headers: { Authorization: authHeader } },
  });
  const { data: userData, error: userErr } = await userClient.auth.getUser(token);
  if (userErr || !userData.user) {
    return jsonResponse({ error: "UNAUTHORIZED" }, 401);
  }
  const userId = userData.user.id;

  let body: GenerateRequest;
  try {
    body = await req.json();
  } catch {
    return jsonResponse({ error: "INVALID_JSON_BODY" }, 400);
  }

  const uuidRegex = /^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$/i;
  if (!uuidRegex.test(body.request_id ?? "") || !uuidRegex.test(body.note_id ?? "")) {
    return jsonResponse({ error: "INVALID_IDS" }, 400);
  }

  const validOutputs = (body.outputs ?? []).filter((o) =>
    ["summary", "flashcards", "quiz"].includes(o),
  );
  if (validOutputs.length === 0) {
    return jsonResponse({ error: "NO_OUTPUTS_SELECTED" }, 400);
  }

  const lengthPreset = ["short", "medium", "detailed"].includes(body.length_preset)
    ? body.length_preset
    : "medium";
  const flashcardCount = Math.min(30, Math.max(3, Number(body.flashcard_count ?? 8)));
  const quizCount = Math.min(20, Math.max(3, Number(body.quiz_count ?? 5)));
  const questionTypes = (body.question_types ?? ["mcq", "true_false"]).filter((t) =>
    ["mcq", "true_false", "short_answer"].includes(t),
  );

  // Check Gemini key early without consuming quota
  if (!geminiKey) {
    return jsonResponse(
      {
        error: "AI_NOT_CONFIGURED",
        message: "GEMINI_API_KEY is not configured in Supabase Edge Function secrets yet.",
      },
      503,
    );
  }

  // Fetch note under user RLS
  const { data: note, error: noteErr } = await userClient
    .from("notes")
    .select("*")
    .eq("id", body.note_id)
    .is("deleted_at", null)
    .maybeSingle();

  if (noteErr || !note) {
    return jsonResponse({ error: "NOTE_NOT_FOUND" }, 404);
  }

  const adminClient = createClient(supabaseUrl, serviceRoleKey);
  const operation = validOutputs.length > 1
    ? "bundle"
    : validOutputs[0] === "summary"
      ? "summarize"
      : validOutputs[0] === "flashcards"
        ? "generate_flashcards"
        : "generate_quiz";

  // Atomic quota & burst check
  const { data: quotaRows, error: quotaErr } = await adminClient.rpc("reserve_ai_quota", {
    p_user_id: userId,
    p_request_id: body.request_id,
    p_operation: operation,
    p_provider: "gemini",
    p_model: MODEL,
    p_note_id: note.id,
  });

  if (quotaErr || !quotaRows?.[0]) {
    return jsonResponse({ error: "QUOTA_CHECK_FAILED" }, 500);
  }

  const quota = quotaRows[0];
  if (!quota.allowed) {
    const status = quota.reason === "DUPLICATE_REQUEST" ? 409 : 429;
    return jsonResponse({ error: quota.reason, remaining_requests: quota.remaining_requests }, status);
  }
  const logId: string = quota.log_id;

  const markFailed = async (code: string, status = "failed", promptTokens = 0, completionTokens = 0) => {
    const cost = (promptTokens * 0.15 + completionTokens * 0.60) / 1_000_000;
    await adminClient.from("ai_usage_logs").update({
      status,
      error_code: code,
      prompt_tokens: promptTokens,
      completion_tokens: completionTokens,
      estimated_cost_usd: cost,
      latency_ms: Date.now() - startedAt,
    }).eq("id", logId);

    if (note.source_type !== "text") {
      // Non-destructive failure recovery: preserve uploaded file and note for 1-tap retry.
      await adminClient.from("notes").update({
        extraction_status: "failed",
        extraction_error: code,
      }).eq("id", note.id);
    }
  };

  try {
    const parts: Array<Record<string, unknown>> = [];

    if (note.source_type === "text") {
      const content = String(note.raw_content ?? "").trim();
      if (content.length < 50) {
        await markFailed("INPUT_TOO_SHORT");
        return jsonResponse({ error: "INPUT_TOO_SHORT", message: "Please provide at least 50 characters." }, 422);
      }
      if (content.length > MAX_TEXT_CHARS) {
        await markFailed("INPUT_TOO_LARGE");
        return jsonResponse({ error: "INPUT_TOO_LARGE", message: "Note exceeds 120,000 characters. Split it into smaller parts." }, 413);
      }
      parts.push({ text: `STUDY NOTES:\n${content}` });
    } else {
      if (!note.storage_path) {
        await markFailed("FILE_MISSING");
        return jsonResponse({ error: "FILE_MISSING" }, 422);
      }
      const { data: blob, error: dlErr } = await adminClient.storage
        .from("note-uploads")
        .download(note.storage_path);
      if (dlErr || !blob) {
        await markFailed("FILE_DOWNLOAD_FAILED");
        return jsonResponse({ error: "FILE_DOWNLOAD_FAILED" }, 422);
      }
      const bytes = new Uint8Array(await blob.arrayBuffer());
      if (bytes.byteLength > MAX_FILE_BYTES) {
        await markFailed("FILE_TOO_LARGE");
        return jsonResponse({ error: "FILE_TOO_LARGE" }, 413);
      }
      const verifiedMime = detectMagicMime(bytes);
      if (!verifiedMime) {
        await markFailed("UNSUPPORTED_FILE_FORMAT");
        return jsonResponse({ error: "UNSUPPORTED_FILE_FORMAT" }, 422);
      }
      parts.push({
        inlineData: {
          mimeType: verifiedMime,
          data: toBase64(bytes),
        },
      });
    }

    const promptInstruction = `You are AcadeMate, an academic study assistant.
Return ONLY valid JSON matching the exact schema requested below.
If the input image/PDF is blurry, blank, or completely illegible, return {"readable": false}.
Otherwise include "readable": true and "extracted_text" (brief cleaned transcription if source is PDF/image).
Language: ${body.language === "auto" ? "match the source note language" : body.language}.
Outputs requested: ${validOutputs.join(", ")}.
Summary length preset: ${lengthPreset} (short: 100-180 words, medium: 250-450 words, detailed: 600-1000 words).
Flashcard count: ${flashcardCount}.
Quiz count: ${quizCount}. Allowed question_type values: ${questionTypes.join(", ")}.

Schema:
{
  "readable": true,
  "extracted_text": "string or null",
  ${validOutputs.includes("summary") ? `"summary": { "title": "string", "detected_language": "string", "summary_markdown": "string", "key_concepts": [{"term":"string","definition":"string"}], "takeaways": ["string"] },` : ""}
  ${validOutputs.includes("flashcards") ? `"flashcards": { "suggested_deck_title": "string", "cards": [{"front":"string","back":"string","hint":"string or null"}] },` : ""}
  ${validOutputs.includes("quiz") ? `"quiz": { "suggested_quiz_title": "string", "questions": [{"question_type":"mcq|true_false|short_answer","prompt":"string","options":["4 strings for mcq","True","False for true_false", or null],"correct_option_index":0,"accepted_answers":["string for short_answer or null"],"explanation":"string"}] }` : ""}
}`;

    parts.push({ text: promptInstruction });

    let totalPromptTokens = 0;
    let totalCompletionTokens = 0;

    const first = await callGeminiWithRetries(geminiKey, parts, 0.2);
    totalPromptTokens += first.promptTokens;
    totalCompletionTokens += first.completionTokens;

    let parsed: unknown;
    let validation: { ok: true; value: Record<string, unknown> } | { ok: false; error: string };
    try {
      parsed = JSON.parse(first.text);
      validation = validateGeneratedPayload(parsed, validOutputs);
    } catch {
      validation = { ok: false, error: "Malformed JSON returned by model." };
    }

    if (!validation.ok && validation.error === "UNREADABLE_IMAGE") {
      await markFailed("UNREADABLE_IMAGE", "rejected_invalid_json", totalPromptTokens, totalCompletionTokens);
      return jsonResponse({ error: "UNREADABLE_IMAGE", message: "The uploaded file was too blurry or unreadable to extract text." }, 422);
    }

    // Max 1 automatic repair retry at temperature 0.0
    if (!validation.ok) {
      const repair = await callGeminiWithRetries(
        geminiKey,
        [
          ...parts,
          { text: `Your previous output failed validation with error: ${validation.error}\nPrevious output:\n${first.text}\nFix and return ONLY valid JSON.` },
        ],
        0.0,
      );
      totalPromptTokens += repair.promptTokens;
      totalCompletionTokens += repair.completionTokens;
      try {
        parsed = JSON.parse(repair.text);
        validation = validateGeneratedPayload(parsed, validOutputs);
      } catch {
        validation = { ok: false, error: "Malformed JSON after repair attempt." };
      }
    }

    if (!validation.ok) {
      await markFailed("AI_INVALID_OUTPUT", "rejected_invalid_json", totalPromptTokens, totalCompletionTokens);
      return jsonResponse({ error: "AI_INVALID_OUTPUT", message: validation.error }, 502);
    }

    const costUsd = (totalPromptTokens * 0.15 + totalCompletionTokens * 0.60) / 1_000_000;
    await adminClient.from("ai_usage_logs").update({
      status: "succeeded",
      prompt_tokens: totalPromptTokens,
      completion_tokens: totalCompletionTokens,
      estimated_cost_usd: costUsd,
      latency_ms: Date.now() - startedAt,
    }).eq("id", logId);

    const extractedText = typeof validation.value.extracted_text === "string"
      ? validation.value.extracted_text.slice(0, MAX_TEXT_CHARS)
      : null;

    if (note.source_type !== "text") {
      await adminClient.from("notes").update({
        extraction_status: "ready",
        extraction_error: null,
        raw_content: note.raw_content || extractedText,
      }).eq("id", note.id);
    }

    return jsonResponse({
      request_id: body.request_id,
      model_used: MODEL,
      prompt_tokens: totalPromptTokens,
      completion_tokens: totalCompletionTokens,
      estimated_cost_usd: costUsd,
      remaining_requests: quota.remaining_requests,
      preview: validation.value,
    });
  } catch (err) {
    const message = err instanceof Error ? err.message : String(err);
    await markFailed("AI_UPSTREAM_ERROR");
    return jsonResponse({ error: "AI_UPSTREAM_ERROR", message }, 502);
  }
});
