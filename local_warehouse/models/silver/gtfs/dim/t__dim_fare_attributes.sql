{{
  config(
    materialized = 'incremental',
    incremental_strategy='merge',
    unique_key='FARE_ID',
    schema=var('gtfs_silver_schema'),
    tags=['silver', 'gtfs_areas']    
    )
}}


SELECT
    FARE_ID,
    PRICE,
    CURRENCY_TYPE,
    PAYMENT_METHOD,
    TRANSFERS,
    TRANSFER_DURATION,
    LDTS
FROM
    {{ ref('v__stg_fare_attributes') }}
