-- stg_hubspot.sql
-- Brings HubSpot deals/leads into a unified structure so we can join revenue later

SELECT
  deal_id,
  contact_id,
  dealname AS deal_name,
  CAST(createdate AS DATE) AS create_date,
  CAST(closedate AS DATE) AS close_date,
  amount AS deal_amount,
  dealstage
FROM {{ source('hubspot', 'deals') }};