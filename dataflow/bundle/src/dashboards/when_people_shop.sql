-- Dashboard: when_people_shop
-- Made in DataFlow's Dashboard Builder. NOT part of the pipeline: these are the queries behind
-- each chart. Open this file in the SQL editor to see or rerun them. Charts read Gold tables only.

-- Chart 1: Orders by hour of day: (bar)
SELECT `order_hour` AS label, sum(`orders`) AS value FROM `urbancart`.`gold`.`sales_by_hour` GROUP BY `order_hour` ORDER BY label LIMIT 20;

-- Chart 2: Net sales by weekday: (bar)
SELECT `order_weekday` AS label, sum(`net_sales`) AS value FROM `urbancart`.`gold`.`sales_by_hour` GROUP BY `order_weekday` ORDER BY label LIMIT 20;
