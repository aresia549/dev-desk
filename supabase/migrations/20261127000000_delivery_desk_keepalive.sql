-- A minimal, read-only database RPC used by the scheduled GitHub Actions
-- workflow. It creates no user data and exposes no table contents.
create or replace function public.delivery_desk_keepalive()
returns jsonb
language plpgsql
security definer
set search_path = pg_catalog, public
as $$
begin
  perform 1;
  return jsonb_build_object(
    'ok', true,
    'service', 'delivery-desk',
    'checked_at', clock_timestamp()
  );
end;
$$;

revoke all on function public.delivery_desk_keepalive() from public;
grant execute on function public.delivery_desk_keepalive() to anon, authenticated;
