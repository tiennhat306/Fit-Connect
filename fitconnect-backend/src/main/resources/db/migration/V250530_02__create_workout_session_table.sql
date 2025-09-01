CREATE TABLE IF NOT EXISTS workout_session (
    workout_session_id SERIAL PRIMARY KEY,
    plan_id INTEGER REFERENCES workout_plan(plan_id) ON DELETE CASCADE,
    workout_name VARCHAR(255),
    goals TEXT,
    week_number INTEGER,
    day_of_week INTEGER,
    is_rest_day BOOLEAN DEFAULT FALSE,
    total_time_minutes INTEGER,
    total_time_unit VARCHAR(50),
    workout_tags TEXT,
    total_exercise_count INTEGER
); 