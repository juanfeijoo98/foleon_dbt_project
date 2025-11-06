-- fct_attribution.sql
-- Fact table to analyze attributed performance per campaign / user

SELECT
  t.user_pseudo_id,
  t.campaign_id,
  t.campaign_name,
  t.event_date,
  -- in a real scenario here we would apply the selected MTA model
  1 AS touchpoint_weight,
  COALESCE(h.deal_amount, 0) AS attributed_revenue
FROM {{ ref('int_campaign_touchpoints') }} t
LEFT JOIN {{ ref('stg_hubspot') }} h
  ON t.user_pseudo_id = h.contact_id  -- these one depends on ID strategy
  AND t.event_date <= h.close_date;