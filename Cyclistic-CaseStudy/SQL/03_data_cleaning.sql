-- 03_DATA_CLEANING

-- Creating new table for cleaned data

CREATE OR REPLACE TABLE
    `primal-arcadia-515916-h6.cyclistic_analysis.trips_cleaned` AS

SELECT DISTINCT
    *,
    TIMESTAMP_DIFF(ended_at, started_at, SECOND) AS ride_length,
    EXTRACT(DAYOFWEEK FROM started_at) AS day_of_week

FROM `primal-arcadia-515916-h6.cyclistic_analysis.trips_raw`

WHERE
    started_at IS NOT NULL
    AND ended_at IS NOT NULL
    AND ended_at > started_at;