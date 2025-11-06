-- stg_ga4.sql
-- Flattens GA4 events to the fields we need for attribution

SELECT
  PARSE_DATE('%Y%m%d', event_date) AS event_date,
  user_pseudo_id,
  session_id,
  event_name,
  event_timestamp,
  (SELECT value.string_value FROM UNNEST(event_params) WHERE key = 'source') AS source,
  (SELECT value.string_value FROM UNNEST(event_params) WHERE key = 'medium') AS medium,
  (SELECT value.string_value FROM UNNEST(event_params) WHERE key = 'campaign') AS campaign,
  (SELECT value.int_value FROM UNNEST(event_params) WHERE key = 'value') AS event_value
FROM {{ source('ga4', 'events') }};