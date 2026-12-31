SELECT
  traffic_source.source AS source,
  COUNT(DISTINCT user_pseudo_id) AS total_users,
  COUNTIF(event_name = 'page_view') AS page_views,
  COUNTIF(event_name = 'purchase') AS purchases
FROM
  `bigquery-public-data.ga4_obfuscated_sample_ecommerce.events_20201101`
GROUP BY
  source
ORDER BY
  total_users DESC;
