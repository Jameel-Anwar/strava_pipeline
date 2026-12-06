-- SELECT column_name, data_type
-- FROM information_schema.columns
-- WHERE table_name = 'activities'
-- ORDER BY ordinal_position;

-- SELECT COUNT(*) FROM activities;

-- SELECT activity_date, activity_name, distance, running_time, average_heart_rate
-- FROM activities
-- ORDER BY activity_date DESC
-- LIMIT 16;

SELECT COUNT(*) FILTER (WHERE distance IS NULL) AS no_distance,
       COUNT(*) FILTER (WHERE average_heart_rate IS NULL) AS no_hr
FROM activities;

-- Looking for empty values. Distance NULL is fine as it was swimming and HR is fine because I didn't use Garmin Watch

SELECT activity_id, COUNT(*)
FROM activities
GROUP BY activity_id
HAVING COUNT(*) > 1;

SELECT MAX(activity_date) FROM activities;

SELECT activity_date, day_of_week, activity_name, running_time, distance, average_speed 
FROM activities
WHERE day_of_week IN ('Saturday') AND activity_date::time BETWEEN TIME '08:00:00' AND TIME '08:20:00'
ORDER BY running_time ASC;