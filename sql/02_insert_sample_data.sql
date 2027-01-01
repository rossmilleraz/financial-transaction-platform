-- Add sample customers
INSERT INTO customers (country)
VALUES ('US'), ('US'), ('CA');

-- Add one credit account for each sample customer
INSERT INTO accounts (customer_id, credit_limit, account_status)
SELECT customer_id, 5000.00, 'active'
FROM customers
WHERE NOT EXISTS (
    SELECT 1 FROM accounts WHERE accounts.customer_id = customers.customer_id
);

-- Add sample merchants
INSERT INTO merchants (merchant_name, category, country)
VALUES ('Sample Grocery', 'Grocery', 'US'),
       ('Sample Electronics', 'Retail', 'US'),
       ('Sample Cafe', 'Dining', 'CA');

-- Add sample transactions using existing accounts and merchants
INSERT INTO transactions (account_id, merchant_id, amount, currency, status, transaction_time)
SELECT a.account_id, m.merchant_id, 75.50,
       CASE WHEN m.country = 'CA' THEN 'CAD' ELSE 'USD' END,
       CASE WHEN m.category = 'Retail' THEN 'declined' ELSE 'approved' END,
       CURRENT_TIMESTAMP
FROM accounts a
CROSS JOIN merchants m
WHERE m.merchant_name IN ('Sample Grocery', 'Sample Electronics', 'Sample Cafe');
