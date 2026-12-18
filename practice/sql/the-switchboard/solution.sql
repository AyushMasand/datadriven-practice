select 
  flag_name,
  enabled,
  CASE 
    WHEN enabled = 'false' THEN 1 
    ELSE 0
  END AS disabled_flag
from(
select 
  flag_name,
  enabled,
  ROW_NUMBER() OVER(PARTITION BY flag_name ORDER BY updated desc) as rn
from feat_flags)t
where rn = 1
