-- Order Analysis:

-- Which day of the week and hour of the day are peak order times?
WITH day_orders AS (
SELECT 
    DAYNAME(date) AS day_name,
    COUNT(id) AS total_orders
FROM
    orders
GROUP BY day_name
ORDER BY total_orders DESC
LIMIT 1
),
hour_orders AS (
SELECT 
    hour(hour) AS hr,
    COUNT(id) AS total_orders
FROM
    orders
GROUP BY hr
ORDER BY total_orders DESC
LIMIT 1
)
SELECT 
	d.day_name AS peak_day,
    d.total_orders AS peak_day_orders,
    h.hr AS peak_hour,
    h.total_orders AS peak_hour_orders
FROM day_orders d cross join hour_orders h;

-- Which members place the highest number of orders per month?
WITH monthly_orders AS (
SELECT 
    o.member_id,
    m.first_name,
    m.surname,
    month(o.date) as order_month_num,
    MONTHNAME(o.date) AS order_month,
    COUNT(o.id) AS total_orders,
    RANK() OVER (PARTITION BY monthname(o.date) ORDER BY count(o.id) DESC) AS rank_in_month
FROM
    orders o
        JOIN
    members m ON o.member_id = m.id
GROUP BY o.member_id , m.first_name , m.surname, order_month, order_month_num
)
SELECT *
	FROM monthly_orders
	WHERE rank_in_month = 1
    ORDER BY order_month_num;

-- What is the average number of meals per order?
WITH order_meal_count AS (
SELECT 
    od.order_id, COUNT(od.meal_id) AS meal_count
FROM
    order_details od
GROUP BY od.order_id
)
SELECT ROUND(AVG(meal_count), 2) AS avg_meal_count FROM order_meal_count;

-- Which restaurant has the highest repeat customers?
SELECT 
    r.restaurant_name,
    COUNT(DISTINCT sub.member_id) AS repeated_customers
FROM (
    SELECT 
        o.restaurant_id,
        o.member_id
    FROM orders o
    GROUP BY o.restaurant_id, o.member_id
    HAVING COUNT(*) > 1
) AS sub
JOIN restaurants r ON r.id = sub.restaurant_id
GROUP BY r.restaurant_name
ORDER BY repeated_customers DESC
LIMIT 10;

-- How does order volume vary across months and seasons?
WITH orders_vol AS (
SELECT
	YEAR(date) AS year_,
    CONCAT("Q", QUARTER(date)) AS quarter_,
    MONTH(date) as month_num,
    MONTHNAME(date) AS month_name,
    COUNT(id) AS order_volume
FROM
    orders
GROUP BY year_, quarter_, month_num, month_name
ORDER BY year_, quarter_ , month_num
)
SELECT year_, quarter_, month_name, order_volume FROM orders_vol;