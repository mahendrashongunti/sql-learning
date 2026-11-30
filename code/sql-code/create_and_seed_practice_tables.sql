-- ============================================================================
-- SQL Learning Practice Schema & Seed Data
-- Aligned with basic-sql-cheatsheet.md and advanced-sql-cheatsheet.md
-- Each table contains at least 20 rows for practicing queries, joins,
-- aggregates, window functions, CTEs, and transactions.
-- ============================================================================

-- 1. Departments Table (referenced in advanced-sql-cheatsheet.md)
CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(50) NOT NULL
);

INSERT INTO departments (department_id, department_name) VALUES
(1, 'IT'),
(2, 'HR'),
(3, 'Finance'),
(4, 'Engineering'),
(5, 'Marketing'),
(6, 'Sales'),
(7, 'Operations'),
(8, 'Legal'),
(9, 'Support'),
(10, 'Research'),
(11, 'Security'),
(12, 'Data Science'),
(13, 'Product'),
(14, 'Design'),
(15, 'Quality Assurance'),
(16, 'DevOps'),
(17, 'Procurement'),
(18, 'Facilities'),
(19, 'Training'),
(20, 'Compliance');

-- 2. Employees Table (referenced in both basic and advanced cheatsheets)
CREATE TABLE employees (
    id INT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    department VARCHAR(50) NOT NULL,
    department_id INT,
    salary DECIMAL(10, 2) NOT NULL,
    manager_id INT,
    phone_number VARCHAR(20),
    hire_date DATE,
    FOREIGN KEY (department_id) REFERENCES departments(department_id),
    FOREIGN KEY (manager_id) REFERENCES employees(id)
);

INSERT INTO employees (id, name, department, department_id, salary, manager_id, phone_number, hire_date) VALUES
(1,  'Alice Johnson',   'IT',          1,  95000.00, NULL, '555-0101', '2018-03-15'),
(2,  'Bob Anderson',    'HR',          2,  82000.00, NULL, '555-0102', '2019-01-10'),
(3,  'Charlie Wilson',  'Finance',     3,  88000.00, NULL, NULL,       '2018-07-22'),
(4,  'James Carter',    'IT',          1,  72000.00, 1,    '555-0104', '2020-02-14'),
(5,  'Julia Robinson',  'IT',          1,  68000.00, 1,    '555-0105', '2020-06-01'),
(6,  'David Jackson',   'IT',          1,  64000.00, 4,    NULL,       '2021-03-18'),
(7,  'Emma Thompson',   'IT',          1,  59000.00, 4,    '555-0107', '2021-09-05'),
(8,  'Frank Harrison',  'IT',          1,  54000.00, 5,    '555-0108', '2022-01-12'),
(9,  'Grace Miller',    'IT',          1,  76000.00, 1,    '555-0109', '2019-11-20'),
(10, 'Henry Davidson',  'HR',          2,  52000.00, 2,    '555-0110', '2020-08-17'),
(11, 'Ivy Nelson',      'HR',          2,  48000.00, 2,    NULL,       '2021-04-25'),
(12, 'Jack Morrison',   'HR',          2,  45000.00, 10,   '555-0112', '2022-05-30'),
(13, 'Karen Peterson',  'Finance',     3,  61000.00, 3,    '555-0113', '2020-10-03'),
(14, 'Liam Richardson', 'Finance',     3,  43000.00, 3,    '555-0114', '2022-07-19'),
(15, 'Mia Watson',      'Finance',     3,  57000.00, 13,   NULL,       '2021-12-01'),
(16, 'Noah Benson',     'Engineering', 4,  81000.00, 1,    '555-0116', '2019-05-14'),
(17, 'Olivia Dawson',   'Engineering', 4,  74000.00, 16,   '555-0117', '2020-09-28'),
(18, 'Paul Gibson',     'Marketing',   5,  49000.00, 2,    '555-0118', '2021-06-11'),
(19, 'Quinn Lawson',    'Sales',       6,  53000.00, 3,    NULL,       '2022-02-08'),
(20, 'Rachel Simpson',  'Operations',  7,  46000.00, 2,    '555-0120', '2022-08-23'),
(21, 'Samuel Pearson',  'Support',     9,  29000.00, 4,    '555-0121', '2023-01-15'),
(22, 'Tina Carlson',    'Security',    11, 67000.00, 1,    '555-0122', '2021-02-10');

