{{
config(
    materialized = 'view',
    schema=var('gtfs_bronze_schema'),
    tags=['bronze', 'gtfs_service_calendar']
    )
}}

SELECT
    SERVICE_ID,
    MONDAY,
    TUESDAY,
    WEDNESDAY,
    THURSDAY,
    FRIDAY,
    SATURDAY,
    SUNDAY,
    START_DATE,
    END_DATE,
    CURRENT_TIMESTAMP AS LDTS
FROM
    {{ source('gtfs', 'calendar') }}
