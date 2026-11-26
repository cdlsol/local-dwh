{{
config(
    materialized = 'view',
    schema=var('gtfs_silver_schema'),
    tags=['silver', 'gtfs_stop_areas']
    )
}}

SELECT
    AREA_ID,
    STOP_ID,
    LDTS
FROM
    {{ ref('v__raw_stop_areas') }}