-- 3. Projects Table (referenced in basic-sql-cheatsheet.md)
CREATE TABLE projects (
    id INT PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    employee_id INT,
    start_date DATE,
    budget DECIMAL(12, 2),
    FOREIGN KEY (employee_id) REFERENCES employees(id)
);

INSERT INTO projects (id, project_name, employee_id, start_date, budget) VALUES
(1,  'Cloud Migration',          1,    '2023-01-10', 150000.00),
(2,  'HR Portal Redesign',       2,    '2023-02-01', 65000.00),
(3,  'Annual Audit Automation',  3,    '2023-02-15', 85000.00),
(4,  'API Gateway Upgrade',      4,    '2023-03-01', 120000.00),
(5,  'Zero Trust Rollout',       5,    '2023-03-20', 95000.00),
(6,  'CI/CD Pipeline',           6,    '2023-04-05', 55000.00),
(7,  'Mobile App v2',            7,    '2023-04-18', 110000.00),
(8,  'Log Analytics Platform',   8,    '2023-05-02', 72000.00),
(9,  'Kubernetes Cluster',       9,    '2023-05-15', 130000.00),
(10, 'Onboarding Revamp',        10,   '2023-06-01', 40000.00),
(11, 'Payroll Integration',      11,   '2023-06-20', 60000.00),
(12, 'Budget Forecasting Tool',  13,   '2023-07-01', 75000.00),
(13, 'Expense Tracker',          14,   '2023-07-15', 45000.00),
(14, 'Tax Compliance Engine',    15,   '2023-08-01', 90000.00),
(15, 'Data Warehouse Sync',      16,   '2023-08-12', 140000.00),
(16, 'Search Indexing Service',  17,   '2023-09-01', 88000.00),
(17, 'Brand Campaign Q4',        18,   '2023-09-18', 50000.00),
(18, 'CRM Lead Scoring',         19,   '2023-10-01', 62000.00),
(19, 'Supply Chain Dashboard',   20,   '2023-10-15', 78000.00),
(20, 'Unassigned R&D Prototype', NULL, '2023-11-01', 35000.00);

-- 4. Customers Table (referenced in advanced-sql-cheatsheet.md)
CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    email VARCHAR(100),
    city VARCHAR(50)
);

INSERT INTO customers (customer_id, customer_name, email, city) VALUES
(1,  'Acme Corp',          'contact@acme.com',       'New York'),
(2,  'Beacon Retail',      'info@beacon.com',        'Chicago'),
(3,  'Crestwood Logistics','ops@crestwood.com',      'Dallas'),
(4,  'Delta Health',       'hello@deltahealth.com',  'Boston'),
(5,  'Evergreen Foods',    'sales@evergreen.com',    'Seattle'),
(6,  'Falcon Aerospace',   'team@falcon.com',        'Los Angeles'),
(7,  'Granite Construction','bids@granite.com',      'Denver'),
(8,  'Horizon Media',      'press@horizon.com',      'Austin'),
(9,  'Ironclad Security',  'sec@ironclad.com',       'San Jose'),
(10, 'Jade Hospitality',   'desk@jade.com',          'Miami'),
(11, 'Keystone Energy',    'power@keystone.com',     'Houston'),
(12, 'Lumina Biotech',     'lab@lumina.com',         'San Diego'),
(13, 'Meridian Finance',   'acct@meridian.com',      'Charlotte'),
(14, 'Northstar Telecom',  'support@northstar.com',  'Atlanta'),
(15, 'Oakridge Apparel',   'orders@oakridge.com',    'Portland'),
(16, 'Pinnacle Motors',    'fleet@pinnacle.com',     'Detroit'),
(17, 'Quantum Software',   'dev@quantum.com',        'San Francisco'),
(18, 'Redwood Publishing', 'edit@redwood.com',       'Minneapolis'),
(19, 'Summit Outdoors',    'gear@summit.com',        'Salt Lake City'),
(20, 'Vanguard Textiles',  'supply@vanguard.com',    'Philadelphia');

