-- Dashboard: top_customers_and_retention
-- Made in DataFlow's Dashboard Builder. NOT part of the pipeline: these are the queries behind
-- each chart. Open this file in the SQL editor to see or rerun them. Charts read Gold tables only.

-- Chart 1: Top customers by lifetime value: (table)
SELECT `full_name` AS label, sum(`lifetime_value`) AS value FROM `urbancart`.`gold`.`customer_360` GROUP BY `full_name` ORDER BY label LIMIT 78;

-- Chart 2: Lifetime value by city: (bar)
SELECT `city` AS label, sum(`lifetime_value`) AS value FROM `urbancart`.`gold`.`customer_360` GROUP BY `city` ORDER BY label LIMIT 20;

-- Chart 3: Average lifetime value: (kpi)
SELECT avg(`lifetime_value`) AS value FROM `urbancart`.`gold`.`customer_360`;
