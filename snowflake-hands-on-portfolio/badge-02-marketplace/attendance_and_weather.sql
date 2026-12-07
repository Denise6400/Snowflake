WITH local_attendance AS (
    SELECT column1 AS location_id, column2::DATE AS event_date, column3 AS attendees
    FROM VALUES
        ('demo-location', '2026-01-01', 12),
        ('demo-location', '2026-01-01', 8),
        ('demo-location', '2026-01-02', 15),
        ('demo-location', '2026-01-03', 18)
),
daily_attendance AS (
    SELECT location_id, event_date, SUM(attendees) AS total_attendees
    FROM local_attendance
    GROUP BY location_id, event_date
),
reference_weather AS (
    SELECT column1 AS location_id, column2::DATE AS weather_date, column3 AS precipitation_mm
    FROM VALUES
        ('demo-location', '2026-01-01', 0),
        ('demo-location', '2026-01-02', 6)
)
SELECT
    attendance.location_id,
    attendance.event_date,
    attendance.total_attendees,
    weather.precipitation_mm,
    CASE WHEN weather.weather_date IS NULL THEN 'missing' ELSE 'matched' END AS weather_status
FROM daily_attendance AS attendance
LEFT JOIN reference_weather AS weather
    ON attendance.location_id = weather.location_id
   AND attendance.event_date = weather.weather_date
ORDER BY attendance.location_id, attendance.event_date;
