SET autocommit = 0;
START TRANSACTION;

SELECT *
FROM wallets
WHERE wallet_id = 1
FOR UPDATE;

SELECT *
FROM wallets
WHERE wallet_id = 2
FOR UPDATE;


-- Deadlock occurs when two transactions hold locks on d
-- ifferent rows and try to acquire each other’s locks, causing circular wait. MySQL detects this and rolls back one transaction.