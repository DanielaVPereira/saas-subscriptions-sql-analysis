CREATE TABLE plans (
    plan_id TEXT PRIMARY KEY,
    base_price REAL
);

INSERT INTO plans VALUES
('Starter', 29.00),
('Pro', 79.00),
('Enterprise', 199.00);

CREATE TABLE subscriptions (
    subscription_id INTEGER PRIMARY KEY,
    plan_id TEXT,
    country TEXT,
    acquisition_channel TEXT,
    customer_tenure TEXT,
    discount_pct REAL,
    status TEXT,
    FOREIGN KEY (plan_id) REFERENCES plans(plan_id)
);

INSERT INTO subscriptions VALUES
(101, 'Enterprise', 'Portugal', 'Organic', 'Fidelizado', 0.10, 'Active'),
(102, 'Pro', 'Spain', 'Google Ads', 'Recente', 0.00, 'Active'),
(103, 'Starter', 'Portugal', 'Email Marketing', 'Fidelizado', 0.05, 'Active'),
(104, 'Enterprise', 'Spain', 'Organic', 'Fidelizado', 0.00, 'Active'),
(105, 'Pro', 'France', 'LinkedIn', 'Recente', 0.15, 'Cancelled'),
(106, 'Starter', 'Brazil', 'Google Ads', 'Recente', 0.00, 'Active'),
(107, 'Enterprise', 'Portugal', 'Partners', 'Fidelizado', 0.05, 'Active'),
(108, 'Pro', 'Portugal', 'Organic', 'Recente', 0.00, 'Cancelled');
