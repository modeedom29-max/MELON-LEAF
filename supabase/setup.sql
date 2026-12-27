create table if not exists public.orders (
  order_id text primary key,
  mode text not null,
  customer_name text not null,
  customer_phone text not null,
  note text not null default '',
  items jsonb not null check (jsonb_typeof(items) = 'array'),
  total numeric(10, 2) not null check (total >= 0),
  slip_name text,
  slip_data_url text,
  status text not null default 'New'
    check (status in ('New', 'Preparing', 'Ready', 'Completed', 'Rejected')),
  created_at timestamptz not null default now()
);

create index if not exists orders_created_at_idx
  on public.orders (created_at desc);

create table if not exists public.order_owners (
  user_id uuid primary key references auth.users (id) on delete cascade
);

alter table public.orders enable row level security;
alter table public.order_owners enable row level security;

revoke all on public.orders from anon, authenticated;
revoke all on public.order_owners from anon, authenticated;
grant usage on schema public to anon, authenticated;
grant insert (
  order_id,
  mode,
  customer_name,
  customer_phone,
  note,
  items,
  total,
  slip_name,
  slip_data_url,
  status
) on public.orders to anon;
grant select on public.orders to authenticated;
grant update (status) on public.orders to authenticated;
grant select (user_id) on public.order_owners to authenticated;

drop policy if exists "Anyone can submit a new order" on public.orders;
create policy "Anyone can submit a new order"
  on public.orders for insert to anon
  with check (
    status = 'New'
    and length(trim(order_id)) between 1 and 80
    and length(trim(customer_name)) between 1 and 160
    and length(trim(customer_phone)) between 1 and 80
    and jsonb_array_length(items) > 0
  );

drop policy if exists "Owners can read orders" on public.orders;
create policy "Owners can read orders"
  on public.orders for select to authenticated
  using (
    exists (
      select 1 from public.order_owners
      where user_id = (select auth.uid())
    )
  );

drop policy if exists "Owners can update order status" on public.orders;
create policy "Owners can update order status"
  on public.orders for update to authenticated
  using (
    exists (
      select 1 from public.order_owners
      where user_id = (select auth.uid())
    )
  )
  with check (
    exists (
      select 1 from public.order_owners
      where user_id = (select auth.uid())
    )
  );

drop policy if exists "Owners can verify their own access" on public.order_owners;
create policy "Owners can verify their own access"
  on public.order_owners for select to authenticated
  using (user_id = (select auth.uid()));

-- After creating the owner in Supabase Auth, allow that user to access orders:
-- insert into public.order_owners (user_id) values ('<OWNER_AUTH_USER_UUID>');
