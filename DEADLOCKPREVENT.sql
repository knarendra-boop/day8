START TRANSACTION;

SELECT * FROM wallets WHERE wallet_id = 1 FOR UPDATE;
SELECT * FROM wallets WHERE wallet_id = 2 FOR UPDATE;

UPDATE wallets SET balance = balance - 100 WHERE wallet_id = 1;
UPDATE wallets SET balance = balance + 100 WHERE wallet_id = 2;

COMMIT;
