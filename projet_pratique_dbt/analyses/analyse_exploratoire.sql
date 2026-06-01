--SELECT * FROM 'https://d37ci6vzurychx.cloudfront.net/trip-data/yellow_tripdata_2025-01.parquet' LIMIT 10;

--SELECT COUNT(*) FROM 'https://d37ci6vzurychx.cloudfront.net/trip-data/yellow_tripdata_2025-01.parquet';

--SELECT VendorID, COUNT(*) AS trip_count
--FROM 'https://d37ci6vzurychx.cloudfront.net/trip-data/yellow_tripdata_2025-01.parquet' Group BY VendorID;

--SELECT RateCodeID, COUNT(*) AS trip_count
--FROM 'https://d37ci6vzurychx.cloudfront.net/trip-data/yellow_tripdata_2025-01.parquet' Group BY RateCodeID;

--SELECT store_and_fwd_flag, COUNT(*) AS trip_count
--FROM 'https://d37ci6vzurychx.cloudfront.net/trip-data/yellow_tripdata_2025-01.parquet' Group BY store_and_fwd_flag;

--SELECT payment_type, COUNT(*) AS trip_count
--FROM 'https://d37ci6vzurychx.cloudfront.net/trip-data/yellow_tripdata_2025-01.parquet' Group BY payment_type;

--SELECT PULocationID, COUNT(*) AS trip_count
--FROM 'https://d37ci6vzurychx.cloudfront.net/trip-data/yellow_tripdata_2025-01.parquet' Group BY PULocationID;

--SELECT DOLocationID, COUNT(*) AS trip_count
--FROM 'https://d37ci6vzurychx.cloudfront.net/trip-data/yellow_tripdata_2025-01.parquet' Group BY DOLocationID;

--SELECT count(*) AS trip_count
--FROM 'https://d37ci6vzurychx.cloudfront.net/trip-data/yellow_tripdata_2025-01.parquet' 
--WHERE tpep_pickup_datetime > tpep_dropoff_datetime;

--SELECT *
--FROM 'https://d37ci6vzurychx.cloudfront.net/trip-data/yellow_tripdata_2025-01.parquet' 
--WHERE tpep_pickup_datetime > tpep_dropoff_datetime LIMIT 10;

--SELECT count(*) AS trip_count
--FROM 'https://d37ci6vzurychx.cloudfront.net/trip-data/yellow_tripdata_2025-01.parquet' 
--WHERE trip_distance <= 0;

--SELECT *
--FROM 'https://d37ci6vzurychx.cloudfront.net/trip-data/yellow_tripdata_2025-01.parquet' 
--WHERE trip_distance < 0 LIMIT 10;

--SELECT *
--FROM 'https://d37ci6vzurychx.cloudfront.net/trip-data/yellow_tripdata_2025-01.parquet' 
--WHERE trip_distance = 0 LIMIT 10;

--SELECT count(*) AS trip_count
--FROM 'https://d37ci6vzurychx.cloudfront.net/trip-data/yellow_tripdata_2025-01.parquet' 
--WHERE total_amount <= 0;

SELECT *
FROM 'https://d37ci6vzurychx.cloudfront.net/trip-data/yellow_tripdata_2025-01.parquet' 
WHERE total_amount < 0 LIMIT 10;

 