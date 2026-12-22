import "jsr:@supabase/functions-js/edge-runtime.d.ts";
import { createClient } from "npm:@supabase/supabase-js@2";

const corsHeaders = {
  "Access-Control-Allow-Origin": "*",
  "Access-Control-Allow-Headers": "authorization, x-client-info, apikey, content-type",
};

function jsonResponse(body: unknown, status = 200) {
  return new Response(JSON.stringify(body), {
    status,
    headers: { ...corsHeaders, "Content-Type": "application/json" },
  });
}

async function listAllUserPaths(
  adminClient: ReturnType<typeof createClient>,
  prefix: string,
): Promise<string[]> {
  const paths: string[] = [];
  let offset = 0;
  const pageSize = 100;

  while (true) {
    const { data, error } = await adminClient.storage
      .from("note-uploads")
      .list(prefix, { limit: pageSize, offset });
    if (error || !data || data.length === 0) break;

    for (const entry of data) {
      const fullPath = `${prefix}/${entry.name}`;
      if (entry.id === null) {
        // Folder entry — recurse.
        const nested = await listAllUserPaths(adminClient, fullPath);
        paths.push(...nested);
      } else {
        paths.push(fullPath);
      }
    }
    if (data.length < pageSize) break;
    offset += pageSize;
  }
  return paths;
}

Deno.serve(async (req: Request) => {
  if (req.method === "OPTIONS") {
    return new Response("ok", { headers: corsHeaders });
  }
  if (req.method !== "POST") {
    return jsonResponse({ error: "METHOD_NOT_ALLOWED" }, 405);
  }

  const authHeader = req.headers.get("Authorization");
  if (!authHeader?.startsWith("Bearer ")) {
    return jsonResponse({ error: "UNAUTHORIZED" }, 401);
  }
  const jwt = authHeader.replace("Bearer ", "").trim();

  const supabaseUrl = Deno.env.get("SUPABASE_URL") ?? "";
  const supabaseAnon = Deno.env.get("SUPABASE_ANON_KEY") ?? "";
  const serviceRoleKey = Deno.env.get("SUPABASE_SERVICE_ROLE_KEY") ?? "";

  const userClient = createClient(supabaseUrl, supabaseAnon, {
    global: { headers: { Authorization: authHeader } },
  });
  const { data: userData, error: userErr } = await userClient.auth.getUser(jwt);
  if (userErr || !userData.user) {
    return jsonResponse({ error: "UNAUTHORIZED" }, 401);
  }
  const userId = userData.user.id;
  const adminClient = createClient(supabaseUrl, serviceRoleKey);

  // 1. Delete all Storage files under {userId}/ in batches of 100
  const filePaths = await listAllUserPaths(adminClient, userId);
  for (let i = 0; i < filePaths.length; i += 100) {
    const batch = filePaths.slice(i, i + 100);
    await adminClient.storage.from("note-uploads").remove(batch);
  }

  // 2. Revoke all active sessions before deleting auth user
  try {
    await adminClient.auth.admin.signOut(jwt, "global");
  } catch (_) {
    // Non-fatal if session already revoked
  }

  // 3. Delete user row (cascades cleanly across all 20 public.* tables)
  const { error: deleteErr } = await adminClient.auth.admin.deleteUser(userId);
  if (deleteErr) {
    return jsonResponse({ error: "DELETE_FAILED", message: deleteErr.message }, 500);
  }

  return jsonResponse({ deleted: true, files_removed: filePaths.length });
});
