# Pixel Forge V2

A deployable React + Vite + Supabase site with a public portfolio and an authenticated content editor.

## Included
- Public responsive studio website
- Email/password sign-in for the editor
- Edit site name, text logo or upload/replace a logo image, hero, about text and contact details
- Add/edit/delete/reorder pages, with editable title, label, introduction, paragraph content and optional page image
- Add/edit/delete/reorder portfolio projects
- Upload/replace/delete project images in Supabase Storage
- Add/edit/delete/reorder service cards
- Save/publish content to Supabase so all visitors see the same live content
- Local preview mode if Supabase isn't configured (changes stay in this browser only)

## 1. Supabase setup
1. Create a Supabase project.
2. Open its SQL Editor and run `supabase-setup.sql`.
3. In Authentication settings, enable Email provider. Create your own admin user.
4. Copy the user's UUID from Authentication > Users.
5. Run this SQL with that UUID:
   `insert into public.site_admins(user_id) values ('YOUR_AUTH_USER_UUID');`
6. Copy the Project URL and publishable/anon key into `.env` using `.env.example`.
   Never put a `service_role` key in this frontend app.

## 2. Run locally
- Install Node.js LTS.
- In this folder run `npm install`
- Copy `.env.example` to `.env` and fill in the Supabase values.
- Run `npm run dev` and open the local URL printed by Vite.
- Open `/admin` to sign in and edit.

## 3. Publish
Deploy this folder as a Vite app to a static host such as Vercel or Netlify:
- Build command: `npm run build`
- Output directory: `dist`
- Add the two `VITE_SUPABASE_*` environment variables in the host's project settings.
- Add an SPA rewrite so `/admin` serves `index.html` (the included `vercel.json` / `_redirects` do this).
- Connect a domain after deployment.

## Important
- The custom page editor supports a title, small label, short introduction, paragraph text and one optional image. Use blank lines to separate paragraphs.
- The custom page editor supports a title, small label, short introduction, paragraph text and one optional image. Use blank lines to separate paragraphs.
- This source package is not deployed yet. Public hosting, Supabase project credentials, admin account, and domain connection must be configured by the account owner.
- The contact form opens the visitor's email app; it does not store submissions. Add a server-side form provider/function if you want enquiries stored in a dashboard.
- Local preview mode stores edits only in that browser and is not a substitute for Supabase publishing.
- Use a strong unique admin password and enable MFA in Supabase when available.
