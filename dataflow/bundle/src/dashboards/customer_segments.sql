-- Dashboard: customer_segments
-- Made in DataFlow's Dashboard Builder. NOT part of the pipeline: these are the queries behind
-- each chart. Open this file in the SQL editor to see or rerun them. Charts read Gold tables only.

-- Chart 1: Net sales by segment: (bar)
SELECT `segment` AS label, sum(`net_sales`) AS value FROM `urbancart`.`gold`.`segment_summary` GROUP BY `segment` ORDER BY label LIMIT 20;

-- Chart 2: Average sales per buyer by segment: (bar)
SELECT `segment` AS label, avg(`sales_per_buyer`) AS value FROM `urbancart`.`gold`.`segment_summary` GROUP BY `segment` ORDER BY label LIMIT 20;

-- Chart 3: Customers by activity: (pie)
SELECT `activity` AS label, count(`orders`) AS value FROM `urbancart`.`gold`.`customer_360` GROUP BY `activity` ORDER BY label LIMIT 20;
