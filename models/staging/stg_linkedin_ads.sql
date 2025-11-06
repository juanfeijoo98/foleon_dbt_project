-- stg_linkedin_ads.sql
-- Normalizes LinkedIn Ads performance data so it can be aligned with other ad platforms

SELECT
  CAST(day AS DATE) AS campaign_date,
  campaign_id,
  campaign_name,
  account_id,
  impressions,
  clicks,
  spend AS cost_usd,
  leads
FROM {{ source('linkedin_ads', 'campaign_performance') }};