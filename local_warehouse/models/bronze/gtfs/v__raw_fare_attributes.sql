{{
config(
    materialized = 'view',
    schema=var('gtfs_bronze_schema'),
    tags=['bronze', 'gtfs_fare_attributes']
    )
}}

SELECT
    FARE_ID,
    PRICE,
    CURRENCY_TYPE,
    PAYMENT_METHOD,
    TRANSFERS,
    TRANSFER_DURATION,
    CURRENT_TIMESTAMP AS LDTS
FROM
    {{ source('gtfs', 'fare_attributes') }}
