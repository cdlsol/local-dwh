{{
config(
    materialized = 'view',
    schema=var('gtfs_bronze_schema'),
    tags=['bronze', 'gtfs_fare_rules']
    )
}}

SELECT
    FARE_ID,
    ROUTE_ID,
    ORIGIN_ID,
    DESTINATION_ID,
    CONTAINS_ID,
    CURRENT_TIMESTAMP AS LDTS
FROM
    {{ source('gtfs', 'fare_rules') }}