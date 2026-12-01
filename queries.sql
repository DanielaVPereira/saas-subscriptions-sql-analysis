-- 1. Net monthly revenue per active subscription
SELECT 
    s.subscription_id,
    s.country,
    s.plan_id,
    p.base_price,
    s.discount_pct,
    ROUND(p.base_price * (1 - s.discount_pct), 2) AS net_monthly_revenue
FROM subscriptions s
JOIN plans p ON s.plan_id = p.plan_id
WHERE s.status = 'Active';

-- 2. Monthly Recurring Revenue (MRR) by country
SELECT 
    s.country,
    COUNT(s.subscription_id) AS active_subscriptions,
    ROUND(SUM(p.base_price * (1 - s.discount_pct)), 2) AS mrr
FROM subscriptions s
JOIN plans p ON s.plan_id = p.plan_id
WHERE s.status = 'Active'
GROUP BY s.country
ORDER BY mrr DESC;

-- 3. Subscription count and average discount by status
SELECT 
    status,
    COUNT(*) AS total_subscriptions,
    ROUND(AVG(discount_pct), 2) AS avg_discount
FROM subscriptions
GROUP BY status;

-- 4. Active subscriptions by acquisition channel
SELECT 
    acquisition_channel,
    COUNT(*) AS active_subscriptions
FROM subscriptions
WHERE status = 'Active'
GROUP BY acquisition_channel
ORDER BY active_subscriptions DESC;
