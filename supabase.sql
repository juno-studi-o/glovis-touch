-- 현대글로비스 럭비단 터치럭비 신청 테이블
create table if not exists public.touch_applications (
  id bigint generated always as identity primary key,
  created_at timestamptz not null default now(),
  name text not null check (char_length(name) between 1 and 40),
  phone text not null check (char_length(phone) between 9 and 20),
  position text check (char_length(position) <= 20),
  birth_year int check (birth_year between 1940 and 2020),
  touch_exp text check (char_length(touch_exp) <= 30),
  purpose text check (char_length(purpose) <= 30),
  saturday text check (char_length(saturday) <= 30),
  uniform_size text check (char_length(uniform_size) <= 5),
  message text check (char_length(message) <= 1000),
  agreed boolean not null default false check (agreed)
);
alter table public.touch_applications enable row level security;
-- 사이트 방문자는 '신청 추가'만 가능, 조회·수정·삭제는 불가 (운영진은 Supabase 대시보드에서 확인)
drop policy if exists "anyone can apply" on public.touch_applications;
create policy "anyone can apply" on public.touch_applications for insert to anon with check (agreed);
grant insert on public.touch_applications to anon;
