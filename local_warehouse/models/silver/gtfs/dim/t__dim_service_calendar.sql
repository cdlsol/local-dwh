{{
  config(
    materialized = 'incremental',
    incremental_strategy='merge',
    unique_key='SERVICE_ID',
    schema=var('gtfs_silver_schema'),
    tags=['silver', 'gtfs_areas']    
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
    {{ ref('v__stg_service_calendar') }}
