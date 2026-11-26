{{
config(
    materialized = 'view',
    schema=var('gtfs_silver_schema'),
    tags=['silver', 'gtfs_stops']
    )
}}

SELECT
    STOP_ID,
    STOP_CODE,
    STOP_NAME,
    STOP_DESC,
    STOP_LAT,
    STOP_LON,
    ZONE_ID,
    STOP_URL,
    LOCATION_TYPE,
    PARENT_STATION,
    WHEELCHAIR_BOARDING,
    PLATFORM_CODE,
    VEHICLE_TYPE,
    DIGISTOP_ID,
    LDTS
FROM
    {{ ref('v__raw_stops') }}