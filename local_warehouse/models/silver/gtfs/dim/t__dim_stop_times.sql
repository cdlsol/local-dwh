{{
  config(
    materialized = 'incremental',
    incremental_strategy='merge',
    unique_key=['TRIP_ID', 'STOP_ID'],
    schema=var('gtfs_silver_schema'),
    tags=['silver', 'gtfs_areas']    
    )
}}


SELECT
    TRIP_ID,
    ARRIVAL_TIME,
    DEPARTURE_TIME,
    STOP_ID,
    STOP_SEQUENCE,
    STOP_HEADSIGN,
    PICKUP_TYPE,
    DROP_OFF_TYPE,
    SHAPE_DIST_TRAVELED,
    TIMEPOINT,
    LDTS
FROM
    {{ ref('v__stg_stop_times') }}
