-- 오호플 한 번 눌러 남기는 반응 버튼 (작품 소개 /w/, 발견 노트 /posts/, 가이드 /guide/, 이달의 오호플 /monthly/, 시즌 /season/)
-- 넣는 곳: 오호플 Supabase 프로젝트 (qvfhqesqjymofstbfkfu). 3D 마을 후기·반응·미술관과 같은 프로젝트.
-- 넣는 법: Supabase 대시보드 > SQL Editor 에 이 파일 전체를 붙여 넣고 Run. 여러 번 돌려도 같은 결과.
--          기존 표(ohopl_reactions, ohopl_comments, 미술관 표 등)는 건드리지 않는다(읽기만 함).
--          새로 만드는 것은 ohopl_rx 로 시작하는 표 3개·함수 6개·보기 1개뿐.
-- 지키는 것:
--   * 자유 글은 받지 않는다. 정해진 반응 종류(ohopl_rx_kinds) 중 하나만.
--   * 한 기기는 한 콘텐츠에 반응 하나 (다시 누르면 취소, 다른 걸 누르면 바뀜). 시작 숫자를 꾸며 넣지 않는다.
--   * 작품(w:작품id)의 숫자는 3D 마을 카드에서 예전부터 쌓인 반응(ohopl_reactions)과 합쳐 보여 준다.
--   * 방문자(anon)는 새 표를 직접 읽거나 쓰지 못한다. 함수로만 드나든다.
--   * 기기 번호·IP는 원문 없이 sha256 값만. 기기 하나는 한 시간에 120번, 같은 IP는 600번까지.

create table if not exists public.ohopl_rx (
  item        text not null check (item ~ '^[a-z]:[A-Za-z0-9/._%~-]+$' and length(item) <= 300),  -- p:/경로 (글 페이지) · w:작품id (작품)
  dev         text not null,          -- sha256(기기 번호)
  kind        text not null,
  created_at  timestamptz not null default now(),
  updated_at  timestamptz not null default now(),
  primary key (item, dev)
);
create index if not exists ohopl_rx_item_idx on public.ohopl_rx (item, kind);
create index if not exists ohopl_rx_time_idx on public.ohopl_rx (updated_at);

create table if not exists public.ohopl_rx_copy (   -- '열기' 같은 한 번 세기용 (지금은 화면에서 안 씀. 십자가로세로와 같은 구조 유지)
  item  text not null check (item ~ '^[a-z]:[A-Za-z0-9/._%~-]+$' and length(item) <= 300),
  dev   text not null,
  day   date not null default ((now() at time zone 'Asia/Seoul')::date),
  primary key (item, dev, day)
);

create table if not exists public.ohopl_rx_rate (   -- 도배 방지용 시간당 횟수 (이틀 지나면 지워짐)
  who  text not null,
  hr   timestamptz not null,
  n    integer not null default 0,
  primary key (who, hr)
);

alter table public.ohopl_rx      enable row level security;
alter table public.ohopl_rx_copy enable row level security;
alter table public.ohopl_rx_rate enable row level security;
revoke all on table public.ohopl_rx, public.ohopl_rx_copy, public.ohopl_rx_rate from anon, authenticated;

-- 쓸 수 있는 반응 종류 (화면 글자는 /rx.js 에 있음. 3D 마을 카드의 fun·wow·useful·share 와 같은 이름). 새 종류를 쓰려면 여기와 rx.js 둘 다 고친다.
create or replace function public.ohopl_rx_kinds()
returns text[] language sql immutable set search_path = public as $$
  select array['fun','wow','useful','share','help','new','go']::text[];
$$;

-- 내부용: 기기 번호 검사 + 시간당 횟수 제한. 기기 번호의 sha256 을 돌려준다.
create or replace function public.ohopl_rx_gate(p_device text)
returns text language plpgsql security definer set search_path = public as $$
declare
  d   text;
  ip  text;
  h   timestamptz := date_trunc('hour', now());
  n1  int;
  n2  int;
begin
  if p_device is null or p_device !~ '^[a-z0-9]{8,40}$' then
    raise exception 'bad_device';
  end if;
  d := encode(sha256(convert_to(p_device, 'UTF8')), 'hex');
  insert into ohopl_rx_rate as r (who, hr, n) values ('d' || d, h, 1)
    on conflict (who, hr) do update set n = r.n + 1 returning r.n into n1;
  ip := split_part(coalesce(nullif(current_setting('request.headers', true), '')::json ->> 'x-forwarded-for', ''), ',', 1);
  if ip <> '' then
    insert into ohopl_rx_rate as r (who, hr, n) values ('i' || encode(sha256(convert_to(btrim(ip), 'UTF8')), 'hex'), h, 1)
      on conflict (who, hr) do update set n = r.n + 1 returning r.n into n2;
  end if;
  if n1 > 120 or coalesce(n2, 0) > 600 then
    raise exception 'slow_down';
  end if;
  if random() < 0.02 then
    delete from ohopl_rx_rate where hr < now() - interval '2 days';
  end if;
  return d;
