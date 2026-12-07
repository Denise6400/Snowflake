-- Set the existing warehouse name in both places before running.
USE WAREHOUSE YOUR_WAREHOUSE;

CREATE DATABASE IF NOT EXISTS snowflake_portfolio_demo;
CREATE SCHEMA IF NOT EXISTS snowflake_portfolio_demo.game_events;
USE SCHEMA snowflake_portfolio_demo.game_events;

CREATE TABLE IF NOT EXISTS raw_events (
    payload VARIANT NOT NULL
);

CREATE TABLE IF NOT EXISTS typed_events (
    event_id VARCHAR NOT NULL,
    user_login VARCHAR NOT NULL,
    event_type VARCHAR NOT NULL,
    event_at TIMESTAMP_NTZ NOT NULL
);

-- This stream tracks inserts to the raw table after creation.
CREATE STREAM IF NOT EXISTS raw_event_stream
    ON TABLE raw_events
    APPEND_ONLY = TRUE;

CREATE TASK IF NOT EXISTS load_events
    WAREHOUSE = YOUR_WAREHOUSE
    SCHEDULE = '5 MINUTES'
    WHEN SYSTEM$STREAM_HAS_DATA('SNOWFLAKE_PORTFOLIO_DEMO.GAME_EVENTS.RAW_EVENT_STREAM')
AS
MERGE INTO typed_events AS target
USING (
    SELECT
        payload:event_id::VARCHAR AS event_id,
        payload:user_login::VARCHAR AS user_login,
        payload:event_type::VARCHAR AS event_type,
        TRY_TO_TIMESTAMP_NTZ(
            payload:event_at::VARCHAR, 'YYYY-MM-DD"T"HH24:MI:SS'
        ) AS event_at
    FROM raw_event_stream
    WHERE payload:event_id::VARCHAR IS NOT NULL
      AND payload:user_login::VARCHAR IS NOT NULL
      AND payload:event_type::VARCHAR IN ('login', 'logout')
      AND TRY_TO_TIMESTAMP_NTZ(
          payload:event_at::VARCHAR, 'YYYY-MM-DD"T"HH24:MI:SS'
      ) IS NOT NULL
    QUALIFY ROW_NUMBER() OVER (
        PARTITION BY event_id
        ORDER BY event_at DESC, user_login, event_type
    ) = 1
) AS source
ON target.event_id = source.event_id
WHEN NOT MATCHED THEN INSERT (event_id, user_login, event_type, event_at)
VALUES (source.event_id, source.user_login, source.event_type, source.event_at);
