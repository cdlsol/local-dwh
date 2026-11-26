{{
config(
    materialized = 'view',
    schema=var('gtfs_bronze_schema'),
    tags=['bronze', 'gtfs_stop_areas']
    )
}}

SELECT
    AREA_ID,
    STOP_ID,
    CURRENT_TIMESTAMP AS LDTS
FROM
    {{ source('gtfs', 'stop_areas') }}
