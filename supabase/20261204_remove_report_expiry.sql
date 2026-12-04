-- Manual only. Do not run from the app or from CI.
-- expires_at is currently NOT NULL, so the constraint has to be dropped
-- before existing rows can be cleared. The live cron job is
-- delete-expired-rld-reports (daily 17:03 UTC).

alter table public.diagnoses
  alter column expires_at drop not null;

update public.diagnoses
set expires_at = null
where expires_at is not null;

select cron.unschedule('delete-expired-rld-reports');
