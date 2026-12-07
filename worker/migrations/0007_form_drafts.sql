-- Shared drafts for forms filled in over time on more than one phone (Landowner Access Agreements; Wade 07-12-2026).
CREATE TABLE IF NOT EXISTS form_drafts (
  id          TEXT PRIMARY KEY,
  form        TEXT NOT NULL,          -- 'access' | 'accessOther'
  title       TEXT NOT NULL DEFAULT '',
  data        TEXT NOT NULL,          -- JSON: the form's answers (incl. signature images)
  created_at  TEXT NOT NULL,
  updated_at  TEXT NOT NULL
);
CREATE INDEX IF NOT EXISTS form_drafts_form ON form_drafts(form, updated_at);
