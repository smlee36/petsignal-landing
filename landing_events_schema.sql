-- 랜딩 퍼널 추적 (방문 → CTA 클릭 → 사인업), 채널별
-- Supabase SQL Editor에 붙여넣고 Run.

create table if not exists public.landing_events (
  id uuid primary key default gen_random_uuid(),
  event text not null,            -- visit / cta_click / signup
  label text,                     -- CTA 텍스트 또는 관심 플랜
  utm_source text,                -- cafe / danggn / kakao / reddit / direct ...
  referrer text,
  created_at timestamptz not null default now()
);

alter table public.landing_events enable row level security;

-- 방문자는 insert만 (조회·수정·삭제 불가). 분석은 대시보드/service_role로.
drop policy if exists "anyone insert events" on public.landing_events;
create policy "anyone insert events"
  on public.landing_events for insert to public with check (true);
grant insert on public.landing_events to anon, authenticated;

-- ── 채널별 퍼널 분석 쿼리 (SQL Editor에서 실행) ──
-- select
--   utm_source,
--   count(*) filter (where event='visit')     as visits,
--   count(*) filter (where event='cta_click')  as cta_clicks,
--   count(*) filter (where event='signup')     as signups,
--   round(100.0 * count(*) filter (where event='signup')
--         / nullif(count(*) filter (where event='visit'),0), 1) as conv_pct
-- from public.landing_events
-- group by utm_source order by visits desc;
