-- 04_POST_CLEANING_VALIDATION

-- Checking cleaned table

SELECT *  
FROM `primal-arcadia-515916-h6.cyclistic_analysis.trips_cleaned` 
LIMIT 10;


-- Comparing of raw and cleaned data (number of records)

SELECT
    (SELECT COUNT(*) FROM `primal-arcadia-515916-h6.cyclistic_analysis.trips_raw`) AS raw_rows,
    (SELECT COUNT(*) FROM `primal-arcadia-515916-h6.cyclistic_analysis.trips_cleaned`) AS cleaned_rows;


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
        COUNTIF(member_casual IS NULL) AS member_casual,
        COUNTIF(ride_length IS NULL) AS ride_length,
        COUNTIF(day_of_week IS NULL) AS day_of_week
    FROM `primal-arcadia-515916-h6.cyclistic_analysis.trips_cleaned`
)
UNPIVOT (
    missing_count FOR column_name IN (
        ride_id, rideable_type, started_at, ended_at,
        start_station_name, start_station_id,
        end_station_name, end_station_id,
        start_lat, start_lng, end_lat, end_lng,
        member_casual, ride_length, day_of_week
    )
)
ORDER BY missing_count DESC;


-- Checking duplicate records

SELECT
    COUNT(*) AS total_rows,
    COUNT(DISTINCT ride_id) AS unique_ride_ids
FROM `primal-arcadia-515916-h6.cyclistic_analysis.trips_cleaned`;


--Checking newly created columns

SELECT
    ride_id,
    started_at,
    ended_at,
    ride_length,
    day_of_week
FROM `primal-arcadia-515916-h6.cyclistic_analysis.trips_cleaned`
LIMIT 10;


-- Checking ride_length

SELECT
    MIN(ride_length) AS min_ride_length,
    MAX(ride_length) AS max_ride_length,
    AVG(ride_length) AS avg_ride_length,
    COUNTIF(ride_length <= 0) AS invalid_ride_length
FROM `primal-arcadia-515916-h6.cyclistic_analysis.trips_cleaned`;


-- Detailed checks on ride_length

SELECT
    COUNT(*) AS total_zero_duration,
    COUNTIF(started_at = ended_at) AS exactly_same_timestamp,
    COUNTIF(started_at < ended_at) AS positive_but_less_than_one_second
FROM `primal-arcadia-515916-h6.cyclistic_analysis.trips_cleaned`
WHERE ride_length = 0;


-- Checking day_of_week

SELECT
    day_of_week,
    COUNT(*) AS total_rides
FROM `primal-arcadia-515916-h6.cyclistic_analysis.trips_cleaned`
GROUP BY day_of_week
ORDER BY day_of_week;