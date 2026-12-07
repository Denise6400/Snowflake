# Snowflake Hands-On Portfolio

This portfolio documents my Snowflake Hands-On Essentials training with independent SQL examples using synthetic data and notes from my Streamlit workshop projects. The featured project is a game-event pipeline that moves semi-structured JSON into a reporting table and handles replayed events.

| Project | What it demonstrates |
| --- | --- |
| [Badge 5 · Data Engineering](badge-05-data-engineering/README.md) | JSON in a VARIANT column, typed extraction, change data capture, a task-driven MERGE, and validation |
| [Badge 2 · Collaboration, Marketplace & Cost Estimation](badge-02-marketplace/README.md) | Joining local data to reference data, reasoning about join coverage, and controlling warehouse credit usage |
| [Badge 3 · Data Application Builders workshop (in progress)](badge-03-data-applications/README.md) | Streamlit form inputs, writes to Snowflake, and troubleshooting a column mismatch |

## Verify the badges

Add the public credential URLs from your earned badge pages before publishing.

- Badge 5 · Data Engineering Workshop — add public credential URL
- Badge 2 · Collaboration, Marketplace & Cost Estimation Workshop — add public credential URL

[Snowflake Hands-On Essentials track](https://learn.snowflake.com/en/pages/hands-on-essentials-track/)

## Featured project

**Flow** · Synthetic JSON → raw event table → append-only stream → task and MERGE → typed event table → validation queries

The walkthrough includes a replay check to show how the target stays at three distinct events when the same delivery is submitted again. See the project README for expected results, execution steps, and troubleshooting.
