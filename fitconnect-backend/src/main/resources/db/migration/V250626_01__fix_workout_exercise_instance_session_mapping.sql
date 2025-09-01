-- Fix workout_exercise_instance workout_session_id mapping
-- This script corrects the workout_session_id in workout_exercise_instance table
-- by matching title with workout_name from workout_session table

-- Use a loop to process each workout_session record
DO $$
DECLARE
    session_record RECORD;
BEGIN
    -- Loop through each workout_session (excluding rest days)
    FOR session_record IN 
        SELECT workout_session_id, workout_name 
        FROM workout_session 
        WHERE is_rest_day = false 
          AND workout_name IS NOT NULL
        ORDER BY workout_session_id
    LOOP
        -- Update workout_exercise_instance records that match this session's workout_name
        UPDATE workout_exercise_instance 
        SET workout_session_id = session_record.workout_session_id
        WHERE title = session_record.workout_name
          AND workout_session_id != session_record.workout_session_id;
        
        -- Optional: Log the update (uncomment if needed)
        -- RAISE NOTICE 'Updated session % with workout_name: %', session_record.workout_session_id, session_record.workout_name;
    END LOOP;
END $$;