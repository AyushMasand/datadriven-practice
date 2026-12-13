select 
  *,
  CAST((active_signup_days - prev_year_active_days) * 100.0 / prev_year_active_days AS decimal(10,0)) as yoy_growth_pct
from(select 
  year(signup_date) as signup_year,
  COUNT(distinct DATETRUNC(DAY,signup_date)) as active_signup_days,
  LAG(COUNT(distinct DATETRUNC(DAY,signup_date))) OVER(ORDER BY year(signup_date)) AS prev_year_active_days
from users
group by year(signup_date))t
