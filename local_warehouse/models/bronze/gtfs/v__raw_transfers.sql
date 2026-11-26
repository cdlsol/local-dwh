{{
config(
    materialized = 'view',
    schema=var('gtfs_bronze_schema'),
    tags=['bronze', 'gtfs_transfers']
    )
}}

SELECT
    FROM_STOP_ID,
    TO_STOP_ID,
    TRANSFER_TYPE,
    MIN_TRANSFER_TIME,
    CURRENT_TIMESTAMP AS LDTS
FROM
    {{ source('gtfs', 'transfers') }}
