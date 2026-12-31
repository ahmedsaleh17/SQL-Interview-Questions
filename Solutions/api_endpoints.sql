-- first we need to get all uniques endpoints  
with endpoints as 
(
  select distinct(trim(endpoint)) endpoint
  from api_calls
)


-- second we need to count the slashes and ignore the last character if it's slash \

select 
  endpoint, 
  length( regexp_replace(rtrim(endpoint, '/'), '[a-zA-Z0-9]', '')) as word_count
from endpoints 
order by word_count desc


