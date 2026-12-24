select
  method,
  endpoint,
  latency
from(
select 
  UPPER(method) AS method,
  endpoint,
  latency,
  DENSE_RANK() OVER(PARTITION BY UPPER(method) ORDER BY latency desc) as rn
from api_calls)t
where rn = 2
