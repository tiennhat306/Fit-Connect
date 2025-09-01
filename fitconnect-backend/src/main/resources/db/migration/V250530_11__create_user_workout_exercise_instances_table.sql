CREATE TABLE IF NOT EXISTS user_workout_exercise_instances (
    user_workout_exercise_instance_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(id) ON DELETE CASCADE,
    workout_exercise_instance_id BIGINT REFERENCES workout_exercise_instance(workout_exercise_instance_id) ON DELETE CASCADE,
    user_workout_session_id INTEGER REFERENCES user_workout_sessions(user_workout_session_id) ON DELETE CASCADE,
    is_finished BOOLEAN DEFAULT FALSE,
    completed_at TIMESTAMP,
    actual_sets INTEGER,
    actual_reps INTEGER,
    actual_duration_seconds INTEGER,
    notes TEXT,
    UNIQUE(user_id, workout_exercise_instance_id, user_workout_session_id)
); 