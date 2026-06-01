WITH months AS (
    SELECT DISTINCT EXTRACT(MONTH FROM tpep_dropoff_datetime) AS month
    FROM {{ ref('transform') }}
)

SELECT COUNT(*) 
FROM months
HAVING COUNT(*) <> 12 

--SELECT *
--FROM {{ ref('transform') }}
--WHERE 
    --passenger_count <= 0
    --AND passenger_count != CAST(passenger_count AS BIGINT)

--SELECT *
--FROM {{ ref('transform') }}
--WHERE trip_distance <= 0

--SELECT * 
--FROM {{ ref('transform') }}
--WHERE trip_duration_minutes <= 0
