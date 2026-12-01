-- Starter schema for Mumtaz dashboard. Apply in Supabase SQL Editor after reviewing.
create table public.students (
  id uuid primary key default gen_random_uuid(), full_name text not null,
  class_name text not null check (class_name in ('Star Pagi','Star Siang','Star Sore','Sun Pagi','Sun Sore')),
  active boolean not null default true, created_at timestamptz not null default now()
);
create table public.attendance (
  id uuid primary key default gen_random_uuid(), student_id uuid not null references public.students(id) on delete cascade,
  class_name text not null, attendance_date date not null, status text not null check(status in ('Hadir','Izin','Sakit','Alpa')),
  counted boolean not null default false, created_by uuid references auth.users(id), created_at timestamptz not null default now(),
  unique(student_id, attendance_date)
);
create table public.lessons (
  id uuid primary key default gen_random_uuid(), class_name text not null, lesson_date date not null,
  theme text, area text, activity text, islamic_integration text, class_evaluation text,
  created_by uuid references auth.users(id), created_at timestamptz not null default now()
);
create table public.child_reports (
  id uuid primary key default gen_random_uuid(), student_id uuid not null references public.students(id) on delete cascade,
  lesson_id uuid references public.lessons(id) on delete set null, report_date date not null,
  activity text, observation text, adab_independence text, teacher_note text,
  created_by uuid references auth.users(id), created_at timestamptz not null default now()
);
create table public.billing_cycles (
  id uuid primary key default gen_random_uuid(), student_id uuid not null references public.students(id) on delete cascade,
  cycle_number integer not null default 1, attendance_count integer not null default 0 check(attendance_count between 0 and 10),
  amount integer not null default 625000, status text not null default 'active' check(status in ('active','due','paid')),
  due_at timestamptz, paid_at timestamptz, payment_method text, admin_note text, created_at timestamptz not null default now()
);
-- Note: row-level security and role policies must be configured before real student data is used.
