-- Dashboard: executive_overview
-- Made in DataFlow's Dashboard Builder. NOT part of the pipeline: these are the queries behind
-- each chart. Open this file in the SQL editor to see or rerun them. Charts read Gold tables only.

-- Chart 1: Total net sales: (kpi)
SELECT sum(`net_sales`) AS value FROM `urbancart`.`gold`.`monthly_kpis`;

-- Chart 2: Total orders: (kpi)
SELECT sum(`orders`) AS value FROM `urbancart`.`gold`.`monthly_kpis`;

-- Chart 3: Net sales by month: (line)
SELECT `order_month` AS label, sum(`net_sales`) AS value FROM `urbancart`.`gold`.`monthly_kpis` GROUP BY `order_month` ORDER BY label LIMIT 20;

-- Chart 4: New customers by month: (bar)
SELECT `order_month` AS label, sum(`new_customers`) AS value FROM `urbancart`.`gold`.`monthly_kpis` GROUP BY `order_month` ORDER BY label LIMIT 20;
