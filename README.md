# SaaS Subscriptions SQL Analysis

Hands-on data analysis project built in **SQLite** to explore key business metrics for a subscription-based (SaaS) model, including Monthly Recurring Revenue (MRR), the impact of discounts on churn, and acquisition channel performance.

## Project Structure
* `setup.sql` — Relational schema creation (`plans` and `subscriptions`) with primary and foreign keys (`PRIMARY KEY` and `FOREIGN KEY`) and sample dataset insertion.
* `queries.sql` — Analytical SQL queries designed to answer core business questions.

## Business Questions & Key Findings
1. **Net Revenue per Active Subscription:** Joined tables (`JOIN`) to apply individual discount rates to each plan's base price.
2. **MRR by Country:** Portugal leads recurring revenue (`€395.70`), followed by Spain (`€278.00`) and Brazil (`€29.00`).
3. **Discount Impact on Churn:** Churned customers had an average discount of `7%`, more than double that of active customers (`3%`), suggesting that higher discounts do not guarantee retention.
4. **Acquisition Channel Performance:** `Organic` and `Google Ads` lead in acquiring active subscriptions.
