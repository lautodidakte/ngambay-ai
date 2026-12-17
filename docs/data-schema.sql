-- Ngambay AI: data schema, v0 (draft)
-- PostgreSQL 15+ / Supabase. Not deployed yet.
-- Row Level Security (RLS) is enabled on EVERY table.
-- The public (anon) role may only INSERT a submission session and its takes,
-- and only when the Collection consent is true. It can never read, update or delete.
-- Referents work through an authenticated role; their policies are to be added
-- once referent accounts exist.

create extension if not exists pgcrypto;

-- Reference tables -------------------------------------------------------

create table languages (
  id          text primary key,              -- ISO 639-3, e.g. 'sba'
  name        text not null
);

create table varieties (
  id          uuid primary key default gen_random_uuid(),
  language_id text not null references languages(id),
  name        text not null,                 -- regional variety, as named by speakers
  notes       text
);

create table sources (
  id          uuid primary key default gen_random_uuid(),
  title       text not null,
  url         text,
  licence     text,                          -- as stated by the source
  licence_checked boolean not null default false,
  notes       text
);

-- Prompts and texts ------------------------------------------------------

create table prompts (
  id          text primary key,              -- e.g. 'T001'
  set_name    text not null,                 -- 'test-v0', 'train-v0', ...
  lang_source text not null default 'fra',
  text_source text not null,
  domain      text
);

-- Contributors and consent -----------------------------------------------

create table sessions (
  id                    uuid primary key default gen_random_uuid(),
  created_at            timestamptz not null default now(),
  pseudonym             text not null check (char_length(pseudonym) between 2 and 40),
  variety_declared      text,
  adult_confirmed       boolean not null,
  consent_protocol      text not null default 'v0',
  consent_collection    boolean not null,
  consent_training      boolean not null default false,
  consent_distribution  boolean not null default false,
  withdrawn_at          timestamptz,
  client_info           text,                 -- browser/app version only, no device id
  constraint adult_only check (adult_confirmed = true),
  constraint collection_required check (consent_collection = true)
);

create table takes (
  id            uuid primary key default gen_random_uuid(),
  session_id    uuid not null references sessions(id) on delete cascade,
  prompt_id     text references prompts(id),
  text_target   text,                         -- Ngambay text typed by the speaker, if any
  audio_path    text,                         -- path in the private storage bucket
  duration_ms   integer check (duration_ms is null or duration_ms between 0 and 120000),
  mime_type     text,
  is_synthetic  boolean not null default false,
  created_at    timestamptz not null default now()
);

-- Validation by native referents -----------------------------------------

create table validations (
  id            uuid primary key default gen_random_uuid(),
  take_id       uuid not null references takes(id) on delete cascade,
  referent_id   uuid not null,                -- auth.users id of the referent
  decision      text not null check (decision in ('accepted','corrected','rejected')),
  corrected_text text,
  comment       text,
  created_at    timestamptz not null default now()
);

create table corpus_versions (
  id            uuid primary key default gen_random_uuid(),
  version       text not null unique,          -- e.g. 'sba-corpus-0.1'
  released_at   timestamptz,
  licence       text not null default 'CC BY-SA 4.0',
  notes         text
);

create table corpus_items (
  corpus_version_id uuid not null references corpus_versions(id) on delete cascade,
  take_id           uuid not null references takes(id) on delete cascade,
  primary key (corpus_version_id, take_id)
);

-- Row Level Security -----------------------------------------------------

alter table languages        enable row level security;
alter table varieties        enable row level security;
alter table sources          enable row level security;
alter table prompts          enable row level security;
alter table sessions         enable row level security;
alter table takes            enable row level security;
alter table validations      enable row level security;
alter table corpus_versions  enable row level security;
alter table corpus_items     enable row level security;

-- Anyone may read the list of prompts (they are public French sentences).
create policy prompts_public_read on prompts
  for select to anon using (true);

-- Anonymous contributors may INSERT a session, only with adult + collection consent.
create policy sessions_anon_insert on sessions
  for insert to anon
  with check (adult_confirmed = true and consent_collection = true and withdrawn_at is null);

-- Anonymous contributors may INSERT takes attached to a session.
create policy takes_anon_insert on takes
  for insert to anon
  with check (is_synthetic = false);

-- No select/update/delete policy exists for anon: those operations are denied by RLS.
-- Note: because anon cannot read, the client must generate the session id itself
-- (crypto.randomUUID()) and insert with return=minimal.

-- Private audio storage (Supabase Storage) -------------------------------
-- Run once the project exists:
-- insert into storage.buckets (id, name, public) values ('recordings', 'recordings', false);
-- create policy recordings_anon_upload on storage.objects
--   for insert to anon with check (bucket_id = 'recordings');
-- No read policy for anon: files can only be read by referents with a service role
-- on the server side, never from the browser.

-- Seed -------------------------------------------------------------------
insert into languages (id, name) values ('sba', 'Ngambay');
