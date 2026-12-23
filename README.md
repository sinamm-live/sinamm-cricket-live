# SINAMM Night Cricket Tournament
Updated Supabase-connected frontend starter.

1. Upload `index.html` to the root of your GitHub repository, replacing the old file.
2. Run `admin-security.sql` only after creating an Admin user in Supabase Authentication.
3. Add the Admin user's UUID to `public.admin_users` from the Supabase SQL Editor.
4. The frontend reads fixtures, teams, and live scores from Supabase and subscribes to Realtime changes.

IMPORTANT: The publishable key in the frontend is intended for browser use. Never expose a Supabase secret/service_role key. Admin write policies remain unavailable until you run the admin SQL and add an authorized user.
