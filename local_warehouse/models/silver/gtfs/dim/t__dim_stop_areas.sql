{{
  config(
    materialized = 'incremental',
    incremental_strategy='merge',
    unique_key=['AREA_ID', 'STOP_ID'],
    schema=var('gtfs_silver_schema'),
    tags=['silver', 'gtfs_areas']    
    )
}}


SELECT
    AREA_ID,
    STOP_ID,
    LDTS
FROM
    {{ ref('v__stg_stop_areas') }}
