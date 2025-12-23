SELECT wallet_id, balance
FROM wallets
WHERE wallet_id IN (1, 2);

START TRANSACTION;

-- deducting money from wallet 1; 5000
UPDATE wallets
SET balance = balance - 500
WHERE wallet_id = 1;     -- 4500.00

-- Add money to Wallet 2
UPDATE wallets
SET balance = balance + 500
WHERE wallet_id = 2;

COMMIT;
UPDATE wallets
SET balance = balance - 500
WHERE wallet_id = 2;

set autocommit = 0;

-- ---------------------------------------------------------------
-- rollback
START TRANSACTION;


UPDATE wallets
SET balance = balance - 4000
WHERE wallet_id = 1;

-- balance is now 1000 (valid)
SELECT balance FROM wallets WHERE wallet_id = 1;

ROLLBACK;
-- -------------------------------
START TRANSACTION;
UPDATE wallets
SET balance = balance 
WHERE wallet_id = 1;
SAVEPOINT after_deduction;

ROLLBACK TO after_deduction;


UPDATE wallets
SET balance = balance + 500
WHERE wallet_id = 2;

COMMIT;
rollback;








