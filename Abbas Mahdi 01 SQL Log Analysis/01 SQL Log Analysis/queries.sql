-- 01 SQL Log Analysis queries
-- Fake lab login data only.

-- Failed logins by user
SELECT username, COUNT(*) AS failed_count
FROM login_events
WHERE status = 'failed'
GROUP BY username
ORDER BY failed_count DESC;

-- Failed logins by source IP
SELECT source_ip, COUNT(*) AS failed_count
FROM login_events
WHERE status = 'failed'
GROUP BY source_ip
ORDER BY failed_count DESC;

-- After hours logins, 10pm to before 6am
SELECT event_time, username, source_ip, status, computer
FROM login_events
WHERE CAST(strftime('%H', event_time) AS INTEGER) >= 22
   OR CAST(strftime('%H', event_time) AS INTEGER) < 6
ORDER BY event_time;

-- Success by a user who also had failures
SELECT event_time, username, source_ip, status, computer
FROM login_events
WHERE status = 'success'
  AND username IN (
    SELECT username
    FROM login_events
    WHERE status = 'failed'
  )
ORDER BY event_time;
