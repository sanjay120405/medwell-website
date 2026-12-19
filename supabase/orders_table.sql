-- Run this once in Supabase Dashboard → SQL Editor

-- Orders placed from the public site's cart/checkout (products.html and the
-- /product/<slug>/ pages). `items` stores a snapshot of what was ordered so
-- later catalog price/name edits never change historical orders.
create table if not exists orders (
  id bigint generated always as identity primary key,
  customer_name text not null,
  phone text not null,
  address text not null,
  items jsonb not null,
  total numeric not null default 0,
  status text not null default 'new',
  created_at timestamptz not null default now()
);

alter table orders enable row level security;

create policy "orders anon all" on orders
  for all
  to anon
  using (true)
  with check (true);

create index if not exists orders_created_at_idx on orders (created_at desc);
