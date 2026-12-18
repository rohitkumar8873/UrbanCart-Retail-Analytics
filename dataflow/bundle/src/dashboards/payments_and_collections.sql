-- Dashboard: payments_and_collections
-- Made in DataFlow's Dashboard Builder. NOT part of the pipeline: these are the queries behind
-- each chart. Open this file in the SQL editor to see or rerun them. Charts read Gold tables only.

-- Chart 1: Amount by payment method: (pie)
SELECT `payment_method` AS label, sum(`amount`) AS value FROM `urbancart`.`gold`.`payments_summary` GROUP BY `payment_method` ORDER BY label LIMIT 20;

-- Chart 2: Payments by status: (bar)
SELECT `payment_status` AS label, sum(`payments`) AS value FROM `urbancart`.`gold`.`payments_summary` GROUP BY `payment_status` ORDER BY label LIMIT 20;

-- Chart 3: Payment amount by month: (line)
SELECT `payment_month` AS label, sum(`amount`) AS value FROM `urbancart`.`gold`.`payments_summary` GROUP BY `payment_month` ORDER BY label LIMIT 20;
