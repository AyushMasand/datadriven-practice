with all_qua as (select 
  '2023-01-01 00:00:00' as quarters
UNION ALL 
select 
  DATEADD(MONTH,3,quarters)
from all_qua
where DATEADD(MONTH,3,quarters) <= '2025-10-01')

select 
    *,
    avg_latency - prev_avg_latency as qoq_change
from(
select 
  CONCAT(YEAR(a.quarters),'-','Q',QUARTER(a.quarters)) as quarter,
  COALESCE(AVG(c.latency),120) AS avg_latency,
  LAG(COALESCE(AVG(c.latency),120)) OVER(ORDER BY CONCAT(YEAR(a.quarters),'-','Q',QUARTER(a.quarters))) as prev_avg_latency
from all_qua a
left join api_calls c
on CONCAT(YEAR(a.quarters),'-','Q',QUARTER(a.quarters)) = CONCAT(YEAR(c.call_time),'-','Q',QUARTER(c.call_time))
 and YEAR(c.call_time) < 2026 and c.endpoint = '/api/v1/orders'
group by CONCAT(YEAR(a.quarters),'-','Q',QUARTER(a.quarters)))t
