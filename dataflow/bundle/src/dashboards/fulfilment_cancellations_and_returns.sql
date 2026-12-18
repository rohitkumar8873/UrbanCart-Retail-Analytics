-- Dashboard: fulfilment_cancellations_and_returns
-- Made in DataFlow's Dashboard Builder. NOT part of the pipeline: these are the queries behind
-- each chart. Open this file in the SQL editor to see or rerun them. Charts read Gold tables only.

-- Chart 1: Orders by status: (bar)
SELECT `orders` AS label, sum(`order_value`) AS value FROM `urbancart`.`gold`.`order_status_summary` GROUP BY `orders` ORDER BY label LIMIT 20;

-- Chart 2: Order value by status: (pie)
SELECT `order_status` AS label, sum(`order_value`) AS value FROM `urbancart`.`gold`.`order_status_summary` GROUP BY `order_status` ORDER BY label LIMIT 20;

-- Chart 3: Orders by month: (line)
SELECT `order_month` AS label, sum(`orders`) AS value FROM `urbancart`.`gold`.`order_status_summary` GROUP BY `order_month` ORDER BY label LIMIT 20;
