-- Dashboard: regions_and_stores
-- Made in DataFlow's Dashboard Builder. NOT part of the pipeline: these are the queries behind
-- each chart. Open this file in the SQL editor to see or rerun them. Charts read Gold tables only.

-- Chart 1: Net sales by zone: (pie)
SELECT `zone` AS label, sum(`net_sales`) AS value FROM `urbancart`.`gold`.`sales_by_store` GROUP BY `zone` ORDER BY label LIMIT 20;

-- Chart 2: Net sales by store: (bar)
SELECT `store_name` AS label, sum(`net_sales`) AS value FROM `urbancart`.`gold`.`sales_by_store` GROUP BY `store_name` ORDER BY label LIMIT 20;

-- Chart 3: Orders by city: (bar)
SELECT `city` AS label, sum(`orders`) AS value FROM `urbancart`.`gold`.`sales_by_store` GROUP BY `city` ORDER BY label LIMIT 20;
