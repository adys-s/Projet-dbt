--{{ config(
    materialized = 'external',
    location = 'output/taxi_trips.parquet',
    format = 'parquet',
--) }}

WITH source_data AS (
    SELECT * EXCLUDE (VendorID, RatecodeID)
    FROM {{ source('tlc_taxi_trips', 'yellow_tripdata_2025_01') }}
),

filtered_data AS (
    SELECT *
    FROM source_data
    WHERE 
        passenger_count > 0
        AND trip_distance > 0
        AND total_amount > 0
        AND tpep_pickup_datetime < tpep_dropoff_datetime
        AND store_and_fwd_flag = 'N'
        AND tip_amount >= 0
        AND payment_type IN (1, 2)
        
),

transformed_data AS (
    SELECT 
        CAST(passenger_count AS BIGINT) AS passenger_count,

        CASE 
            WHEN payment_type = 1 THEN 'Credit Card'
            WHEN payment_type = 2 THEN 'Cash'
        END AS payment_method,

        DATE_DIFF('minute', tpep_pickup_datetime, tpep_dropoff_datetime) AS trip_duration_minutes,
        * Exclude (passenger_count, payment_type)
    FROM filtered_data

),

final_data AS (
    SELECT *,
        CAST(tpep_pickup_datetime AS DATE) AS pickup_date,
        CAST(tpep_dropoff_datetime AS DATE) AS dropoff_date 
    FROM transformed_data
    WHERE 
        pickup_date >= '2025-01-01' AND pickup_date < '2026-01-01'
        AND dropoff_date >= '2025-01-01' AND dropoff_date < '2026-01-01'
)

SELECT *  EXCLUDE (pickup_date, dropoff_date)
FROM final_data
WHERE trip_duration_minutes > 0