{{
  config(
    materialized = 'incremental',
    incremental_strategy='merge',
    unique_key='AREA_ID',
    schema=var('gtfs_silver_schema'),
    tags=['silver', 'gtfs_areas']    
    )
}}


SELECT
    AREA_ID,
    AREA_NAME,
    LDTS
FROM
    {{ ref('v__stg_areas') }}