end $$;

-- 한 콘텐츠의 반응 수: 새 표 + (작품이면) 3D 마을 카드의 예전 반응 표 ohopl_reactions
create or replace function public.ohopl_rx_item_counts(p_item text)
returns jsonb language plpgsql stable security definer set search_path = public as $$
declare out jsonb;
begin
  select coalesce(jsonb_object_agg(kind, n), '{}'::jsonb) into out from (
    select kind, sum(n)::bigint n from (
      select r.kind, count(*) n from ohopl_rx r where r.item = p_item group by r.kind
      union all
      select o.kind::text, count(*) from ohopl_reactions o where p_item like 'w:%' and o.work_id::text = substr(p_item, 3) group by o.kind
    ) a group by kind) t;
  return out;
end $$;

-- 반응 남기기·바꾸기·취소(p_kind 가 비면 취소). 그 콘텐츠의 반응 수를 돌려준다: {"like":3,"warm":1}
create or replace function public.ohopl_rx_set(p_item text, p_kind text, p_device text)
returns jsonb language plpgsql security definer set search_path = public as $$
declare d text;
begin
  if p_item is null or p_item !~ '^[a-z]:[A-Za-z0-9/._%~-]+$' or length(p_item) > 300 then
    raise exception 'bad_item';
  end if;
  d := ohopl_rx_gate(p_device);
  if coalesce(p_kind, '') = '' then
    delete from ohopl_rx where item = p_item and dev = d;
  else
    if not (p_kind = any (ohopl_rx_kinds())) then
      raise exception 'bad_kind';
    end if;
    insert into ohopl_rx as r (item, dev, kind) values (p_item, d, p_kind)
      on conflict (item, dev) do update set kind = excluded.kind, updated_at = now();
  end if;
  return ohopl_rx_item_counts(p_item);
end $$;

-- 문구 복사 1번 (같은 기기·같은 날은 한 번만 셈)
create or replace function public.ohopl_rx_copy_add(p_item text, p_device text)
returns void language plpgsql security definer set search_path = public as $$
declare d text;
begin
  if p_item is null or p_item !~ '^[a-z]:[A-Za-z0-9/._%~-]+$' or length(p_item) > 300 then
    raise exception 'bad_item';
  end if;
  d := ohopl_rx_gate(p_device);
  insert into ohopl_rx_copy (item, dev) values (p_item, d) on conflict do nothing;
end $$;

-- 여러 콘텐츠의 반응 수 + 복사 수(kind = 'copy') 한 번에 (한 번에 400개까지)
create or replace function public.ohopl_rx_counts(p_items text[])
returns table(item text, kind text, n bigint) language plpgsql stable security definer set search_path = public as $$
begin
  if coalesce(array_length(p_items, 1), 0) > 400 then
    raise exception 'too_many';
  end if;
  -- 같은 item·kind 가 두 줄(새 표 + 예전 표)로 나올 수 있다. 화면(rx.js)은 더해서 보여 준다.
  return query
    select r.item, r.kind, count(*)::bigint from ohopl_rx r where r.item = any (p_items) group by r.item, r.kind
    union all
    select c.item, 'copy'::text, count(*)::bigint from ohopl_rx_copy c where c.item = any (p_items) group by c.item
    union all
    select 'w:' || o.work_id::text, o.kind::text, count(*)::bigint from ohopl_reactions o
     where ('w:' || o.work_id::text) = any (p_items) group by o.work_id, o.kind;
end $$;

-- 관리자용 통계(대시보드 Table Editor 나 SQL Editor 에서 보기만). 방문자는 못 본다.
create or replace view public.ohopl_rx_stats with (security_invoker = on) as
  select item, kind,
         count(*) as total,
         count(*) filter (where updated_at > now() - interval '7 days') as last_7_days,
         max(updated_at) as last_at
    from public.ohopl_rx group by item, kind
  union all
  select item, 'copy', count(*), count(*) filter (where day > (now() at time zone 'Asia/Seoul')::date - 7), max(day)::timestamptz
    from public.ohopl_rx_copy group by item;
revoke all on public.ohopl_rx_stats from anon, authenticated;

revoke execute on function public.ohopl_rx_gate(text) from public, anon, authenticated;
revoke execute on function public.ohopl_rx_item_counts(text) from public, anon, authenticated;
grant execute on function public.ohopl_rx_set(text, text, text) to anon, authenticated;
grant execute on function public.ohopl_rx_copy_add(text, text) to anon, authenticated;
grant execute on function public.ohopl_rx_counts(text[]) to anon, authenticated;
