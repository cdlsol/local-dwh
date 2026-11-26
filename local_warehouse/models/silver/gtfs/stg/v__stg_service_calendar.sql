{{
config(
    materialized = 'view',
    schema=var('gtfs_silver_schema'),
    tags=['silver', 'gtfs_service_calendar']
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
    LDTS
FROM
    {{ ref('v__raw_service_calendar') }}