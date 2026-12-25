with signup_month as (
  select 
    user_id,
    signup_date
  from users
  where account_status NOT IN ('pending_verification')
)

select
  FORMAT(cohort_month,'yyyy-MM') as cohort_month,
  total_signups,
  retained_users,
  ROUND(retained_users * 100.0 / total_signups,1) as retention_pct
  from(
select
  DATETRUNC(MONTH,m.signup_date) as cohort_month,
  COUNT(DISTINCT m.user_id) as total_signups,
  COUNT(DISTINCT CASE 
    WHEN DATEDIFF(DAY,m.signup_date,DATETRUNC(DAY,v.viewed_at)) >= 7 THEN m.user_id
    END) as retained_users
from signup_month m 
left join page_views v 
on v.user_id = m.user_id and m.signup_date < DATETRUNC(DAY,v.viewed_at)
group by DATETRUNC(MONTH,m.signup_date))t
ORDER BY YEAR(cohort_month),MONTH(cohort_month)
