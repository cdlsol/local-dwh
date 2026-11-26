{{
config(
    materialized = 'view',
    schema=var('gtfs_silver_schema'),
    tags=['silver', 'gtfs_stop_times']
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
    {{ ref('v__raw_stop_times') }}