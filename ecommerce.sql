
DROP TABLE IF EXISTS Payment;
DROP TABLE IF EXISTS Order_Item;
DROP TABLE IF EXISTS Orders;
DROP TABLE IF EXISTS Coupon;
DROP TABLE IF EXISTS Product;
DROP TABLE IF EXISTS Category;
DROP TABLE IF EXISTS Customer;


CREATE TABLE Category (
    category_id INTEGER PRIMARY KEY,
    name        TEXT NOT NULL
);

CREATE TABLE Product (
    product_id      INTEGER PRIMARY KEY,
    name            TEXT NOT NULL,
    current_price   REAL NOT NULL,
    category_id     INTEGER NOT NULL,
    FOREIGN KEY (category_id) REFERENCES Category(category_id)
);

CREATE TABLE Customer (
    customer_id INTEGER PRIMARY KEY,
    name        TEXT NOT NULL,
    email       TEXT NOT NULL UNIQUE,
    phone       TEXT
);

CREATE TABLE Coupon (
    coupon_id       INTEGER PRIMARY KEY,
    code            TEXT NOT NULL UNIQUE,
    discount_pct    REAL NOT NULL
);

CREATE TABLE Orders (
    order_id    INTEGER PRIMARY KEY,
    customer_id INTEGER NOT NULL,
    coupon_id   INTEGER,                        
    status      TEXT NOT NULL DEFAULT 'Placed', 
    order_date  TEXT NOT NULL DEFAULT (datetime('now')),
    FOREIGN KEY (customer_id) REFERENCES Customer(customer_id),
    FOREIGN KEY (coupon_id)   REFERENCES Coupon(coupon_id)
);


CREATE TABLE Order_Item (
    item_id             INTEGER PRIMARY KEY,
    order_id            INTEGER NOT NULL,
    product_id          INTEGER NOT NULL,
    quantity            INTEGER NOT NULL,
    price_at_purchase   REAL NOT NULL,
    FOREIGN KEY (order_id)   REFERENCES Orders(order_id),
    FOREIGN KEY (product_id) REFERENCES Product(product_id)
);


CREATE TABLE Payment (
    payment_id  INTEGER PRIMARY KEY,
    order_id    INTEGER NOT NULL,
    method      TEXT NOT NULL,      
    amount      REAL NOT NULL,
    paid_at     TEXT NOT NULL DEFAULT (datetime('now')),
    FOREIGN KEY (order_id) REFERENCES Orders(order_id)
);



INSERT INTO Category (name) VALUES
    ('Electronics'),
    ('Clothing'),
    ('Books'),
    ('Home & Kitchen'),
    ('Sports'),
    ('Beauty & Health'),
    ('Toys & Games'),
    ('Automotive'),
    ('Grocery'),
    ('Furniture');

INSERT INTO Product (name, current_price, category_id) VALUES
    ('Wireless Earbuds',       1999.00, 1),
    ('USB-C Charger',           499.00, 1),
    ('Bluetooth Speaker',      2499.00, 1),
    ('Smartwatch',             3999.00, 1),
    ('Cotton T-Shirt',          299.00, 2),
    ('Denim Jeans',             799.00, 2),
    ('Formal Shirt',            599.00, 2),
    ('Clean Code (Book)',       599.00, 3),
    ('The Pragmatic Programmer',649.00, 3),
    ('Non-stick Pan',           899.00, 4),
    ('Water Bottle 1L',         349.00, 4),
    ('Yoga Mat',                799.00, 5),
    ('Cricket Bat',            1499.00, 5);

INSERT INTO Customer (name, email, phone) VALUES
    ('Arjun Mehta',    'arjun@shop.com',   '9911001100'),
    ('Sneha Rao',      'sneha@shop.com',   '9922002200'),
    ('Vikram Singh',   'vikram@shop.com',  '9933003300'),
    ('Aisha Khan',     'aisha@shop.com',   '9944004400'),
    ('Rohan Sharma',   'rohan@shop.com',   '9955005500'),
    ('Divya Pillai',   'divya@shop.com',   '9966006600'),
    ('Karthik Iyer',   'karthik@shop.com', '9977007700'),
    ('Meera Nambiar',  'meera@shop.com',   '9988008800'),
    ('Anand Bose',     'anand@shop.com',   '9999009900'),
    ('Pooja Reddy',    'pooja@shop.com',   '9900110011'),
    ('Suresh Gupta',   'suresh@shop.com',  '9911221122');

INSERT INTO Coupon (code, discount_pct) VALUES
    ('WELCOME10', 10.00),
    ('FLAT20',    20.00),
    ('SAVE15',    15.00),
    ('FIRST5',     5.00),
    ('MEGA25',    25.00),
    ('SALE30',    30.00),
    ('DIWALI20',  20.00),
    ('NEWYR15',   15.00),
    ('SUMMER10',  10.00),
    ('REFER50',   50.00);

INSERT INTO Orders (customer_id, coupon_id, status, order_date) VALUES
    (1,  1,    'Delivered', '2024-08-10 10:00:00'),
    (2,  NULL, 'Shipped',   '2024-08-12 14:00:00'),
    (3,  2,    'Placed',    '2024-09-01 09:00:00'),
    (4,  NULL, 'Delivered', '2024-09-03 11:00:00'),
    (5,  3,    'Shipped',   '2024-09-05 08:00:00'),
    (6,  NULL, 'Placed',    '2024-09-06 15:00:00'),
    (7,  1,    'Delivered', '2024-09-07 10:00:00'),
    (8,  NULL, 'Shipped',   '2024-09-08 12:00:00'),
    (9,  2,    'Placed',    '2024-09-09 09:00:00'),
    (10, NULL, 'Delivered', '2024-09-10 16:00:00'),
    (11, 3,    'Placed',    '2024-09-11 14:00:00');

