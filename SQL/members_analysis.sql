-- Member Analysis:

-- Which city has the highest number of registered members?
SELECT 
    c.city, COUNT(mb.id) AS highest_registered_member_count
FROM
    members mb
        JOIN
    cities c ON  mb.city_id = c.id
GROUP BY c.city
ORDER BY highest_registered_member_count DESC
LIMIT 1;

-- What is the average monthly budget of members by city?
SELECT 
    c.city,
    ROUND(AVG(mb.monthly_budget), 2) AS average_monthly_budget
FROM
    members mb
        JOIN
    cities c ON mb.city_id = c.id
GROUP BY c.city;

-- Which members exceed their monthly budget, and by how much?
SELECT 
    member_id,
    first_name,
    surname,
    year,
    month,
    monthly_budget,
    total_expense,
    (total_expense - monthly_budget) AS over_budget_amount
FROM
    monthly_member_totals
WHERE
    total_expense > monthly_budget
ORDER BY over_budget_amount DESC;

-- What is the gender distribution of members across different cities?
SELECT 
    c.city, mb.sex, COUNT(mb.id) AS member_count
FROM
    members mb
        JOIN
    cities c ON mb.city_id = c.id
GROUP BY c.city , mb.sex;

-- Which members have the highest total expenses over the year top 3 or top 5?
WITH expenses AS (
SELECT 
    member_id,
    first_name,
    surname,
    SUM(total_expense) AS overall_expenses,
    SUM(order_count) as total_orders,
    DENSE_RANK() OVER (ORDER BY SUM(total_expense) DESC, SUM(order_count) DESC) AS expense_rank
FROM
    monthly_member_totals
GROUP BY member_id , first_name , surname
)
SELECT * FROM expenses
WHERE expense_rank <= 5
ORDER BY expense_rank, overall_expenses DESC, total_orders DESC;