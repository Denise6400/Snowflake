# Badge 5 · Data Engineering Workshop

The workshop game-log project used JSON event ingestion, IP geolocation enrichment, and incremental processing with streams and tasks. This independent demo isolates the incremental processing step and gives reviewers a small, repeatable example with synthetic login and logout events. IP geolocation and Snowpipe are described as workshop context. The demo loads inline JSON and requires no Marketplace listing or cloud storage.

## Run the demo in Snowsight

1. Open a SQL worksheet and select a role that can create a sandbox database and schema, create tables, streams, and tasks, and run tasks. The task owner needs the account-level `EXECUTE TASK` privilege and access to an existing warehouse. Use a warehouse you have permission to run.
2. In [01_setup.sql](01_setup.sql), replace `YOUR_WAREHOUSE` with that warehouse's name, then run the file. The task starts suspended. The setup uses the dedicated `SNOWFLAKE_PORTFOLIO_DEMO` database.
3. Run [02_load_sample_events.sql](02_load_sample_events.sql) to insert four rows, including one duplicate.
4. Run [03_validate.sql](03_validate.sql) one statement at a time. Wait for the task's latest run to succeed before checking results. The target should contain three unique events, with two logins and one logout, and the duplicate check should return zero rows.
5. Run the sample load and validation again to simulate a replay. The target should still contain three unique events.

The task can be run manually while suspended. To try the five-minute schedule, run `ALTER TASK SNOWFLAKE_PORTFOLIO_DEMO.GAME_EVENTS.LOAD_EVENTS RESUME;`. Suspend the task again after the demo. Queries and task runs can use warehouse credits.
![Snowflake task history showing successful runs](load-logs-enhanced-task-history.png)
## Troubleshooting

- **Empty stream** · Check whether the raw sample was inserted after stream creation and whether a successful MERGE already consumed the changes. Inspect the raw table and task history first.
- **Warehouse fails to start** · Check the task owner's warehouse privileges and whether a resource monitor suspended the warehouse after it reached its credit threshold.
- **Marketplace object unavailable in the workshop** · Verify the active role, imported-database access, and the fully qualified table or view name before rerunning the enrichment query.

[Snowflake streams](https://docs.snowflake.com/en/user-guide/streams-intro) · [Task execution](https://docs.snowflake.com/en/sql-reference/sql/execute-task) · [MERGE](https://docs.snowflake.com/en/sql-reference/sql/merge)