-- 5. Orders Table (referenced in advanced-sql-cheatsheet.md)
CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT NOT NULL,
    order_date DATE NOT NULL,
    total_amount DECIMAL(10, 2) NOT NULL,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

INSERT INTO orders (order_id, customer_id, order_date, total_amount) VALUES
(1,  1,  '2024-01-05', 1250.00),
(2,  2,  '2024-01-12', 840.50),
(3,  3,  '2024-01-19', 2300.00),
(4,  1,  '2024-02-02', 490.00),
(5,  4,  '2024-02-14', 3150.75),
(6,  5,  '2024-02-20', 620.00),
(7,  6,  '2024-03-03', 4500.00),
(8,  7,  '2024-03-11', 1890.25),
(9,  8,  '2024-03-22', 710.00),
(10, 9,  '2024-04-04', 2750.00),
(11, 10, '2024-04-15', 980.00),
(12, 11, '2024-04-28', 5400.00),
(13, 12, '2024-05-06', 1620.00),
(14, 13, '2024-05-19', 3200.00),
(15, 14, '2024-06-01', 1100.00),
(16, 15, '2024-06-14', 430.00),
(17, 16, '2024-06-25', 2890.00),
(18, 17, '2024-07-08', 3950.00),
(19, 2,  '2024-07-21', 1420.00),
(20, 5,  '2024-08-03', 875.00);

-- 6. Products Table (referenced in advanced-sql-cheatsheet.md)
CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    category VARCHAR(50),
    price DECIMAL(10, 2) NOT NULL
);

INSERT INTO products (product_id, product_name, category, price) VALUES
(1,  'Wireless Mouse',       'Peripherals', 29.99),
(2,  'Mechanical Keyboard',  'Peripherals', 89.99),
(3,  '27-inch Monitor',      'Displays',    279.99),
(4,  'USB-C Hub',            'Accessories', 45.00),
(5,  'Laptop Stand',         'Accessories', 39.50),
(6,  'Noise Canceling Headset','Audio',     149.99),
(7,  'Webcam HD 1080p',      'Peripherals', 64.99),
(8,  'External SSD 1TB',     'Storage',     119.99),
(9,  'External SSD 2TB',     'Storage',     199.99),
(10, 'Ergonomic Chair',      'Furniture',   349.00),
(11, 'Standing Desk',        'Furniture',   499.00),
(12, 'Desk Lamp LED',        'Accessories', 34.99),
(13, 'Docking Station',      'Peripherals', 179.00),
(14, 'Wi-Fi 6 Router',       'Networking',  159.00),
(15, 'Ethernet Switch 8-Port','Networking', 49.99),
(16, 'Surge Protector',      'Accessories', 24.99),
(17, 'Graphics Tablet',      'Peripherals', 129.00),
(18, 'Bluetooth Speaker',    'Audio',       79.99),
(19, 'Microphone USB',       'Audio',       99.00),
(20, 'Cable Management Kit', 'Accessories', 19.99);

-- 7. Competitors Products Table (referenced in advanced-sql-cheatsheet.md)
CREATE TABLE competitors_products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    competitor_name VARCHAR(100),
    price DECIMAL(10, 2) NOT NULL
);

INSERT INTO competitors_products (product_id, product_name, competitor_name, price) VALUES
(1,  'Basic Mouse',          'TechMart',    24.99),
(2,  'Pro Keyboard',         'TechMart',    94.99),
(3,  '27-inch LED Monitor',  'GizmoHub',    259.99),
(4,  'Multiport Adapter',    'GizmoHub',    42.00),
(5,  'Aluminum Riser',       'OfficePlus',  35.00),
(6,  'Studio Headset',       'SoundWave',   139.99),
(7,  'StreamCam 1080p',      'TechMart',    69.99),
(8,  'Portable SSD 1TB',     'DataVault',   109.99),
(9,  'Portable SSD 2TB',     'DataVault',   215.00),
(10, 'Mesh Office Chair',    'OfficePlus',  329.00),
(11, 'Adjustable Desk',      'OfficePlus',  479.00),
(12, 'Task Lamp',            'OfficePlus',  29.99),
(13, 'Thunderbolt Dock',     'GizmoHub',    189.00),
(14, 'Mesh Router',          'NetGearPro',  149.00),
(15, 'Gigabit Switch',       'NetGearPro',  44.99),
(16, 'Power Strip',          'TechMart',    21.99),
(17, 'Drawing Pad',          'GizmoHub',    119.00),
(18, 'Portable Speaker',     'SoundWave',   74.99),
(19, 'Podcast Mic',          'SoundWave',   105.00),
(20, 'Cord Organizer',       'OfficePlus',  15.99);

