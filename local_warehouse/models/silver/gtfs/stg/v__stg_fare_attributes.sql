{{
config(
    materialized = 'view',
    schema=var('gtfs_silver_schema'),
    tags=['silver', 'gtfs_fare_attributes']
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
    {{ ref('v__raw_fare_attributes') }}