INSERT INTO activities (
    activity_id, activity_date, day_of_week, activity_name, running_time_s, running_time, activity_type, activity_description,
	elapsed_time, distance, max_heart_rate, average_heart_rate, relative_effort, max_speed, average_speed, elevation_gain,
	elevation_loss, elevation_low, elevation_high, max_grade, average_grade, average_positive_grade, average_negative_grade,
	max_cadence, average_cadence, calories, total_work, activity_private_note
)
SELECT
    activity_id, activity_date, day_of_week, activity_name, running_time_s, running_time, activity_type, activity_description,
	elapsed_time, distance, max_heart_rate, average_heart_rate, relative_effort, max_speed, average_speed, elevation_gain,
	elevation_loss, elevation_low, elevation_high, max_grade, average_grade, average_positive_grade, average_negative_grade,
	max_cadence, average_cadence, calories, total_work, activity_private_note
FROM activities_staging
ON CONFLICT (activity_id) DO UPDATE SET
    activity_date = EXCLUDED.activity_date,
	    day_of_week            = EXCLUDED.day_of_week,
    activity_name          = EXCLUDED.activity_name,
    running_time_s         = EXCLUDED.running_time_s,
    running_time           = EXCLUDED.running_time,
    activity_type          = EXCLUDED.activity_type,
    activity_description   = EXCLUDED.activity_description,
    elapsed_time           = EXCLUDED.elapsed_time,
    distance               = EXCLUDED.distance,
    max_heart_rate         = EXCLUDED.max_heart_rate,
    average_heart_rate     = EXCLUDED.average_heart_rate,
    relative_effort        = EXCLUDED.relative_effort,
    max_speed              = EXCLUDED.max_speed,
    average_speed          = EXCLUDED.average_speed,
    elevation_gain         = EXCLUDED.elevation_gain,
    elevation_loss         = EXCLUDED.elevation_loss,
    elevation_low          = EXCLUDED.elevation_low,
    elevation_high         = EXCLUDED.elevation_high,
    max_grade              = EXCLUDED.max_grade,
    average_grade          = EXCLUDED.average_grade,
    average_positive_grade = EXCLUDED.average_positive_grade,
    average_negative_grade = EXCLUDED.average_negative_grade,
    max_cadence            = EXCLUDED.max_cadence,
    average_cadence        = EXCLUDED.average_cadence,
    calories               = EXCLUDED.calories,
    total_work             = EXCLUDED.total_work,
    activity_private_note  = EXCLUDED.activity_private_note;


SELECT column_name, data_type
FROM information_schema.columns
WHERE table_name = 'activities_staging'
  AND column_name IN ('activity_date', 'running_time_s', 'distance');

SELECT COUNT(*) FROM activities;

UPDATE activities SET activity_name = 'TEST CHANGE' WHERE activity_id = 21085808316;

SELECT activity_id, activity_name FROM activities WHERE activity_id = 21085808316;