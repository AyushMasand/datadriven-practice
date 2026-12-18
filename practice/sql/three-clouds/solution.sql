select 
  amount
from cloud_costs
where UPPER(provider) IN ('GCP','AZURE')
order by 1 asc
