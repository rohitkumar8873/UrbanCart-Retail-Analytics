-- Dashboard: category_profitability
-- Made in DataFlow's Dashboard Builder. NOT part of the pipeline: these are the queries behind
-- each chart. Open this file in the SQL editor to see or rerun them. Charts read Gold tables only.

-- Chart 1: Net sales by category: (bar)
SELECT `category` AS label, sum(`net_sales`) AS value FROM `urbancart`.`gold`.`sales_by_category` GROUP BY `category` ORDER BY label LIMIT 20;

-- Chart 2: Gross profit by category: (bar)
SELECT `category` AS label, sum(`units`) AS value FROM `urbancart`.`gold`.`sales_by_category` GROUP BY `category` ORDER BY label LIMIT 20;

-- Chart 3: Units sold by category: (pie)
SELECT `category` AS label, sum(`units`) AS value FROM `urbancart`.`gold`.`sales_by_category` GROUP BY `category` ORDER BY label LIMIT 20;

-- Chart 4: Average margin % by sub-category: (table)
SELECT `sub_category` AS label, avg(`margin_pct`) AS value FROM `urbancart`.`gold`.`sales_by_category` GROUP BY `sub_category` ORDER BY label LIMIT 20;
