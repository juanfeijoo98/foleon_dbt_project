-- int_campaign_touchpoints.sql
-- Combines GA4 sessions/events with ad platforms to create touchpoint-level records

WITH ga AS (
    SELECT
      event_date,
      user_pseudo_id,
      session_id,
      source,
      medium,
      campaign
    FROM {{ ref('stg_ga4') }}
),

google AS (
    SELECT
      campaign_date,
      campaign_id,
      campaign_name,
      cost_usd,
      clicks,
      impressions
    FROM {{ ref('stg_google_ads') }}
),

linkedin AS (
    SELECT
      campaign_date,
      campaign_id,
      campaign_name,
      cost_usd,
      clicks,
      impressions
    FROM {{ ref('stg_linkedin_ads') }}
)

SELECT
  ga.user_pseudo_id,
  ga.session_id,
  ga.event_date,
  COALESCE(ga.campaign, google.campaign_name, linkedin.campaign_name) AS campaign_name,
  COALESCE(google.campaign_id, linkedin.campaign_id) AS campaign_id,
  COALESCE(google.cost_usd, linkedin.cost_usd) AS cost_usd,
  ga.source,
  ga.medium
FROM ga
LEFT JOIN google
  ON ga.event_date = google.campaign_date
  AND ga.campaign = google.campaign_name
LEFT JOIN linkedin
  ON ga.event_date = linkedin.campaign_date
  AND ga.campaign = linkedin.campaign_name;