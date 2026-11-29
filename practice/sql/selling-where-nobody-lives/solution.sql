select distinct
   region 
from orders 
where status IN ('Shipped','Completed') and region is not Null and profit > 1200
