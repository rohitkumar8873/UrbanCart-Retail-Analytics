-- Dashboard: product_leaderboard
-- Made in DataFlow's Dashboard Builder. NOT part of the pipeline: these are the queries behind
-- each chart. Open this file in the SQL editor to see or rerun them. Charts read Gold tables only.

-- Chart 1: Top products by net sales: (bar)
SELECT `product_name` AS label, sum(`net_sales`) AS value FROM `urbancart`.`gold`.`product_performance` GROUP BY `product_name` ORDER BY label LIMIT 20;

-- Chart 2: Units sold by brand: (bar)
SELECT `brand` AS label, sum(`units_sold`) AS value FROM `urbancart`.`gold`.`product_performance` GROUP BY `brand` ORDER BY label LIMIT 20;

-- Chart 3: Return rate % by product: (table)
SELECT `product_name` AS label, max(`return_rate_pct`) AS value FROM `urbancart`.`gold`.`product_performance` GROUP BY `product_name` ORDER BY label LIMIT 20;
