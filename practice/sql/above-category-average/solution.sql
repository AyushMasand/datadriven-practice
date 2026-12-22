select
  product_name,
  product_avg,
  category_avg
  from(select 
  p.product_name,
  AVG(t.total_amount) OVER(PARTITION BY p.product_name) as product_avg,
  AVG(t.total_amount) OVER(PARTITION BY p.category) as category_avg
from transactions t 
join products p
on p.product_id = t.product_id)t
where product_avg > category_avg
group by product_name,product_avg,category_avg
