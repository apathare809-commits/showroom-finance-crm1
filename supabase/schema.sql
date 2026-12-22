-- Run in the Supabase SQL Editor before starting the app.
create extension if not exists pgcrypto;

create table if not exists public.leads (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  lead_id text not null,
  login_date date,
  customer_name text not null default '',
  mobile text default '',
  customer_email text default '',
  customer_city text default '',
  car_model text default '',
  variant text default '',
  executive text default '',
  dealer_name text default '',
  lead_source text default '',
  on_road_price numeric default 0,
  down_payment numeric default 0,
  loan_amount numeric default 0,
  loan_type text default 'New Car Loan',
  processing_fee numeric default 0,
  interest_rate numeric default 0,
  tenure_months integer default 60,
  preferred_bank text default '',
  login_bank text default '',
  bank_reference_no text default '',
  employment text default '',
  monthly_income numeric default 0,
  cibil_score numeric,
  query_details text default '',
  stage text default 'New Lead',
  loan_status text default 'New',
  document_status text default 'Pending',
  documents_pending jsonb not null default '[]'::jsonb,
  last_follow_up date,
  next_follow_up date,
  priority text default 'Warm',
  next_action text default '',
  sanction_date date,
  sanction_valid_until date,
  sanction_amount numeric default 0,
  agreement_date date,
  mandate_status text default 'Pending',
  disbursement_date date,
  disbursement_amount numeric default 0,
  rto_status text default 'Pending',
  insurance_status text default 'Pending',
  pdd_status text default 'Pending',
  expected_delivery date,
  actual_delivery date,
  delivery_status text default 'Pending',
  remarks text default '',
  lost_reason text default '',
  doc_items jsonb not null default '{}'::jsonb,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  unique(user_id, lead_id)
);
create index if not exists leads_user_created_idx on public.leads(user_id, created_at desc);
create index if not exists leads_user_followup_idx on public.leads(user_id, next_follow_up);

create table if not exists public.followups (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  lead_id uuid references public.leads(id) on delete cascade,
  customer_name text not null default '',
  followup_date date not null default current_date,
  mode text not null default 'Call',
  customer_response text default '',
  bank_response text default '',
  next_action text default '',
  next_follow_up date,
  owner text default '',
  remarks text default '',
  created_at timestamptz not null default now()
);
create index if not exists followups_user_created_idx on public.followups(user_id, created_at desc);

alter table public.leads enable row level security;
alter table public.followups enable row level security;
drop policy if exists "Users manage their own leads" on public.leads;
create policy "Users manage their own leads" on public.leads for all using (auth.uid() = user_id) with check (auth.uid() = user_id);
drop policy if exists "Users manage their own followups" on public.followups;
create policy "Users manage their own followups" on public.followups for all using (auth.uid() = user_id) with check (auth.uid() = user_id);

-- Optional updated_at trigger.
create or replace function public.touch_updated_at()
returns trigger language plpgsql as $$
begin new.updated_at = now(); return new; end; $$;
drop trigger if exists leads_touch_updated_at on public.leads;
create trigger leads_touch_updated_at before update on public.leads
for each row execute function public.touch_updated_at();