-- 8. Sales Table (referenced in advanced-sql-cheatsheet.md for CUBE & CTEs)
CREATE TABLE sales (
    sale_id INT PRIMARY KEY,
    department_id INT NOT NULL,
    region VARCHAR(50) NOT NULL,
    product VARCHAR(100) NOT NULL,
    sales DECIMAL(10, 2) NOT NULL,
    sale_year INT NOT NULL,
    FOREIGN KEY (department_id) REFERENCES departments(department_id)
);

INSERT INTO sales (sale_id, department_id, region, product, sales, sale_year) VALUES
(1,  6, 'North', 'Wireless Mouse',       1500.00, 2023),
(2,  6, 'North', 'Mechanical Keyboard',  3200.00, 2023),
(3,  6, 'South', '27-inch Monitor',      5600.00, 2023),
(4,  6, 'South', 'Wireless Mouse',       1800.00, 2023),
(5,  6, 'East',  'External SSD 1TB',     4200.00, 2023),
(6,  6, 'East',  'Docking Station',      3900.00, 2023),
(7,  6, 'West',  'Standing Desk',        7500.00, 2023),
(8,  6, 'West',  'Ergonomic Chair',      6300.00, 2023),
(9,  5, 'North', 'Noise Canceling Headset', 2900.00, 2023),
(10, 5, 'South', 'Webcam HD 1080p',      2100.00, 2023),
(11, 6, 'North', 'Wireless Mouse',       1950.00, 2024),
(12, 6, 'North', 'Mechanical Keyboard',  3800.00, 2024),
(13, 6, 'South', '27-inch Monitor',      6400.00, 2024),
(14, 6, 'South', 'External SSD 2TB',     4800.00, 2024),
(15, 6, 'East',  'Wi-Fi 6 Router',       3500.00, 2024),
(16, 6, 'East',  'Docking Station',      4100.00, 2024),
(17, 6, 'West',  'Standing Desk',        8200.00, 2024),
(18, 6, 'West',  'Ergonomic Chair',      7100.00, 2024),
(19, 5, 'East',  'Bluetooth Speaker',    2600.00, 2024),
(20, 5, 'West',  'Microphone USB',       3100.00, 2024);

-- 9. Accounts Table (referenced in advanced-sql-cheatsheet.md for Transactions)
CREATE TABLE accounts (
    account_id INT PRIMARY KEY,
    account_holder VARCHAR(100) NOT NULL,
    balance DECIMAL(12, 2) NOT NULL
);

INSERT INTO accounts (account_id, account_holder, balance) VALUES
(1,  'Alice Johnson',   5000.00),
(2,  'Bob Anderson',    3200.00),
(3,  'Charlie Wilson',  7400.00),
(4,  'James Carter',    2150.00),
(5,  'Julia Robinson',  4800.00),
(6,  'David Jackson',   1900.00),
(7,  'Emma Thompson',   6100.00),
(8,  'Frank Harrison',  2750.00),
(9,  'Grace Miller',    8300.00),
(10, 'Henry Davidson',  1500.00),
(11, 'Ivy Nelson',      4200.00),
(12, 'Jack Morrison',   3600.00),
(13, 'Karen Peterson',  5400.00),
(14, 'Liam Richardson', 2300.00),
(15, 'Mia Watson',      4950.00),
(16, 'Noah Benson',     9100.00),
(17, 'Olivia Dawson',   6700.00),
(18, 'Paul Gibson',     2850.00),
(19, 'Quinn Lawson',    3900.00),
(20, 'Rachel Simpson',  4450.00);
