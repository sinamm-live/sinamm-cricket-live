-- Run this AFTER creating your Admin user in Supabase Authentication.
-- Replace the UUID below with the Admin user's actual User UID.
create table if not exists public.admin_users (
  user_id uuid primary key references auth.users(id) on delete cascade
);
alter table public.admin_users enable row level security;
revoke all on public.admin_users from anon, authenticated;
grant select on public.admin_users to authenticated;
create policy "Admins can read own admin record"
on public.admin_users for select to authenticated
using (user_id = (select auth.uid()));

create policy "Admins can insert live scores"
on public.live_scores for insert to authenticated
with check (exists (select 1 from public.admin_users where user_id = (select auth.uid())));
create policy "Admins can update live scores"
on public.live_scores for update to authenticated
using (exists (select 1 from public.admin_users where user_id = (select auth.uid())))
with check (exists (select 1 from public.admin_users where user_id = (select auth.uid())));
grant insert, update on public.live_scores to authenticated;

create policy "Admins can update match status"
on public.matches for update to authenticated
using (exists (select 1 from public.admin_users where user_id = (select auth.uid())))
with check (exists (select 1 from public.admin_users where user_id = (select auth.uid())));
grant update on public.matches to authenticated;
