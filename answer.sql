-- TYPE YOUR SQL QUERY BELOW

-- PART 1: Create a SQL query that maps out the daily average users before and after the feature change
-- The Kanban Board launched on 2018-06-02. DAU = distinct users who logged in on a given day.

-- 1a. Average daily active users before vs. after the launch
SELECT
    CASE WHEN day < '2018-06-02' THEN 'before' ELSE 'after' END AS period,
    COUNT(*)                          AS days_in_period,
    ROUND(AVG(daily_active_users), 2) AS avg_daily_active_users
FROM (
    SELECT
        date(login_timestamp, 'unixepoch') AS day,
        COUNT(DISTINCT user_id)            AS daily_active_users
    FROM login_history
    GROUP BY day
)
GROUP BY period
ORDER BY period DESC;

-- 1b. Daily active users for every day (data for the line graph)
SELECT
    date(login_timestamp, 'unixepoch') AS day,
    COUNT(DISTINCT user_id)            AS daily_active_users
FROM login_history
GROUP BY day
ORDER BY day;


-- PART 2: Create a SQL query that indicates the number of status changes by card
-- Rows with oldStatus NULL are card creations, not status changes, so they are excluded.
SELECT
    cardID,
    COUNT(*) AS status_changes
FROM card_change_history
WHERE oldStatus IS NOT NULL
  AND oldStatus <> newStatus
GROUP BY cardID
ORDER BY status_changes DESC, cardID;