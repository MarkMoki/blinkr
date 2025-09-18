-- Blinkr Supabase schema (starter)
-- Users are managed by auth.users

create table if not exists public.profiles (
  id uuid primary key references auth.users(id) on delete cascade,
  handle text unique,
  name text,
  status text default 'Hey there! I am using Blinkr.',
  avatar_url text,
  created_at timestamptz default now()
);

create table if not exists public.chats (
  id uuid primary key default gen_random_uuid(),
  is_group boolean default false,
  title text,
  created_at timestamptz default now()
);

create table if not exists public.chat_members (
  chat_id uuid references public.chats(id) on delete cascade,
  user_id uuid references auth.users(id) on delete cascade,
  role text default 'member',
  joined_at timestamptz default now(),
  primary key (chat_id, user_id)
);

create table if not exists public.messages (
  id uuid primary key default gen_random_uuid(),
  chat_id uuid references public.chats(id) on delete cascade,
  sender_id uuid references auth.users(id) on delete cascade,
  content text,
  media_url text,
  created_at timestamptz default now(),
  edited_at timestamptz
);

create table if not exists public.transactions (
  id uuid primary key default gen_random_uuid(),
  sender_id uuid references auth.users(id) on delete cascade,
  receiver_id uuid references auth.users(id) on delete cascade,
  amount numeric(12,2) not null,
  memo text,
  created_at timestamptz default now()
);

alter publication supabase_realtime add table public.messages;
alter publication supabase_realtime add table public.chat_members;

    