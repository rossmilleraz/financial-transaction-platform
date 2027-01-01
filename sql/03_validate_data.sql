-- Count records in each table
SELECT 'customers' AS table_name, COUNT(*) AS record_count FROM customers
UNION ALL
SELECT 'accounts', COUNT(*) FROM accounts
UNION ALL
SELECT 'merchants', COUNT(*) FROM merchants
UNION ALL
SELECT 'transactions', COUNT(*) FROM transactions;

-- Check for invalid transaction amounts or statuses
SELECT *
FROM transactions
WHERE amount IS NULL OR amount <= 0
   OR status IS NULL
   OR status NOT IN ('approved', 'declined', 'pending');

-- Check for missing account or merchant records
SELECT t.transaction_id
FROM transactions t
LEFT JOIN accounts a ON t.account_id = a.account_id
LEFT JOIN merchants m ON t.merchant_id = m.merchant_id
WHERE a.account_id IS NULL OR m.merchant_id IS NULL;

-- Check for missing or invalid credit limits
SELECT *
FROM accounts
WHERE credit_limit IS NULL OR credit_limit <= 0;

-- Summarize transaction counts and amounts for future reconciliation
SELECT currency, status, COUNT(*) AS transaction_count,
       SUM(amount) AS total_amount
FROM transactions
GROUP BY currency, status;
