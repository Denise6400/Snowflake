# Badge 3 · Data Application Builders Workshop

**Workshop status: In progress**

## Streamlit form validated against a Snowflake table

In the Uncle Yer's Root Depth Entry Form exercise, I used a Streamlit form to submit a record to a Snowflake table. The first submission failed with an invalid identifier error. I checked the table's column names, corrected the form's SQL reference to `FRUIT_NAME`, and submitted a test record. The workshop grader passed after the fix.
![Root Depth Entry Form in Streamlit](RootDepthEntryForm.png)
## Smoothies order app

I worked with Streamlit's multiselect widget to capture smoothie ingredients and an order insert into `SMOOTHIES.PUBLIC.ORDERS`. Validation of the Boolean order-status field is still in progress.
![SmoothieOrder app in Streamlit](smoothieOrder.png)
