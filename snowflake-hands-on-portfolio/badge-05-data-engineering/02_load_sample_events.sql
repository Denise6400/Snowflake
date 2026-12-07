USE SCHEMA snowflake_portfolio_demo.game_events;

-- The fourth row replays the second event. Timestamps represent UTC.
INSERT INTO raw_events (payload)
SELECT PARSE_JSON(column1)
FROM VALUES
    ('{"event_id":"evt-001","user_login":"demo_ada","event_type":"login","event_at":"2026-01-01T09:00:00"}'),
    ('{"event_id":"evt-002","user_login":"demo_ada","event_type":"logout","event_at":"2026-01-01T09:20:00"}'),
    ('{"event_id":"evt-003","user_login":"demo_grace","event_type":"login","event_at":"2026-01-01T10:00:00"}'),
    ('{"event_id":"evt-002","user_login":"demo_ada","event_type":"logout","event_at":"2026-01-01T09:20:00"}');
