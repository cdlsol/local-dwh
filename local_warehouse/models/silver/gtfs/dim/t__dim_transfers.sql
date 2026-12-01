{{
  config(
    materialized = 'incremental',
    incremental_strategy='merge',
    unique_key=['FROM_STOP_ID', 'TO_STOP_ID'],
    schema=var('gtfs_silver_schema'),
    tags=['silver', 'gtfs_areas']    
    )
}}


SELECT
    FROM_STOP_ID,
    TO_STOP_ID,
    TRANSFER_TYPE,
    MIN_TRANSFER_TIME,
    LDTS
FROM
    {{ ref('v__stg_transfers') }}
