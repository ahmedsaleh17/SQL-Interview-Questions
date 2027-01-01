select 
  event_timestamp::date as event_day,
  age_bucket as region , 
  sum(case when event_type = 'crash'  or event_type = 'error' then 1 else 0 end) / 
  sum(case when event_type = 'open' then 1 else null end)  as error_rate 
from event_data evd 
join users u 
on evd.user_id = u.user_id 
where age_bucket is not null and evd.event_type in ('open', 'error', 'crash')
group by event_timestamp::date , age_bucket
order by event_day, region





