{{
  config(
    materialized='table'
  )
}}

-- Source: DBT_NK.STG_INVESTMENTS
-- Target: Defined in dbt_project.yml

SELECT *
FROM {{ source('dbt_nk', 'STG_INVESTMENTS') }}
WHERE TICKER = 'AAPL'