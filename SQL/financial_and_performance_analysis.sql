-- Financial and Performance Analysis:

-- What percentage of total expenses comes from commission vs meal price?


-- Which restaurants generate the highest income based on their income percentage and value?
SELECT 
    r.id,
    r.restaurant_name,
    r.income_persentage,
    ROUND(SUM(m.price), 2) AS total_sales_before_percentage,
    ROUND(SUM(m.price) * r.income_persentage, 2) AS actual_income,
    COUNT(DISTINCT o.id) AS total_orders
FROM
    restaurants r
        JOIN
    meals m ON r.id = m.restaurant_id
        JOIN
    order_details od ON m.id = od.meal_id
        JOIN
    orders o ON od.order_id = o.id
GROUP BY r.id , r.restaurant_name , r.income_persentage
ORDER BY actual_income DESC;

-- What is the correlation between members’ monthly budget and their actual spending?


-- Which cities generate the most commission revenue?
SELECT 
    city, ROUND(SUM(commission), 2) AS total_commission
FROM
    monthly_member_totals
GROUP BY city
ORDER BY total_commission DESC;

-- Which restaurants have the best average order value?
WITH restaurant_orders AS (
SELECT 
    r.id AS restaurant_id,
    r.restaurant_name,
    ROUND(SUM(m.price) / COUNT(DISTINCT o.id), 2) AS avg_order_value
FROM
    restaurants r
        JOIN
    orders o ON r.id = o.restaurant_id
		JOIN
    order_details od ON o.id = od.order_id
		JOIN
    meals m ON od.meal_id = m.id
GROUP BY r.id , r.restaurant_name
)
SELECT * FROM restaurant_orders
ORDER BY avg_order_value DESC;