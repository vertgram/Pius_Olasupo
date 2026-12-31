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

--2 calculating the purchase event rate

  SELECT
  traffic_source.source AS source,
  COUNT(DISTINCT user_pseudo_id) AS total_users,
  COUNTIF(event_name = 'purchase') AS purchases,
  ROUND(
    SAFE_DIVIDE(
      COUNTIF(event_name = 'purchase'),
      COUNT(DISTINCT user_pseudo_id)
    ) * 100,
    2
  ) AS purchase_events_per_100_users
FROM
  `bigquery-public-data.ga4_obfuscated_sample_ecommerce.events_20201101`
GROUP BY
  source
ORDER BY
  purchase_events_per_100_users DESC;

  --3 investigate the funnel

  SELECT
  event_name,
  COUNT(DISTINCT user_pseudo_id) AS unique_users
FROM
  `bigquery-public-data.ga4_obfuscated_sample_ecommerce.events_20201101`
WHERE
  event_name IN (
    'page_view',
    'view_item',
    'add_to_cart',
    'purchase'
  )
GROUP BY
  event_name
ORDER BY
  unique_users DESC;
