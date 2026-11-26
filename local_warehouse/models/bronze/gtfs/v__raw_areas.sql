{{
config(
    materialized = 'view',
    schema=var('gtfs_bronze_schema'),
    tags=['bronze', 'gtfs_areas']
    )
}}

SELECT
    AREA_ID,
    AREA_NAME,
    CURRENT_TIMESTAMP AS LDTS
FROM
    {{ source('gtfs', 'areas') }}