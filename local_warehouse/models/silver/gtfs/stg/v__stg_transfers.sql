{{
config(
    materialized = 'view',
    schema=var('gtfs_silver_schema'),
    tags=['silver', 'gtfs_transfers']
    )
}}

SELECT
    FROM_STOP_ID,
    TO_STOP_ID,
    TRANSFER_TYPE,
    MIN_TRANSFER_TIME,
    LDTS
FROM
    {{ ref('v__raw_transfers') }}