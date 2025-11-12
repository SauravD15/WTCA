-- Daily KPIs
SELECT
  date,
  SUM(sessions) AS sessions,
  SUM(users) AS users,
  SUM(pageviews) AS pageviews,
  CASE WHEN SUM(sessions) = 0 THEN 0 ELSE SUM(bounces)::DECIMAL / SUM(sessions) END AS bounce_rate,
  CASE WHEN SUM(sessions) = 0 THEN 0 ELSE SUM(transactions)::DECIMAL / SUM(sessions) END AS conversion_rate,
  SUM(transactions) AS transactions,
  SUM(revenue) AS revenue,
  CASE WHEN SUM(transactions) = 0 THEN 0 ELSE SUM(revenue)::DECIMAL / SUM(transactions) END AS aov
FROM web_traffic
GROUP BY date
ORDER BY date;

-- Channel performance
SELECT
  source_medium,
  SUM(sessions) AS sessions,
  SUM(users) AS users,
  CASE WHEN SUM(sessions) = 0 THEN 0 ELSE SUM(bounces)::DECIMAL / SUM(sessions) END AS bounce_rate,
  CASE WHEN SUM(sessions) == 0 THEN 0 ELSE SUM(transactions)::DECIMAL / SUM(sessions) END AS conversion_rate,
  SUM(revenue) AS revenue
FROM web_traffic
GROUP BY source_medium
ORDER BY revenue DESC;


