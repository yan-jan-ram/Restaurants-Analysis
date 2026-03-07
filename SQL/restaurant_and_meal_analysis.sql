-- Restaurant & Meal Analysis:

-- Which restaurant type generates the highest revenue?
SELECT 
    rt.restaurant_type,
    ROUND(SUM(o.total_order) / 1000000, 2) AS highest_total_revenue_in_million_Euros
FROM
    orders o
        JOIN
    restaurants r ON o.restaurant_id = r.id
        JOIN
    restaurant_types rt ON r.restaurant_type_id = rt.id
GROUP BY rt.restaurant_type
ORDER BY highest_total_revenue_in_million_Euros DESC
LIMIT 1;

-- Which city has the highest number of restaurants?
SELECT 
    c.city, COUNT(r.id) AS highest_restaurants_count
FROM
    restaurants r
        JOIN
    cities c ON r.city_id = c.id
GROUP BY c.city
ORDER BY highest_restaurants_count DESC
LIMIT 1;

-- Which meal type is the most popular?
SELECT 
    mt.meal_type, COUNT(od.id) AS total_orders
FROM
    order_details od
        JOIN
    meals m ON od.meal_id = m.id
        JOIN
    meal_types mt ON m.meal_type_id = mt.id
GROUP BY mt.meal_type
ORDER BY total_orders DESC
LIMIT 1;

-- What is the average price of meals by serve type (e.g., dine-in vs takeaway)?
SELECT 
    st.serve_type,
    ROUND(AVG(m.price), 2) AS average_price_per_meal
FROM
    meals m
        JOIN
    serve_types st ON m.serve_type_id = st.id
GROUP BY st.serve_type;

-- Which are the top 10 best-selling meals across all restaurants?
SELECT 
    m.meal_name, COUNT(od.id) AS order_count
FROM
    order_details od
        JOIN
    meals m ON od.meal_id = m.id
GROUP BY m.meal_name
ORDER BY order_count DESC
LIMIT 10;