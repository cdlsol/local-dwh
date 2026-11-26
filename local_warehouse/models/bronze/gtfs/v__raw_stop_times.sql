{{
config(
    materialized = 'view',
    schema=var('gtfs_bronze_schema'),
    tags=['bronze', 'gtfs_stop_times']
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
    CURRENT_TIMESTAMP AS LDTS
FROM
    {{ source('gtfs', 'stop_times') }}
