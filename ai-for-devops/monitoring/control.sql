SELECT
    SUM(http_5xx) AS errors,
    SUM(requests) AS requests,
    100.0 * SUM(http_5xx) / NULLIF(SUM(requests), 0) AS percent_5xx
FROM samples
WHERE service = 'orders'
    AND environment = 'stage'
    AND minute_utc >= '10:05'
    AND minute_utc < '10:10';
