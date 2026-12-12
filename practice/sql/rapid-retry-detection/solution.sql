with failed_api as (
select 
  user_id,
  endpoint,
  call_time as failed_call_time
from api_calls
where LEFT(status,1) = 5 and err_msg is not null)

select 
  c.user_id,
  c.endpoint,
  f.failed_call_time,
  c.call_time as retry_call_time
from api_calls c 
join failed_api f
on c.user_id = f.user_id and c.endpoint = f.endpoint
and DATEDIFF(MINUTE,f.failed_call_time,c.call_time) < 5 and c.err_msg is Null
and c.call_time > f.failed_call_time
