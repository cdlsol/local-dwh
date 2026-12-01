{{
  config(
    materialized = 'incremental',
    incremental_strategy='merge',
    unique_key='ROUTE_ID',
    schema=var('gtfs_silver_schema'),
    tags=['silver', 'gtfs_areas']    
    )
}}


SELECT
    ROUTE_ID,
    AGENCY_ID,
    ROUTE_SHORT_NAME,
    ROUTE_LONG_NAME,
    ROUTE_DESC,
    ROUTE_TYPE,
    ROUTE_URL,
    LDTS
FROM
    {{ ref('v__stg_routes') }}
