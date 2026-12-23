select 
  p.category,
  SUM(p.price * r.quantity) as total_revenue
from products p
join transactions r 
on r.product_id = p.product_id
group by p.category
