-- STEP 1: Create the table
CREATE TABLE customers (
    customer_id INTEGER PRIMARY KEY AUTOINCREMENT,
    name TEXT NOT NULL,
    email TEXT DEFAULT 'not_provided@example.com',
    phone TEXT,
    city TEXT,
    signup_date DATE DEFAULT CURRENT_DATE
);

-- STEP 2: Insert data
INSERT INTO customers (name, email, phone, city) 
VALUES ('Alice Johnson', 'alice@example.com', '9876543210', 'Mumbai');

INSERT INTO customers (name, email, city) 
VALUES ('Bob Smith', 'bob@example.com', 'Delhi');

INSERT INTO customers (name, phone, city) 
VALUES ('Charlie Ray', '9998887777', 'Chennai');

INSERT INTO customers (name, email, phone, city) 
VALUES ('Diana Green', 'diana@example.com', NULL, NULL);

-- STEP 3: Update records
UPDATE customers 
SET phone = '9123456789' 
WHERE phone IS NULL AND name = 'Diana Green';

UPDATE customers 
SET city = 'Hyderabad' 
WHERE name = 'Diana Green';

-- STEP 4: Delete records
DELETE FROM customers 
WHERE email = 'not_provided@example.com';

DELETE FROM customers 
WHERE name = 'Bob Smith';
