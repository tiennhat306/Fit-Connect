CREATE TABLE IF NOT EXISTS user_workout_history (
    history_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(id) ON DELETE CASCADE,
    workout_exercise_instance_id INTEGER REFERENCES workout_exercise_instance(workout_exercise_instance_id) ON DELETE CASCADE,
    completed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    duration_completed_seconds INTEGER,
    notes TEXT
); 