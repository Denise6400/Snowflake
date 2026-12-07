USE SCHEMA snowflake_portfolio_demo.game_events;

EXECUTE TASK snowflake_portfolio_demo.game_events.load_events;

-- Repeat this query until the latest execution succeeds or shows an error.
SELECT scheduled_time, state, error_message
FROM TABLE(snowflake_portfolio_demo.information_schema.task_history(
    TASK_NAME => 'LOAD_EVENTS',
    RESULT_LIMIT => 10
))
WHERE database_name = 'SNOWFLAKE_PORTFOLIO_DEMO'
  AND schema_name = 'GAME_EVENTS'
ORDER BY scheduled_time DESC;

-- Expected: three rows with event IDs evt-001, evt-002, and evt-003.
SELECT event_id, user_login, event_type, event_at
FROM typed_events
ORDER BY event_at, event_id;

-- Expected: login = 2, logout = 1.
SELECT event_type, COUNT(*) AS event_count
FROM typed_events
GROUP BY event_type
ORDER BY event_type;

-- Expected: zero rows.
SELECT event_id, COUNT(*) AS event_count
FROM typed_events
GROUP BY event_id
HAVING COUNT(*) > 1;
