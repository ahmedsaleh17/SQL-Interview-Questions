WITH regions_data AS 
(
  -- Cloud costs: money goes out
  SELECT 
    region, 
    TO_CHAR(bill_date, 'YYYY-MM') AS event_date,
    -amount::NUMERIC as amount
  FROM cloud_costs
  
  UNION ALL 
    
  -- Team allocations: money comes in
  SELECT 
    region, 
    period AS event_date , 
    amount::numeric as amount 
  FROM cost_allocs
), 
monthly_data AS 
(
  SELECT
    region, 
    event_date, 
    SUM(amount) amt
  FROM regions_data
  GROUP BY region, event_date
)

SELECT 
  region, 
  event_date, 
  amt, 
  SUM(amt) over(
    partition by region 
    order by event_date
    rows between unbounded preceding and current row
  ) as running_balance
  
FROM monthly_data
ORDER BY region, event_date


