-- Migration 10: Public service-role wrapper for AI quota reservation and
-- authenticated storage upload quota check RPC.

create or replace function public.reserve_ai_quota(
  p_user_id uuid,
  p_request_id uuid,
  p_operation text,
  p_provider text,
  p_model text,
  p_note_id uuid default null
)
returns table (
  allowed boolean,
  reason text,
  remaining_requests integer,
  remaining_tokens integer,
  log_id uuid
)
language sql
security definer
set search_path = ''
as $$
  select * from private.reserve_ai_quota(
    p_user_id,
    p_request_id,
    p_operation,
    p_provider,
    p_model,
    p_note_id
  );
$$;

revoke all on function public.reserve_ai_quota(uuid, uuid, text, text, text, uuid)
  from public, anon, authenticated;
grant execute on function public.reserve_ai_quota(uuid, uuid, text, text, text, uuid)
  to service_role;

-- Authenticated caller checks whether uploading p_new_file_bytes is allowed.
-- Uses SECURITY INVOKER so RLS scopes all queries to auth.uid().
create or replace function public.check_my_upload_quota(
  p_new_file_bytes bigint
)
returns table (
  allowed boolean,
  reason text,
  used_bytes bigint,
  bytes_limit bigint,
  uploads_last_hour bigint
)
language plpgsql
security invoker
set search_path = ''
as $$
declare
  v_uid uuid := (select auth.uid());
  v_limit bigint := 104857600; -- 100 MB default
  v_used bigint := 0;
  v_recent bigint := 0;
begin
  if v_uid is null then
    return query select false, 'UNAUTHORIZED', 0::bigint, 0::bigint, 0::bigint;
    return;
  end if;

  if p_new_file_bytes is null or p_new_file_bytes <= 0 or p_new_file_bytes > 10485760 then
    return query select false, 'FILE_TOO_LARGE', 0::bigint, v_limit, 0::bigint;
    return;
  end if;

  select q.storage_bytes_limit into v_limit
  from public.user_quotas q
  where q.user_id = v_uid;
  v_limit := coalesce(v_limit, 104857600);

  select coalesce(sum(n.file_size_bytes), 0)::bigint into v_used
  from public.notes n
  where n.user_id = v_uid
    and n.deleted_at is null
    and n.storage_path is not null;

  select count(*)::bigint into v_recent
  from public.notes n
  where n.user_id = v_uid
    and n.storage_path is not null
    and n.created_at >= now() - interval '1 hour';

  if v_recent >= 10 then
    return query select false, 'HOURLY_UPLOAD_LIMIT', v_used, v_limit, v_recent;
    return;
  end if;

  if (v_used + p_new_file_bytes) > v_limit then
    return query select false, 'STORAGE_QUOTA_EXCEEDED', v_used, v_limit, v_recent;
    return;
  end if;

  return query select true, 'OK', v_used, v_limit, v_recent;
end;
$$;

revoke all on function public.check_my_upload_quota(bigint) from public, anon;
grant execute on function public.check_my_upload_quota(bigint) to authenticated;
