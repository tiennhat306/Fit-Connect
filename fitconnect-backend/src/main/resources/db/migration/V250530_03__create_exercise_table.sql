CREATE TABLE IF NOT EXISTS exercise (
    exercise_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    instruction TEXT,
    img_male TEXT,
    img_female TEXT
); 