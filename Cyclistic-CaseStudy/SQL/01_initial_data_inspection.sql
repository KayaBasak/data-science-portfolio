-- 01_INITIAL_DATA_INSPECTION

-- Checking first 10 records

SELECT  *
FROM `primal-arcadia-515916-h6.cyclistic_analysis.trips_raw` 
LIMIT 10;


-- Checking total number of records

SELECT  
  COUNT(*) AS total_rows
FROM `primal-arcadia-515916-h6.cyclistic_analysis.trips_raw`;