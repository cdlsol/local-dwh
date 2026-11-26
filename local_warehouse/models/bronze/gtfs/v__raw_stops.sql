{{
config(
    materialized = 'view',
    schema=var('gtfs_bronze_schema'),
    tags=['bronze', 'gtfs_stops']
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
    CURRENT_TIMESTAMP AS LDTS
FROM
    {{ source('gtfs', 'stops') }}
