# DS Project Hub — Data Structures Project Tracker

A Persian RTL, dark-mode Next.js dashboard for a two-person data structures project. It includes an 8-week task plan, per-member check-offs, shared tasks, progress summaries, filters, and CSV export. Supabase provides authentication and shared persistence; Vercel hosts the app.

## 1. Create Supabase project

1. Open https://supabase.com/dashboard and create a project.
2. In **Project Settings → API**, copy the Project URL and the `anon` / publishable key.
3. In **SQL Editor**, run the full contents of `supabase/schema.sql`.
4. In **Authentication → Providers → Email**, keep email/password enabled. For easiest student-project setup, you may disable email confirmation while testing; turn it back on for public use.

## 2. Add the two teammates

1. Run the app locally (steps below), open it, and each teammate chooses **ساخت حساب** with their own email/password.
2. In Supabase **Authentication → Users**, copy each user's UUID.
3. In SQL Editor, run this statement with the real UUIDs and names:

```sql
insert into public.project_members (user_id, display_name, member_key) values
('UUID-OF-FIRST-USER', 'نام نفر اول', 'a'),
('UUID-OF-SECOND-USER', 'نام نفر دوم', 'b');
```

Only those two registered accounts can access project data. Row Level Security prevents one member from changing the other member's checkboxes.

## 3. Run locally

```bash
cp .env.example .env.local
```

Set these values in `.env.local`:

```env
NEXT_PUBLIC_SUPABASE_URL=https://YOUR_PROJECT.supabase.co
NEXT_PUBLIC_SUPABASE_ANON_KEY=YOUR_SUPABASE_ANON_KEY
```

Then run:

```bash
npm install
npm run dev
```

Open http://localhost:3000.

## 4. Deploy to Vercel

1. Create a GitHub repository and push this project:

```bash
git init
git add .
git commit -m "Initial DS project tracker"
git branch -M main
git remote add origin https://github.com/YOUR-USERNAME/YOUR-REPOSITORY.git
git push -u origin main
```

2. Go to https://vercel.com/new and import the GitHub repository.
3. Framework preset should be detected as **Next.js**. Keep the default build command (`next build`).
4. In Vercel → Project → Settings → Environment Variables, add:
   - `NEXT_PUBLIC_SUPABASE_URL`
   - `NEXT_PUBLIC_SUPABASE_ANON_KEY`
   Add them for Production, Preview, and Development as appropriate.
5. Deploy. Vercel will provide a `*.vercel.app` URL.
6. In Supabase → Authentication → URL Configuration, set **Site URL** to the deployed URL and add it to **Redirect URLs**. If using a custom domain later, add that too.
7. Test login on the deployed site with both accounts.

## Notes

- Never put a Supabase `service_role` secret in a `NEXT_PUBLIC_` variable or in client code. This project only uses the public anon/publishable key with Row Level Security.
- The task catalog is versioned in `lib/tasks.ts`. Checkboxes and timestamps are stored in Supabase.
- The current starter supports two named team members. If you want more members, extend the member assignment UI and role mapping.
- The SQL schema is designed for a fresh Supabase project. If you rerun it, policies may already exist; do not blindly duplicate policies.
