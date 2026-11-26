{{
config(
    materialized = 'view',
    schema=var('gtfs_silver_schema'),
    tags=['silver', 'gtfs_fare_rules']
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
    {{ ref('v__raw_fare_rules') }}