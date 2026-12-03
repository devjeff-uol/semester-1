-- question 2: how many menu items does each restaurants offer?
-- SELECT restaurant_id, COUNT(*) FROM menu_items GROUP BY restaurant_id;

-- question 3: average menu item price at each restaurants
-- SELECT restaurant_id, ROUND(AVG(price), 2) AS avg_price FROM menu_items GROUP BY restaurant_id;

-- question 4: which restaurant offers the most menu items?
-- SELECT restaurant_id, COUNT(*) FROM menu_items GROUP BY restaurant_id;

SELECT restaurant_id, ROUND(AVG(price), 2) AS avg_price
FROM menu_items
WHERE is_vegetarian = 1
GROUP BY restaurant_id
HAVING COUNT(*) >= 3
ORDER BY avg_price DESC
LIMIT 5;