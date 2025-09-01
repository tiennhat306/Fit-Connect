CREATE TABLE IF NOT EXISTS activity_feed_likes (
    like_id SERIAL PRIMARY KEY,
    activity_id INTEGER REFERENCES activity_feed(activity_id) ON DELETE CASCADE,
    user_id INTEGER REFERENCES users(id) ON DELETE CASCADE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UNIQUE(activity_id, user_id)
); 