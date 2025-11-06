# Foleon Marketing Attribution – DBT Project

This DBT project models data from Google Ads, LinkedIn Ads, Google Analytics 4, and HubSpot into a unified multi-touch attribution dataset stored in BigQuery.

## Structure
- **staging/** → source-level cleaning and standardization  
- **intermediate/** → joins and attribution logic  
- **marts/** → final business models (ROAS, AOV, attributed revenue)

All transformations follow DBT modular principles and are designed for scalability and transparency.