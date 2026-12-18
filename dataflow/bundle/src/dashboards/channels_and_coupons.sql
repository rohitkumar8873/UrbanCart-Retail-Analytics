-- Dashboard: channels_and_coupons
-- Made in DataFlow's Dashboard Builder. NOT part of the pipeline: these are the queries behind
-- each chart. Open this file in the SQL editor to see or rerun them. Charts read Gold tables only.

-- Chart 1: Net sales by channel: (bar)
SELECT `channel` AS label, sum(`net_sales`) AS value FROM `urbancart`.`gold`.`channel_mix` GROUP BY `channel` ORDER BY label LIMIT 44;

-- Chart 2: Orders by month: (line)
SELECT `order_month` AS label, sum(`orders`) AS value FROM `urbancart`.`gold`.`channel_mix` GROUP BY `order_month` ORDER BY label LIMIT 20;

-- Chart 3: Discount given by coupon: (bar)
SELECT `coupon_code` AS label, sum(`discount_given`) AS value FROM `urbancart`.`gold`.`coupon_performance` GROUP BY `coupon_code` ORDER BY label LIMIT 20;
