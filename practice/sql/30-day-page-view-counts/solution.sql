select 
  user_id,
  count(*) as total_views
from page_views
where Year(viewed_at) = 2025 and viewed_at <= '2025-12-28 11:59:59'
group by user_id
