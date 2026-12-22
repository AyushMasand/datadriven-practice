select 
  p.product_name,
  SUM(COALESCE((t.total_amount),0)) as electronics_total
from products p
left join transactions t
on p.product_id = t.product_id and p.category = 'Electronics'
group by p.product_name
ORDER BY 2 desc
