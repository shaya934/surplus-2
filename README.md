# Consultants Bay website

A responsive static website for Consultants Bay with a consultation inquiry form and a Supabase-powered client portal.

## Deploy to Vercel

1. Import `shaya934/surplus-2` into Vercel.
2. Framework preset: **Other**. Build command: leave blank. Output directory: `.`.
3. Deploy. The site entry point is `index.html`.

## Connect Supabase

The site intentionally does not pretend that sign-in or inquiry submission works before a real database is configured.

1. Open your Supabase project and copy the Project URL and the publishable/anon key.
2. Put those two public values in `config.js` as `supabaseUrl` and `supabaseAnonKey`.
3. In Supabase SQL Editor, run the complete contents of `supabase-schema.sql`.
4. In Supabase Authentication settings, configure the site URL and allowed redirect URL(s), including your deployed `/portal.html`.
5. Create each client account through the Supabase dashboard or a trusted admin process. Do not add public sign-up.
6. Add the client's claim record to `public.claims` with the matching Auth user UUID. The row-level security policy ensures each client can only read their own records.

**Security:** Never put the Supabase service-role key in `config.js`, frontend code, or GitHub. The browser only uses the publishable/anon key. The service role must remain in a trusted server/admin environment. Do not store Social Security numbers, bank details, or other highly sensitive information in these public-facing forms or status fields.

## Inquiry form

The public form inserts a record into `public.inquiries`. The database intentionally has no public read policy. Review inquiries from the authenticated Supabase dashboard or a secure admin system.

## Important business/legal note

The website describes Consultants Bay as an administrative/support and coordination business, not a law firm. Legal advice and representation must be provided by qualified independent attorneys. Have counsel review the website language, client agreements, intake practices, and each state's requirements before launch.

## Files

- `index.html` — public website
- `portal.html` — client sign-in and claim status view
- `config.js` — public Supabase configuration placeholders
- `supabase-schema.sql` — database tables and row-level security
