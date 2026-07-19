# Beat Challenge

A dark, responsive music-quiz game built with React, Vite, Tailwind CSS, and Supabase-ready services.

## Start locally

1. Install packages: `npm install`
2. Copy `.env.example` to `.env.local` and add your Supabase URL and anon key.
3. Run `npm run dev`.

Without environment variables, the app still runs in demo mode with local question data.

## Connect Supabase

1. Create a Supabase project.
2. Run [`supabase/schema.sql`](./supabase/schema.sql) in the Supabase SQL Editor.
3. Create a public Storage bucket named `song-previews` for licensed preview audio and artwork.
4. Add `VITE_SUPABASE_URL` and `VITE_SUPABASE_ANON_KEY` to `.env.local` and Netlify environment variables.

The SQL creates a profile automatically after a user authenticates, stores quiz history, and creates indexes for profile-history and leaderboard queries.

Use only song previews and artwork you are licensed to distribute.

## Deploy to Netlify

Push this repository to GitHub, import it in Netlify, then use the defaults: build command `npm run build`, publish directory `dist`. The included `netlify.toml` adds the single-page-app redirect. Add the same Supabase variables in **Site configuration → Environment variables**.

In Supabase Auth, add your local URL (`http://localhost:5173`) and Netlify URL to the Redirect URLs list for magic-link sign in. Never commit `.env.local` or a Supabase service-role key.
