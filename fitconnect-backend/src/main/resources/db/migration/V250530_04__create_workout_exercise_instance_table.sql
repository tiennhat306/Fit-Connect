CREATE TABLE IF NOT EXISTS workout_exercise_instance (
    workout_exercise_instance_id SERIAL PRIMARY KEY,
    workout_session_id INTEGER REFERENCES workout_session(workout_session_id) ON DELETE CASCADE,
    exercise_id INTEGER REFERENCES exercise(exercise_id) ON DELETE CASCADE,
    title VARCHAR(255),
    position INTEGER,
    sets_val VARCHAR(50),
    reps_val VARCHAR(50),
    secs_val VARCHAR(50),
    min_val VARCHAR(50),
    breaths_val VARCHAR(50),
    mi_val VARCHAR(50),
    km_val VARCHAR(50),
    lbs_val VARCHAR(50),
    kg_val VARCHAR(50),
    sec_rest VARCHAR(50),
    min_rest VARCHAR(50),
    workout_rest_duration VARCHAR(50)
); 