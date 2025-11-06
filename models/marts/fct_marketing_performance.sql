-- fct_marketing_performance.sql
-- High-level table for dashboards (ROI, spend, conversions)

SELECT
  campaign_id,
  campaign_name,
  DATE(event_date) AS event_date,
  SUM(cost_usd) AS total_cost,
  SUM(attributed_revenue) AS total_revenue,
  SAFE_DIVIDE(SUM(attributed_revenue), SUM(cost_usd)) AS roas
FROM {{ ref('fct_attribution') }}
GROUP BY 1,2,3
ORDER BY event_date DESC;