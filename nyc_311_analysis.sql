-- NYC 311 October 2026: Queens DSNY only
-- Dates are stored in ISO 8601 text format. Cutoff is exclusive: 2026-11-01 00:00:00.
CREATE TABLE IF NOT EXISTS service_requests (
    request_id TEXT PRIMARY KEY,
    created_date TEXT NOT NULL,
    closed_date TEXT,
    agency TEXT NOT NULL,
    borough TEXT NOT NULL,
    problem_category TEXT NOT NULL
);

-- 1. Total requests opened in October 2026
SELECT COUNT(*) AS total_requests
FROM service_requests;

-- 2. October requests still open at the November 1 cutoff, by category
-- Blank close timestamp or close timestamp >= cutoff counts as open at month-end.
SELECT problem_category,
       COUNT(*) AS month_end_backlog
FROM service_requests
WHERE closed_date IS NULL
   OR closed_date = ''
   OR closed_date >= '2026-11-01 00:00:00'
GROUP BY problem_category
ORDER BY month_end_backlog DESC, problem_category;

-- 3. Average days to close by category
-- Include only valid requests closed before the cutoff; show the included count.
SELECT problem_category,
       COUNT(*) AS tickets_included,
       ROUND(AVG(julianday(closed_date) - julianday(created_date)), 2) AS avg_days_to_close
FROM service_requests
WHERE closed_date IS NOT NULL
  AND closed_date <> ''
  AND closed_date < '2026-11-01 00:00:00'
  AND closed_date >= created_date
GROUP BY problem_category
ORDER BY avg_days_to_close DESC, problem_category;

-- 3b. Overall average days to close for the dashboard KPI
-- Same eligibility rules as query 3, across all categories.
SELECT COUNT(*) AS tickets_included,
       ROUND(AVG(julianday(closed_date) - julianday(created_date)), 2) AS avg_days_to_close
FROM service_requests
WHERE closed_date IS NOT NULL
  AND closed_date <> ''
  AND closed_date < '2026-11-01 00:00:00'
  AND closed_date >= created_date;

-- 4. Weekly incoming volume (weeks start Monday)
SELECT date(created_date,
            '-' || ((CAST(strftime('%w', created_date) AS INTEGER) + 6) % 7) || ' days') AS week_start_monday,
       COUNT(*) AS requests_opened
FROM service_requests
GROUP BY week_start_monday
ORDER BY week_start_monday;
