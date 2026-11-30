-- Zetoro: kategori materi (Vocabulary, GFS, Pronunciation, Speaking, Grammar, + buatan guru)
-- Jalankan sekali di Supabase > SQL Editor.

-- 1) Kategori
create table if not exists public.categories (
  id bigint generated always as identity primary key,
  kind text not null default 'custom' check (kind in ('vocab','gfs','custom')),
  nama text not null check (char_length(nama) between 1 and 40),
  ikon text not null default 'book',
  urut int not null default 0,
  hidden boolean not null default false,
  created_at timestamptz not null default now()
);
create unique index if not exists categories_one_vocab on public.categories(kind) where kind in ('vocab','gfs');

-- 2) Topik di kategori buatan guru
create table if not exists public.topics (
  id bigint generated always as identity primary key,
  cat_id bigint not null references public.categories(id) on delete cascade,
  judul text not null check (char_length(judul) between 1 and 120),
  level smallint not null default 1 check (level between 1 and 3),
  penjelasan text not null default '',
  contoh text not null default '',
  urut int not null default 0,
  created_at timestamptz not null default now()
);
create index if not exists topics_cat on public.topics(cat_id, urut, id);

-- 3) Soal pilihan ganda per topik
create table if not exists public.topic_questions (
  id bigint generated always as identity primary key,
  topic_id bigint not null references public.topics(id) on delete cascade,
  soal text not null check (char_length(soal) between 1 and 400),
  opsi jsonb not null check (jsonb_typeof(opsi) = 'array' and jsonb_array_length(opsi) between 2 and 6),
  jawab smallint not null default 0,
  urut int not null default 0,
  created_at timestamptz not null default now()
);
create index if not exists tq_topic on public.topic_questions(topic_id, urut, id);

-- 4) Topik yang sudah dibuka guru per murid (berurutan: upto = jumlah topik terbuka)
create table if not exists public.topic_unlocks (
  student_id uuid not null references public.profiles(id) on delete cascade,
  cat_id bigint not null references public.categories(id) on delete cascade,
  upto int not null default 0 check (upto >= 0),
  primary key (student_id, cat_id)
);

-- 5) Nilai quiz per kategori / per topik (topic_id 0 = quiz campuran satu kategori)
create table if not exists public.cat_quiz (
  student_id uuid not null references public.profiles(id) on delete cascade,
  cat_id bigint not null references public.categories(id) on delete cascade,
  topic_id bigint not null default 0,
  last int not null, best int not null, tries int not null default 1,
  updated_at timestamptz not null default now(),
  primary key (student_id, cat_id, topic_id)
);

-- RLS
alter table public.categories enable row level security;
alter table public.topics enable row level security;
alter table public.topic_questions enable row level security;
alter table public.topic_unlocks enable row level security;
alter table public.cat_quiz enable row level security;

drop policy if exists categories_read on public.categories;
create policy categories_read on public.categories for select to authenticated using (true);
drop policy if exists categories_write on public.categories;
create policy categories_write on public.categories for all to authenticated using ((select public.is_teacher())) with check ((select public.is_teacher()));

drop policy if exists topics_read on public.topics;
create policy topics_read on public.topics for select to authenticated using (true);
drop policy if exists topics_write on public.topics;
create policy topics_write on public.topics for all to authenticated using ((select public.is_teacher())) with check ((select public.is_teacher()));

drop policy if exists tq_read on public.topic_questions;
create policy tq_read on public.topic_questions for select to authenticated using (true);
drop policy if exists tq_write on public.topic_questions;
create policy tq_write on public.topic_questions for all to authenticated using ((select public.is_teacher())) with check ((select public.is_teacher()));

drop policy if exists tu_read on public.topic_unlocks;
create policy tu_read on public.topic_unlocks for select to authenticated using (student_id = (select auth.uid()) or (select public.is_teacher()));
drop policy if exists tu_write on public.topic_unlocks;
create policy tu_write on public.topic_unlocks for all to authenticated using ((select public.is_teacher())) with check ((select public.is_teacher()));

drop policy if exists cq_read on public.cat_quiz;
create policy cq_read on public.cat_quiz for select to authenticated using (student_id = (select auth.uid()) or (select public.is_teacher()));

grant select, insert, update, delete on public.categories, public.topics, public.topic_questions, public.topic_unlocks to authenticated;
grant select on public.cat_quiz to authenticated;

-- Simpan nilai quiz kategori (hanya murid, hanya kategori yang sudah terbuka untuknya)
create or replace function public.submit_cat_quiz(p_cat bigint, p_topic bigint, p_score int)
returns public.cat_quiz language plpgsql security definer set search_path = public as $$
declare r public.cat_quiz; k text;
begin
  if (select auth.uid()) is null then raise exception 'not signed in'; end if;
  if not exists(select 1 from public.profiles where id = (select auth.uid()) and role = 'student') then raise exception 'students only'; end if;
  if p_score < 0 or p_score > 100 then raise exception 'bad score'; end if;
  select kind into k from public.categories where id = p_cat;
  if k is null then raise exception 'no category'; end if;
  if k = 'custom' and not exists(select 1 from public.topic_unlocks where student_id = (select auth.uid()) and cat_id = p_cat and upto > 0) then
    raise exception 'category locked';
  end if;
  insert into public.cat_quiz(student_id, cat_id, topic_id, last, best, tries, updated_at)
  values ((select auth.uid()), p_cat, coalesce(p_topic, 0), p_score, p_score, 1, now())
  on conflict (student_id, cat_id, topic_id) do update
    set last = excluded.last, best = greatest(cat_quiz.best, excluded.last), tries = cat_quiz.tries + 1, updated_at = now()
  returning * into r;
  return r;
end $$;
revoke all on function public.submit_cat_quiz(bigint, bigint, int) from public, anon;
grant execute on function public.submit_cat_quiz(bigint, bigint, int) to authenticated;

-- Kategori awal
insert into public.categories(kind, nama, ikon, urut)
select * from (values ('vocab','Vocabulary','cards',1),('gfs','GFS','gram',2)) v(kind,nama,ikon,urut)
where not exists (select 1 from public.categories c where c.kind = v.kind);
insert into public.categories(kind, nama, ikon, urut)
select 'custom', v.nama, v.ikon, v.urut from (values ('Pronunciation','spk',3),('Speaking','mic',4),('Grammar','book',5)) v(nama,ikon,urut)
where not exists (select 1 from public.categories c where c.nama = v.nama);
