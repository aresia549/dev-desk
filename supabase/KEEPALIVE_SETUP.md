# Supabase keepalive setup

This repository includes a daily GitHub Actions database connectivity check. It is intended to provide genuine, lightweight database activity and alert through a failed Actions run if the RPC cannot be reached. It does **not** guarantee that Supabase will keep a Free project unpaused; Supabase controls its inactivity policy.

## One-time setup

1. In the Supabase SQL Editor for the Delivery Desk project, run the SQL in `supabase/migrations/20261127000000_delivery_desk_keepalive.sql`.
2. In GitHub, open **aresia549/dev-desk → Settings → Secrets and variables → Actions**.
3. Create these repository secrets:
   - `SUPABASE_URL`: the project URL, for example `https://YOUR_PROJECT_REF.supabase.co`.
   - `SUPABASE_ANON_KEY`: the project's publishable/anon key. Never use the service-role key.
4. Open **Actions → Supabase keepalive** and select **Run workflow** to test it.
5. Confirm the run succeeds. It will then run daily at 07:17 Nigeria time (06:17 UTC).

## What it does

The workflow calls the `delivery_desk_keepalive` Postgres RPC through Supabase's REST API. The function performs no writes and returns a timestamp. It does not expose customer or workspace data.

GitHub scheduled workflows can be delayed or disabled, and a successful ping is not a promise against Supabase inactivity pausing. Check the Supabase dashboard periodically and resume the project if Supabase pauses it.
