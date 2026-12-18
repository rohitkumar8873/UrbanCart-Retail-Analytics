-- Dashboard: daily_sales_live
-- Made in DataFlow's Dashboard Builder. NOT part of the pipeline: these are the queries behind
-- each chart. Open this file in the SQL editor to see or rerun them. Charts read Gold tables only.

-- Chart 1: Net sales by day: (line)
SELECT `order_date` AS label, sum(`net_sales`) AS value FROM `urbancart`.`gold`.`sales_daily` GROUP BY `order_date` ORDER BY label LIMIT 20;

-- Chart 2: Net sales by channel: (bar)
SELECT `channel` AS label, sum(`net_sales`) AS value FROM `urbancart`.`gold`.`sales_daily` GROUP BY `channel` ORDER BY label LIMIT 20;

-- Chart 3: Total units sold: (kpi)
SELECT sum(`units`) AS value FROM `urbancart`.`gold`.`sales_daily`;
