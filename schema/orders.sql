CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    order_date DATE,
    customer_id INT,
    sku_id INT,
    quantity INT,
    amount NUMERIC(10, 2)
);
