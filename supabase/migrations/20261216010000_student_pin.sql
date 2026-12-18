-- PIN 4 angka sebagai cara masuk kedua untuk murid (selain nomor HP).
-- Hash PIN hanya bisa dibaca/ditulis oleh edge function zetoro-admin (service role).
create table if not exists public.student_pins (
  student_id   uuid primary key references public.profiles(id) on delete cascade,
  pin_hash     text not null,
  fails        int  not null default 0,
  locked_until timestamptz,
  updated_at   timestamptz not null default now()
);
alter table public.student_pins enable row level security;
revoke all on public.student_pins from anon, authenticated;

-- penanda untuk guru: murid ini sudah punya PIN atau belum
alter table public.profiles add column if not exists pin_set boolean not null default false;
