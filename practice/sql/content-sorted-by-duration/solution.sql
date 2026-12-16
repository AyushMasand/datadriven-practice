SELECT 
  content_id,
  title,
  content_type,
  duration_seconds,
  creator_id,
  publish_date,
  CAST(duration_seconds as decimal) as duration_decimal,
  CAST((select max(duration_seconds) from content_items) AS decimal) - duration_seconds as diff_from_longest
FROM content_items
