-- Build a readable identifier for deployments close to the slowest duration.
SELECT 
  svc_name || ':' || version || ' (deploy #' ||  log_id::text || ')' as full_identifier , 
  dur_secs
FROM
( 
  select 
    log_id, 
    svc_name, 
    version, 
    dur_secs, 
    -- Measure how far each deployment is below the maximum duration.
    max(dur_secs) over() - dur_secs as diff
  
  from deploy_logs
)T
-- Keep deployments no more than 10 seconds faster than the slowest one.
where diff <=10
-- Group results by service, then show deployments in log order.
order by svc_name, log_id 




