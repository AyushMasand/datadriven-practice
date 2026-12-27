select
  device,
  total_dwell_ms,
  ROUND(SUM(pct) OVER(ORDER BY total_dwell_ms desc),2) as running_pc
  from(select 
  lower(device) as device,
  SUM(COALESCE(dur_ms,0)) as total_dwell_ms,
  SUM(COALESCE(dur_ms,0)) * 100.0 / SUM(SUM(COALESCE(dur_ms,0))) OVER() AS pct
from page_views
group by lower(device))T
