select 
  count(distinct user_id) * 100.0 / (select count(user_id) from users) as viewer_pct
from content_views
