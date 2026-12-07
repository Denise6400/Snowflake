# Badge 2 · Collaboration, Marketplace & Cost Estimation Workshop

The workshop covered direct shares, Marketplace data, and warehouse cost controls. This example shows how an analyst can join locally managed event attendance to daily weather reference data. It uses synthetic rows on both sides, so it can run without subscribing to a Marketplace listing.

## Join local and reference data

Run [attendance_and_weather.sql](attendance_and_weather.sql) in Snowsight with an existing warehouse. The join uses location and date, and preserves dates where weather data is missing. Expect three attendance totals and two weather matches. A missing weather row stays labeled `missing`.
![Query results showing a date with missing weather data](missing%20weather.png)

In a project that uses a Marketplace listing, check that its data is unique at the selected location/date grain before joining it to local records. Duplicate weather records at that grain can inflate attendance totals if the data is aggregated after the join.

## Explain cost controls

- Estimate warehouse credits from the warehouse's credit rate and expected running time. Account for the minimum billed time on each start when planning frequent short runs.
- Set auto-suspend to reduce idle runtime. A warehouse resource monitor can notify users or suspend the warehouse at configured thresholds.
- Check recurring serverless costs separately with a budget where supported.

[Snowflake Badge 2 workshop](https://learn.snowflake.com/en/courses/OD-ESS-CMCW/?lang=en) · [Snowflake resource monitors](https://docs.snowflake.com/en/user-guide/resource-monitors)
