select 
  region,
  amount as min_cost
from(
select 
  region,
  amount,
  row_number() over(partition by region order by amount) as rn
from cloud_costs
where amount is not null)t
where rn = 1
