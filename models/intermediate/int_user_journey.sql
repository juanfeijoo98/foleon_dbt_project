-- int_user_journey.sql
-- Builds a user-level journey so attribution models can be applied later

SELECT
  user_pseudo_id,
  MIN(event_date) AS first_touch_date,
  MAX(event_date) AS last_touch_date,
  ARRAY_AGG(DISTINCT campaign_name IGNORE NULLS) AS campaigns_touched,
  COUNT(DISTINCT session_id) AS total_sessions
FROM {{ ref('int_campaign_touchpoints') }}
GROUP BY 1;