-- Shared "Sent forms" list (Wade, 30-11-2026): one line per form emailed or incident submitted.
-- Subject only (form – date – job – initials), never the form's contents. Kept 7 days.
CREATE TABLE IF NOT EXISTS sent_log (
  id        TEXT PRIMARY KEY,
  subject   TEXT NOT NULL,
  who       TEXT NOT NULL DEFAULT '',
  sent_at   TEXT NOT NULL
);
CREATE INDEX IF NOT EXISTS sent_log_time ON sent_log(sent_at);
