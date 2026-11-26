{{
config(
    materialized = 'view',
    schema=var('gtfs_silver_schema'),
    tags=['silver', 'gtfs_areas']
    )
}}

SELECT
    AREA_ID,
    AREA_NAME,
    LDTS
FROM
    {{ ref('v__raw_areas') }}