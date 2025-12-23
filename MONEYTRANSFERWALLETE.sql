START TRANSACTION;
UPDATE wallets
SET balance = balance - 200
WHERE wallet_id = 1;
UPDATE wallets
SET balance = balance + 200
WHERE wallet_id = 2;
COMMIT;