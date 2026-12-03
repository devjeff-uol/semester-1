SELECT COUNT(*) FROM restaurants;
SELECT MAX(price) AS max_price FROM menu_items;
SELECT MIN(price) AS min_price FROM menu_items;
SELECT COUNT(*), COUNT(phone) FROM customers;