CREATE TABLE IF NOT EXISTS workout_plan (
    plan_id SERIAL PRIMARY KEY,
    cover_img_url TEXT,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    goal_list INTEGER[],
    equip_list INTEGER[],
    difficulty INTEGER,
    duration INTEGER,
    duration_unit VARCHAR(50),
    type VARCHAR(50),
    age_group_list VARCHAR(50)[],
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
); 