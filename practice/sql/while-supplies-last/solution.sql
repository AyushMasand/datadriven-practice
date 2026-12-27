select 
  p.category,
  count(distinct p.product_id) as products_sold,
  SUM(t.total_amount) as total_revenue
from transactions t
join products p
on p.product_id = t.product_id and p.in_stock = true
group by p.category
order by 3 desc
