select 
  t.user_id,
  count(*) as purchase_count
from transactions t 
join products p 
on p.product_id = t.product_id and p.category = 'Electronics'
group by t.user_id
order by 2 desc;
