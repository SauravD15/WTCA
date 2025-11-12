CREATE TABLE IF NOT EXISTS web_traffic (
  date DATE,
  source_medium VARCHAR(100),
  sessions INTEGER,
  users INTEGER,
  pageviews INTEGER,
  bounces INTEGER,
  transactions INTEGER,
  revenue DECIMAL(12,2)
);


