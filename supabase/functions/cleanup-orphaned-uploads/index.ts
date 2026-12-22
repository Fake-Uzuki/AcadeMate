import "jsr:@supabase/functions-js/edge-runtime.d.ts";
import { createClient } from "npm:@supabase/supabase-js@2";

async function listAllObjects(
  adminClient: ReturnType<typeof createClient>,
  prefix = "",
): Promise<Array<{ path: string; created_at?: string }>> {
  const results: Array<{ path: string; created_at?: string }> = [];
  let offset = 0;

  while (true) {
    const { data, error } = await adminClient.storage
      .from("note-uploads")
      .list(prefix, { limit: 100, offset });
    if (error || !data || data.length === 0) break;

    for (const item of data) {
      const fullPath = prefix ? `${prefix}/${item.name}` : item.name;
      if (item.id === null) {
        const nested = await listAllObjects(adminClient, fullPath);
        results.push(...nested);
      } else {
        results.push({ path: fullPath, created_at: item.created_at });
      }
    }
    if (data.length < 100) break;
    offset += 100;
  }
  return results;
}

Deno.serve(async (req: Request) => {
  const serviceRoleKey = Deno.env.get("SUPABASE_SERVICE_ROLE_KEY") ?? "";
  const authHeader = req.headers.get("Authorization") ?? "";
  if (!serviceRoleKey || authHeader !== `Bearer ${serviceRoleKey}`) {
    return new Response(JSON.stringify({ error: "FORBIDDEN" }), {
      status: 403,
      headers: { "Content-Type": "application/json" },
    });
  }

  const supabaseUrl = Deno.env.get("SUPABASE_URL") ?? "";
  const adminClient = createClient(supabaseUrl, serviceRoleKey);

  const cutoffMs = Date.now() - 24 * 60 * 60 * 1000;
  const allObjects = await listAllObjects(adminClient);
  const { data: noteRefs } = await adminClient
    .from("notes")
    .select("storage_path")
    .not("storage_path", "is", null);

  const referenced = new Set((noteRefs ?? []).map((r) => r.storage_path as string));
  const orphans = allObjects
    .filter((o) => {
      if (referenced.has(o.path)) return false;
      const createdMs = o.created_at ? Date.parse(o.created_at) : 0;
      return createdMs > 0 && createdMs < cutoffMs;
    })
    .map((o) => o.path);

  for (let i = 0; i < orphans.length; i += 100) {
    await adminClient.storage.from("note-uploads").remove(orphans.slice(i, i + 100));
  }

  return new Response(
    JSON.stringify({ scanned: allObjects.length, removed: orphans.length }),
    { headers: { "Content-Type": "application/json" } },
  );
});
