WITH hours_latency AS 
(
  SELECT 
    EXTRACT(HOUR FROM call_time) hour, 
    latency
  FROM api_calls

)


SELECT
  hour, 
  AVG(latency) avg_latency
FROM hours_latency 
WHERE hour BETWEEN 15 AND 17
GROUP BY hour

