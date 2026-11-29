-- 02_DATA_QUALITY_CHECKS

-- Checking missing values

SELECT
    column_name,
    missing_count,
    ROUND(missing_count * 100.0 / total_rows, 2) AS missing_percentage
FROM (
    SELECT
        COUNT(*) AS total_rows,
        COUNTIF(ride_id IS NULL) AS ride_id,
        COUNTIF(rideable_type IS NULL) AS rideable_type,
        COUNTIF(started_at IS NULL) AS started_at,
        COUNTIF(ended_at IS NULL) AS ended_at,
        COUNTIF(start_station_name IS NULL) AS start_station_name,
        COUNTIF(start_station_id IS NULL) AS start_station_id,
        COUNTIF(end_station_name IS NULL) AS end_station_name,
        COUNTIF(end_station_id IS NULL) AS end_station_id,
        COUNTIF(start_lat IS NULL) AS start_lat,
        COUNTIF(start_lng IS NULL) AS start_lng,
        COUNTIF(end_lat IS NULL) AS end_lat,
        COUNTIF(end_lng IS NULL) AS end_lng,
        COUNTIF(member_casual IS NULL) AS member_casual
    FROM `primal-arcadia-515916-h6.cyclistic_analysis.trips_raw`
)
UNPIVOT (
    missing_count FOR column_name IN (
        ride_id, rideable_type, started_at, ended_at,
        start_station_name, start_station_id,
        end_station_name, end_station_id,
        start_lat, start_lng, end_lat, end_lng,
        member_casual
    )
)
ORDER BY missing_count DESC;


-- Checking duplicate records

SELECT  
  COUNT(ride_id) AS num_of_rides,
  COUNT(DISTINCT ride_id) AS num_of_unique_rides,
  COUNT(ride_id) - COUNT(DISTINCT ride_id) AS num_of_duplicates
FROM `primal-arcadia-515916-h6.cyclistic_analysis.trips_raw`;


-- Detailed checks on duplicate records

SELECT  
  ride_id,
  COUNT(*) AS occurance_count
FROM `primal-arcadia-515916-h6.cyclistic_analysis.trips_raw`
GROUP BY ride_id
HAVING COUNT(*) > 1
ORDER BY occurance_count DESC;


-- Detailed checks on duplicate records 

SELECT *
FROM `primal-arcadia-515916-h6.cyclistic_analysis.trips_raw`
WHERE ride_id IN (
  SELECT ride_id
  FROM `primal-arcadia-515916-h6.cyclistic_analysis.trips_raw`
  GROUP BY ride_id
  HAVING COUNT(*) > 1
)
ORDER BY ride_id;


-- Checking invalid timestamps

SELECT 
  COUNTIF(ended_at < started_at) AS invalid_timestamp
FROM `primal-arcadia-515916-h6.cyclistic_analysis.trips_raw`;


-- Checking invalid ride durations

SELECT 
  COUNTIF(ended_at = started_at) AS zero_duration,
  COUNTIF(ended_at < started_at) AS negative_duration,
  COUNTIF(TIMESTAMP_DIFF(ended_at, started_at, SECOND) > 86400) AS over_24_hours
FROM `primal-arcadia-515916-h6.cyclistic_analysis.trips_raw`;