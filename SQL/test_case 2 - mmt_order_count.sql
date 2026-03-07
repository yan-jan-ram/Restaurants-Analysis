WITH raw_orders AS (
    SELECT 
        o.member_id,
        m.first_name,
        m.surname,
        YEAR(o.date) AS year_,
        MONTH(o.date) AS month_,
        COUNT(o.id) AS raw_order_count
    FROM orders o
    JOIN members m ON o.member_id = m.id
    GROUP BY o.member_id, m.first_name, m.surname, YEAR(o.date), MONTH(o.date)
),
agg_totals AS (
    SELECT 
        member_id,
        first_name,
        surname,
        year,
        month,
        SUM(order_count) AS reported_order_count
    FROM monthly_member_totals
    GROUP BY member_id, first_name, surname, year, month
)
SELECT 
    r.member_id,
    r.first_name,
    r.surname,
    r.year_,
    r.month_,
    r.raw_order_count,
    a.reported_order_count,
    (r.raw_order_count - COALESCE(a.reported_order_count,0)) AS diff
FROM raw_orders r
LEFT JOIN agg_totals a 
    ON r.member_id = a.member_id
   AND r.year_ = a.year
   AND r.month_ = a.month
ORDER BY ABS(r.raw_order_count - COALESCE(a.reported_order_count,0)) DESC;