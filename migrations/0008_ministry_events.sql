-- Distinguish youth activities from ministry-wide events without changing existing event types.
ALTER TABLE events ADD COLUMN calendar_scope TEXT NOT NULL DEFAULT 'youth'
  CHECK(calendar_scope IN ('youth','ministry'));

-- Import only confirmed RLM events that are still active or upcoming as of 15 December 2026.
-- PASN is already in progress; this record is dated today and retains the full official date range.
INSERT OR IGNORE INTO events
 (id,title,date,start_time,end_time,location,description,category,event_type,all_day,source_event_id,published,cancelled,created_at,updated_at,calendar_scope)
VALUES
 ('a1c2d3e4-f5a6-4789-8abc-123456789001',
  'Prophetic Apostolic School for the Nations (PASN)',
  '2026-12-15','00:00',NULL,'Madlangemphisi, Eswatini',
  'Official dates: 14–18 December 2026. This programme is already underway. Source: https://revivallifeministry.org/ and https://revivallifeministry.org/rlmdec2026/app/',
  'activity','activity',1,'rlm:pasn:2026-12-14-18',1,0,'2026-12-15T00:00:00.000Z','2026-12-15T00:00:00.000Z','ministry'),
 ('a1c2d3e4-f5a6-4789-8abc-123456789002',
  'Annual Crossover Prayer Service',
  '2026-12-31','18:00',NULL,'Madlangemphisi, Eswatini',
  'Ministry-wide crossover prayer service. Starts at 18:00. Source: https://revivallifeministry.org/rlmdec2026/app/',
  'activity','activity',0,'rlm:crossover:2026-12-31',1,0,'2026-12-15T00:00:00.000Z','2026-12-15T00:00:00.000Z','ministry');
