# Beat Challenge
## 🌐live website: https://beat-challenge-susmita.netlify.app/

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

## Preview
<img width="1745" height="881" alt="image" src="https://github.com/user-attachments/assets/58af4f5b-09c8-499a-b221-ec5a74de56f4" />
<img width="1712" height="867" alt="image" src="https://github.com/user-attachments/assets/7fe2ac2e-d445-410b-a512-5499b1f49a05" />




