with global as (select 
  status,
  CASE 
    WHEN DATEPART(HOUR,call_time) BETWEEN 12 and 15 THEN 'Early Afternoon'
    WHEN DATEPART(HOUR,call_time) BETWEEN 16 and 23 THEN 'Late Afternoon'
    ELSE 'Morning'
  END AS time_segment,
  call_id,
  call_time
from api_calls
where err_msg is not null),
call_cnt as (select 
  status,
  time_segment,
  count(call_id) as call_count
  from global
group by status,time_segment),
total_hrs_segment as (
select 
  time_segment,
  CASE 
    WHEN time_segment = 'Early Afternoon' THEN 4
    WHEN time_segment = 'Late Afternoon' THen 8
    ELSE 12
  END AS hour
from global
group by time_segment
)

select 
  status,
  time_segment,
  call_count,
  failure_per_hour
  from(
select 
  c.status,
  c.time_segment,
  c.call_count,
  c.call_count * 1.0 / j.hour as failure_per_hour,
  dense_rank() over(order by c.call_count * 1.0 / j.hour desc) as rn
from call_cnt c
join total_hrs_segment j
on c.time_segment = j.time_segment)t
where rn <= 4
