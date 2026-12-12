select 
  svc_name,
  SUM(CASE 
    WHEN resolved is not null THEN 1 
  END) as resolved_count,
  SUM(CASE 
    WHEN resolved is null THEN 1 
  END) AS unresolved_count
from alert_events 
group by svc_name
