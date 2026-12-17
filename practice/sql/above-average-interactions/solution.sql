select 
  user_id,
  count(session_id) as total_sessions
from user_sessions
group by user_id
having count(session_id) > (select count(*) * 1.0 / count(distinct user_id) from user_sessions)
order by 2 desc,1 asc
