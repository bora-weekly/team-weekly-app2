-- Supabase 대시보드 > SQL Editor 에 통째로 붙여넣고 Run 하세요.

create table if not exists public.reports (
  id         uuid primary key default gen_random_uuid(),
  week       text not null,            -- 해당 주 월요일 (YYYY-MM-DD)
  author     text not null,
  cat        text not null,
  biz        text not null default '',
  main       text not null default '',
  note       text not null default '',
  created_at timestamptz not null default now()
);

-- 행 단위 보안(RLS) 켜기 + 로그인 없이 앱(anon 키)에서 읽기/쓰기 허용
alter table public.reports enable row level security;
create policy "team read"   on public.reports for select to anon using (true);
create policy "team insert" on public.reports for insert to anon with check (true);
create policy "team update" on public.reports for update to anon using (true) with check (true);
create policy "team delete" on public.reports for delete to anon using (true);

-- 실시간(Realtime) 변경 알림 켜기
alter publication supabase_realtime add table public.reports;
