-- 1. Check total rows and delay minutes 
SELECT COUNT(*) AS incidents, SUM(min_delay) AS total_minutes
FROM ttc_delays
WHERE min_delay > 0;

-- Checks top 10 stations by total delay
SELECT station, SUM(min_delay) AS total_minutes
FROM ttc_delays
WHERE min_delay > 0
GROUP BY station
ORDER BY total_minutes DESC
LIMIT 10;

--Checks Delays by day
SELECT day, SUM(min_delay) AS total_minutes
FROM ttc_delays
WHERE min_delay > 0
GROUP BY day
ORDER BY total_minutes DESC;

-- Filter to one subway line
SELECT station, SUM(min_delay) AS total_minutes
FROM ttc_delays
WHERE line = 'YU' AND min_delay > 0
GROUP BY station
ORDER BY total_minutes DESC;
