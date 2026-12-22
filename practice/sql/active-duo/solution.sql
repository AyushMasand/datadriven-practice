select 
  u.username
from users u
join transactions t
on u.user_id = t.user_id
join user_sessions s
on s.user_id = u.user_id
group by u.username
order by 1
