-- Create Database
CREATE DATABASE BankDB;
USE BankDB;

-- Customers Table
CREATE TABLE Customers (
    customer_id INT PRIMARY KEY,
    name VARCHAR(100),
    email VARCHAR(100),
    city VARCHAR(50),
    join_date DATE
);

-- Accounts Table
CREATE TABLE Accounts (
    account_id INT PRIMARY KEY,
    customer_id INT,
    account_type VARCHAR(20),   -- Savings / Current
    balance DECIMAL(12,2),
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id)
);

-- Transactions Table
CREATE TABLE Transactions (
    transaction_id INT PRIMARY KEY,
    account_id INT,
    amount DECIMAL(12,2),
    transaction_type VARCHAR(20), -- Deposit / Withdrawal / Transfer
    transaction_date DATE,
    FOREIGN KEY (account_id) REFERENCES Accounts(account_id)
);

-- Customers
INSERT INTO Customers VALUES
(1, 'Rahul Sharma', 'rahul@gmail.com', 'Delhi', '2021-01-15'),
(2, 'Ankita Jadhav', 'ankita@gmail.com', 'Mumbai', '2021-03-10'),
(3, 'Amit Verma', 'amit@gmail.com', 'Bangalore', '2021-05-25');

-- Accounts
INSERT INTO Accounts VALUES
(101, 1, 'Savings', 50000),
(102, 2, 'Current', 75000),
(103, 3, 'Savings', 30000);

-- Transactions
INSERT INTO Transactions VALUES
(1001, 101, 2000, 'Deposit', '2022-01-05'),
(1002, 101, 500, 'Withdrawal', '2022-01-08'),
(1003, 102, 3000, 'Deposit', '2022-01-15'),
(1004, 103, 1500, 'Deposit', '2022-02-01'),
(1005, 101, 1000, 'Withdrawal', '2022-02-10');

SELECT c.name, SUM(a.balance) AS total_balance
FROM Customers c
JOIN Accounts a ON c.customer_id = a.customer_id
GROUP BY c.name;

SELECT c.name, SUM(t.amount) AS total_transacted
FROM Customers c
JOIN Accounts a ON c.customer_id = a.customer_id
JOIN Transactions t ON a.account_id = t.account_id
GROUP BY c.name
ORDER BY total_transacted DESC
LIMIT 5;

SELECT DATE_FORMAT(transaction_date, '%Y-%m') AS month,
       SUM(CASE WHEN transaction_type = 'Deposit' THEN amount ELSE 0 END) AS total_deposits,
       SUM(CASE WHEN transaction_type = 'Withdrawal' THEN amount ELSE 0 END) AS total_withdrawals
FROM Transactions
GROUP BY month
ORDER BY month;

SELECT t.transaction_id, c.name, t.amount, t.transaction_date
FROM Transactions t
JOIN Accounts a ON t.account_id = a.account_id
JOIN Customers c ON a.customer_id = c.customer_id
WHERE t.amount > 5000;

SELECT account_type, AVG(balance) AS avg_balance
FROM Accounts
GROUP BY account_type;

