{{
    config(
        materialized='view',
        schema=var('gtfs_bronze_schema'),
        tags=['bronze', 'gtfs_routes']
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
    CURRENT_TIMESTAMP AS LDTS
FROM
    {{ source('gtfs', 'routes') }}