INSERT INTO Order_Item (order_id, product_id, quantity, price_at_purchase) VALUES
    (1,  1,  1, 1999.00),
    (1,  5,  2,  299.00),
    (2,  2,  1,  499.00),
    (2,  8,  1,  599.00),
    (3,  4,  1, 3999.00),
    (3,  6,  1,  799.00),
    (4,  3,  1, 2499.00),
    (4,  11, 2,  349.00),
    (5,  12, 1,  799.00),
    (5,  13, 1, 1499.00),
    (6,  7,  2,  599.00),
    (6,  9,  1,  649.00),
    (7,  1,  1, 1999.00),
    (7,  10, 1,  899.00),
    (8,  5,  3,  299.00),
    (8,  2,  2,  499.00),
    (9,  4,  1, 3999.00),
    (10, 12, 2,  799.00),
    (10, 11, 1,  349.00),
    (11, 8,  1,  599.00),
    (11, 9,  1,  649.00);

INSERT INTO Payment (order_id, method, amount, paid_at) VALUES
    (1,  'UPI',    2327.10, '2024-08-10 10:05:00'), 
    (2,  'Card',   1098.00, '2024-08-12 14:10:00'),
    (3,  'Card',   3000.00, '2024-09-01 09:05:00'), 
    (3,  'Wallet', 1438.40, '2024-09-01 09:06:00'), 
    (4,  'COD',    3197.00, '2024-09-03 11:15:00'),
    (5,  'UPI',    1949.30, '2024-09-05 08:10:00'), 
    (6,  'Card',   1847.00, '2024-09-06 15:05:00'),
    (7,  'Wallet', 2606.10, '2024-09-07 10:05:00'), 
    (8,  'UPI',    1895.00, '2024-09-08 12:10:00'),
    (9,  'Card',   3199.20, '2024-09-09 09:05:00'),  
    (10, 'COD',    1947.00, '2024-09-10 16:10:00'),
    (11, 'UPI',    1060.30, '2024-09-11 14:05:00');  


SELECT
    o.order_id,
    c.name                                AS customer_name,
    o.status,
    o.order_date,
    COALESCE(cp.code, 'No Coupon')        AS coupon_used,
    COALESCE(cp.discount_pct, 0)          AS discount_pct
FROM Orders o
JOIN Customer c         ON o.customer_id = c.customer_id
LEFT JOIN Coupon cp     ON o.coupon_id   = cp.coupon_id
ORDER BY o.order_date DESC;

SELECT
    o.order_id,
    cu.name                                       AS customer_name,
    p.name                                        AS product_name,
    cat.name                                      AS category,
    oi.quantity,
    oi.price_at_purchase,
    (oi.quantity * oi.price_at_purchase)          AS line_total
FROM Order_Item oi
JOIN Orders o     ON oi.order_id   = o.order_id
JOIN Customer cu  ON o.customer_id = cu.customer_id
JOIN Product p    ON oi.product_id = p.product_id
JOIN Category cat ON p.category_id = cat.category_id
ORDER BY o.order_id, line_total DESC;

SELECT
    o.order_id,
    c.name           AS customer_name,
    o.status,
    COUNT(py.payment_id) AS payment_count,
    SUM(py.amount)   AS total_paid
FROM Orders o
JOIN Customer c ON o.customer_id = c.customer_id
JOIN Payment py ON o.order_id    = py.order_id
GROUP BY o.order_id, c.name, o.status
ORDER BY total_paid DESC;

SELECT
    cat.name          AS category,
    p.product_id,
    p.name            AS product_name,
    p.current_price
FROM Product p
JOIN Category cat ON p.category_id = cat.category_id
ORDER BY cat.name, p.current_price;

SELECT
    p.product_id,
    p.name                AS product_name,
    cat.name              AS category,
    SUM(oi.quantity)      AS total_units_sold,
    SUM(oi.quantity * oi.price_at_purchase) AS total_revenue
FROM Order_Item oi
JOIN Product p    ON oi.product_id  = p.product_id
JOIN Category cat ON p.category_id  = cat.category_id
GROUP BY p.product_id, p.name, cat.name
ORDER BY total_units_sold DESC;

SELECT
    o.order_id,
    c.name        AS customer_name,
    o.order_date,
    SUM(py.amount) AS amount_paid
FROM Orders o
JOIN Customer c ON o.customer_id = c.customer_id
JOIN Payment py ON o.order_id    = py.order_id
WHERE o.status = 'Delivered'
GROUP BY o.order_id, c.name, o.order_date
ORDER BY o.order_date;

SELECT
    cat.name                                        AS category,
    COUNT(DISTINCT oi.item_id)                      AS line_items_sold,
    SUM(oi.quantity)                                AS total_units,
    ROUND(SUM(oi.quantity * oi.price_at_purchase),2) AS total_revenue
FROM Order_Item oi
JOIN Product p    ON oi.product_id = p.product_id
JOIN Category cat ON p.category_id = cat.category_id
GROUP BY cat.category_id, cat.name
ORDER BY total_revenue DESC;

SELECT
    c.customer_id,
    c.name          AS customer_name,
    cp.code         AS coupon_used,
    cp.discount_pct AS discount_percent,
    o.order_id,
    o.status
FROM Orders o
JOIN Customer c ON o.customer_id = c.customer_id
JOIN Coupon cp  ON o.coupon_id   = cp.coupon_id  
ORDER BY cp.discount_pct DESC, c.name;
