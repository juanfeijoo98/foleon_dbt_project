-- stg_google_ads.sql
-- Cleans and standardizes Google Ads campaign data

SELECT
  CAST(date AS DATE) AS campaign_date,
  campaign_id,
  campaign_name,
  customer_id,
  impressions,
  clicks,
  cost / 1000000 AS cost_usd,
  conversions
FROM {{ source('google_ads', 'campaign_performance') }};