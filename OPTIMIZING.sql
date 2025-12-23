SELECT *
FROM wallets
WHERE user_id = 5;

EXPLAIN
SELECT *
FROM wallets
WHERE user_id = 5;
-- index creation 
CREATE INDEX idx_wallet_type
ON wallets(wallet_type);

SELECT * FROM wallets WHERE wallet_type = 'CASH';


-- composite index

CREATE INDEX idx_user_wallettype
ON wallets(user_id, wallet_type);


SELECT *
FROM wallets
WHERE user_id = 5 AND wallet_type = 'CASH';

EXPLAIN SELECT *
FROM wallets
WHERE user_id = 2 AND wallet_type = 'CASH';


-- 

EXPLAIN SELECT * FROM wallets WHERE balance > 5000; -- CHECKING 17 ROWS WITHOUT INDEX 

CREATE INDEX idx_wallet_balance ON wallets(balance);

EXPLAIN SELECT * FROM wallets WHERE balance > 5000; -- CHECKS 7 ROWS ONLY



