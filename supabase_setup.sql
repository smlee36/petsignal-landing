-- 엄마 나 아퍼 랜딩 — 사전예약 수집 테이블
-- Supabase 대시보드 → SQL Editor 에 붙여넣고 Run.

create table if not exists public.waitlist (
  id uuid primary key default gen_random_uuid(),
  email text not null,
  dog_age text,
  interested_plan text,   -- 결제의향: 무료/스탠다드 9900/디바이스 19900
  concern text,           -- 걱정 부위 (콤마 구분: 피부,귀,관절,소화기,치과)
  source text,            -- utm_source (커뮤니티 채널 추적)
  created_at timestamptz not null default now()
);

-- RLS 켜고, 익명 사용자에게는 insert 만 허용 (조회/수정/삭제 불가 → anon key 노출돼도 안전)
alter table public.waitlist enable row level security;

drop policy if exists "anon can insert waitlist" on public.waitlist;
create policy "anon can insert waitlist"
  on public.waitlist for insert
  to anon
  with check (true);

-- (선택) 중복 이메일 1행만: 필요하면 주석 해제
-- create unique index if not exists waitlist_email_uniq on public.waitlist (lower(email));
