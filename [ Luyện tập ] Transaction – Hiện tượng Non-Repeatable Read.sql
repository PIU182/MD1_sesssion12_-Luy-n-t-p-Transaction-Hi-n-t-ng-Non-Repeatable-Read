CREATE TABLE accounts (
    account_id SERIAL PRIMARY KEY ,
    account_name VARCHAR(50) NOT NULL ,
    balance NUMERIC(10, 2) NOT NULL
);

INSERT INTO accounts(account_name, balance)
VALUES ('Nguyen Van A', 10000000), ('Nguyen Thi B', 5000000);

-- test voi READ COMMITTED
BEGIN;
SET TRANSACTION ISOLATION LEVEL READ COMMITTED;
SELECT balance
FROM accounts
WHERE account_id = 1;

-- SESSION B - Cửa sổ Query Console thứ hai
BEGIN;
UPDATE accounts
SET balance = 80000
WHERE account_id = 1;
COMMIT;

-- Sau khi Session B đã COMMIT, chạy tiếp
SELECT balance
FROM accounts
WHERE account_id = 1;
COMMIT;

-- test voi REPEATABLE READ
BEGIN;
SET TRANSACTION ISOLATION LEVEL REPEATABLE READ;
SELECT balance
FROM accounts
WHERE account_id = 1;

-- SESSION B - Cửa sổ Query Console thứ hai
BEGIN;
UPDATE accounts
SET balance = 80000
WHERE account_id = 1;
COMMIT;

-- Sau khi Session B đã COMMIT, chạy tiếp
SELECT balance
FROM accounts
WHERE account_id = 1;
COMMIT;