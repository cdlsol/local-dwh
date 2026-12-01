{{
  config(
    materialized = 'incremental',
    incremental_strategy='merge',
    unique_key=['STOP_ID'],
    schema=var('gtfs_silver_schema'),
    tags=['silver', 'gtfs_areas']    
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
    {{ ref('v__stg_stops') }}
