DO
$$
    BEGIN
        IF NOT EXISTS (SELECT 1 FROM users) THEN
            INSERT INTO users (id, nickname, email, password, enabled, full_name, created_at, updated_at)
            VALUES  (1, 'user', 'user@localhost', '$2a$12$TjXthC5BYhGKIr3BpT42eeK7OWCpfiPhZ9bkO/PFGsvfAp.u9/Ol6', TRUE, 'Huu Thanh', NOW(), NOW()),
                    (2, 'user2', 'user2', '$2a$12$TjXthC5BYhGKIr3BpT42eeK7OWCpfiPhZ9bkO/PFGsvfAp.u9/Ol6', TRUE, 'Tien Nhat', NOW(), NOW()),
                    (3, 'user3', 'user3', '$2a$12$TjXthC5BYhGKIr3BpT42eeK7OWCpfiPhZ9bkO/PFGsvfAp.u9/Ol6', TRUE, 'Thanh Tung', NOW(), NOW());
        END IF;
    END;
$$;

-- Reset sequence
SELECT setval('users_id_seq', (SELECT MAX(id) FROM users));
