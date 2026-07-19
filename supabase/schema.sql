-- Run in Supabase SQL Editor after creating a project.
create table public.profiles (
  id uuid primary key references auth.users(id) on delete cascade,
  username text unique,
  avatar_url text,
  created_at timestamptz default now()
);
create table public.songs (
  id bigint generated always as identity primary key,
  title text not null, artist text not null, album text, genre text,
  audio_url text not null, image_url text, difficulty text check (difficulty in ('easy','medium','hard')) default 'medium',
  created_at timestamptz default now()
);
create table public.quiz_results (
  id bigint generated always as identity primary key,
  user_id uuid references public.profiles(id) on delete cascade not null,
  score integer not null check(score >= 0), correct_answers integer not null default 0,
  difficulty text, created_at timestamptz default now()
);
create or replace function public.handle_new_user()
returns trigger
language plpgsql
security definer set search_path = public
as $$
begin
  insert into public.profiles (id, username)
  values (new.id, coalesce(new.raw_user_meta_data->>'username', split_part(new.email, '@', 1)))
  on conflict (id) do nothing;
  return new;
end;
$$;
drop trigger if exists on_auth_user_created on auth.users;
create trigger on_auth_user_created after insert on auth.users
  for each row execute procedure public.handle_new_user();
alter table public.profiles enable row level security;
alter table public.songs enable row level security;
alter table public.quiz_results enable row level security;
create policy "public songs are readable" on public.songs for select using (true);
create policy "profiles viewable by everyone" on public.profiles for select using (true);
create policy "users insert own profile" on public.profiles for insert with check (auth.uid() = id);
create policy "users update own profile" on public.profiles for update using (auth.uid() = id);
create policy "users add own results" on public.quiz_results for insert with check (auth.uid() = user_id);
create policy "results are readable" on public.quiz_results for select using (true);
create index quiz_results_score_idx on public.quiz_results (score desc);
create index quiz_results_user_date_idx on public.quiz_results (user_id, created_at desc);
