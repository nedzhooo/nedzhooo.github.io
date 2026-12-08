# 3-ND Projeckts — Admin foundation

## Files
- admin.html: visual prototype with clearly labelled sample data. It is not authenticated and must not be used for real customer data.
- supabase-schema.sql: initial database schema and row-level security policies for a Supabase project.

## Next implementation steps
1. Create a Supabase project.
2. Review and apply supabase-schema.sql in the Supabase SQL Editor.
3. Create the first Auth user, then add its UUID to public.profiles with role='admin'.
4. Add a secure customer-submission Edge Function with validation, spam protection and private file storage.
5. Connect admin sign-in and the dashboard to Supabase Auth and the database.
6. Add database-side audit triggers and role-specific permissions before production.

Never commit passwords, Supabase service_role keys, or other secrets to this repository. A browser client may use only the publishable/anon key with correctly configured RLS.
