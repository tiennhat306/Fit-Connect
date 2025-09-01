CREATE TABLE IF NOT EXISTS user_workout_plans (
    user_workout_plan_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(id) ON DELETE CASCADE,
    plan_id BIGINT REFERENCES workout_plan(plan_id) ON DELETE CASCADE,
    added_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    UNIQUE(user_id, plan_id)
); 