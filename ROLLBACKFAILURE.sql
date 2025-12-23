
SELECT * FROM WALLETS;



UPDATE wallets
SET balance = balance - 5000
WHERE wallet_id = 1
  AND balance >= 5000;
ROLLBACK;