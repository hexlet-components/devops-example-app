-- Each row contains one complete minute of traffic at the service gateway.
-- Use one uninterrupted recording at a time. All times are UTC on the same day.
WITH windows AS (
    SELECT
        minute_utc,
        COUNT(*) OVER last_five AS minutes_present,
        MIN(minute_utc) OVER last_five AS first_minute,
        SUM(http_5xx) OVER last_five AS errors,
        SUM(requests) OVER last_five AS requests
    FROM samples
    WHERE service = 'orders' AND environment = 'stage'
    WINDOW last_five AS (ORDER BY minute_utc ROWS BETWEEN 4 PRECEDING AND CURRENT ROW)
)
SELECT
    strftime('%H:%M', minute_utc, '+1 minute') AS evaluation_utc,
    100.0 * errors / NULLIF(requests, 0) AS percent_5xx
FROM windows
WHERE minutes_present = 5 AND first_minute = strftime('%H:%M', minute_utc, '-4 minutes')
ORDER BY minute_utc;
