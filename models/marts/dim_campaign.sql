-- dim_campaign.sql
-- Simple dimension for campaign attributes, unified across platforms

SELECT DISTINCT
  campaign_id,
  campaign_name,
  'google_ads' AS source_platform
FROM {{ ref('stg_google_ads') }}

UNION DISTINCT

SELECT DISTINCT
  campaign_id,
  campaign_name,
  'linkedin_ads' AS source_platform
FROM {{ ref('stg_linkedin_ads') }};