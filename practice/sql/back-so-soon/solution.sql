select 
  t.user_id,
  t.transaction_date
from transactions t
join transactions f 
on f.user_id = t.user_id and t.transaction_date < f.transaction_date 
and DATEDIFF(DAY,t.transaction_date,f.transaction_date) BETWEEN 1 and 7
group by t.user_id,t.transaction_date
