CREATE TABLE IF NOT EXISTS user_workout_sessions (
    user_workout_session_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(id) ON DELETE CASCADE,
    workout_session_id BIGINT REFERENCES workout_session(workout_session_id) ON DELETE CASCADE,
    user_workout_plan_id INTEGER REFERENCES user_workout_plans(user_workout_plan_id) ON DELETE CASCADE,
    is_finished BOOLEAN DEFAULT FALSE,
    started_at TIMESTAMP,
    finished_at TIMESTAMP,
    UNIQUE(user_id, workout_session_id, user_workout_plan_id)
); 