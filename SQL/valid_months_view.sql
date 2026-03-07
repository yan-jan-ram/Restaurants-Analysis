CREATE VIEW valid_months AS
SELECT 
    YEAR(date)  AS yr,
    MONTH(date) AS mn,
    COUNT(DISTINCT DAY(date)) AS active_days
FROM orders
GROUP BY YEAR(date), MONTH(date)
HAVING COUNT(DISTINCT DAY(date)) >= 20;

select * from valid_months;