-- To un-comment the later tasks remove /* and */.

-- 1
-- SELECT r.restaurant_id, r.name
-- FROM orders o
-- JOIN restaurants r
--   ON o.restaurant_id = r.restaurant_id;


-- 2
-- SELECT o.order_id, d.name
-- FROM orders o
-- JOIN drivers d
--   ON o.driver_id = d.driver_id;

-- 3
-- SELECT COUNT(o.order_id)
-- FROM orders o
-- JOIN customers c
--   ON o.customer_id = c.customer_id

-- 4
-- get all orders with their menu item names and restaurant names
-- SELECT o.order_id, m.name, r.name
-- FROM orders o
-- JOIN order_items oi
--   ON o.order_id = oi.order_id
-- JOIN menu_items m
--   ON oi.item_id = m.item_id
-- JOIN restaurants r
--   ON r.restaurant_id = o.restaurant_id;

-- 5
-- SELECT r.name, COUNT(*)
-- FROM orders o
-- JOIN restaurants r
--   ON o.restaurant_id = r.restaurant_id;

