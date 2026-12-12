select
  team_name,
  entry_label,
  amount
from(
select 
  team_name,
  CONCAT(svc_name,' - ',region) as entry_label,
  amount,
  ROW_NUMBER() OVER(PARTITION BY team_name ORDER BY amount desc) as rn
from cost_allocs)t
where rn <= 3
order by team_name asc
