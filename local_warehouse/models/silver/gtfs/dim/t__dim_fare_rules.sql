{{
  config(
    materialized = 'table',
    schema=var('gtfs_silver_schema'),
    tags=['silver', 'gtfs_areas']    
    )
}}


SELECT
    FARE_ID,
    ROUTE_ID,
    ORIGIN_ID,
    DESTINATION_ID,
    CONTAINS_ID,
    LDTS
FROM
    {{ ref('v__stg_fare_rules') }}
