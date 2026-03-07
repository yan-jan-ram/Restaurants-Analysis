-- Member Behaviour & Retention

-- What is the retention rate of members month over month?
WITH monthly_active_members AS (
    SELECT 
        YEAR(o.date) AS order_year,
        MONTH(o.date) AS order_month,
        MONTHNAME(o.date) AS month_name,
        o.member_id
    FROM orders o
    GROUP BY YEAR(o.date), MONTH(o.date), MONTHNAME(o.date), o.member_id
),
retention_details AS (
    SELECT 
        a.order_year,
        a.order_month,
        a.month_name,
        COUNT(DISTINCT a.member_id) AS active_members,
        COUNT(DISTINCT CASE WHEN b.member_id IS NOT NULL THEN a.member_id END) AS retained_members
    FROM monthly_active_members a
    LEFT JOIN monthly_active_members b 
           ON b.member_id = a.member_id
          AND (b.order_year = CASE WHEN a.order_month = 12 THEN a.order_year + 1 ELSE a.order_year END)
          AND (b.order_month = CASE WHEN a.order_month = 12 THEN 1 ELSE a.order_month + 1 END)
    JOIN valid_months vm
         ON a.order_year  = vm.yr
        AND a.order_month = vm.mn
    GROUP BY a.order_year, a.order_month, a.month_name
)
SELECT 
    order_year,
    month_name,
    active_members,
    retained_members,
    ROUND(100 * retained_members / NULLIF(active_members, 0), 2) AS retention_rate_pct
FROM retention_details
ORDER BY order_year, order_month;

-- Which members have never placed an order despite having a monthly budget?
SELECT 
    m.id,
    CONCAT(m.first_name, ' ', m.surname) AS member_name,
    m.monthly_budget
FROM
    members m
        LEFT JOIN
    orders o ON m.id = o.member_id
WHERE
    m.monthly_budget > 0 AND o.id IS NULL;

-- How many members order from more than one restaurant type in a month?
WITH num_of_members AS (
    SELECT 
        YEAR(o.date)  AS order_year,
        MONTH(o.date) AS order_month,
        MONTHNAME(o.date) AS month_name,
        o.member_id,
        COUNT(DISTINCT rt.id) AS restaurant_types_in_month
    FROM orders o
    JOIN restaurants r       ON o.restaurant_id = r.id
    JOIN restaurant_types rt ON r.restaurant_type_id = rt.id
    GROUP BY YEAR(o.date), MONTH(o.date), MONTHNAME(o.date), o.member_id
)
SELECT 
    nm.order_year,
    nm.month_name,
    COUNT(DISTINCT nm.member_id) AS members_with_multiple_types
FROM num_of_members nm
JOIN valid_months vm 
  ON nm.order_year  = vm.yr 
 AND nm.order_month = vm.mn
WHERE nm.restaurant_types_in_month > 1
GROUP BY nm.order_year, nm.month_name
ORDER BY nm.order_year, MIN(nm.order_month);

WITH member_month_types AS (
  SELECT
      YEAR(o.date)  AS yr,
      MONTH(o.date) AS mn,
      LEFT(MONTHNAME(o.date), 3) AS month_,
      o.member_id,
      COUNT(DISTINCT rt.id) AS types_in_month,
      COUNT(o.id) AS orders_in_month
  FROM orders o
  JOIN restaurants r  ON r.id  = o.restaurant_id
  JOIN restaurant_types rt ON rt.id = r.restaurant_type_id
  GROUP BY YEAR(o.date), MONTH(o.date), LEFT(MONTHNAME(o.date), 3), o.member_id
)
SELECT 
    mmt.yr,
    mmt.month_,
    mmt.member_id,
    mmt.types_in_month,
    mmt.orders_in_month
FROM member_month_types mmt
JOIN valid_months vm
  ON mmt.yr = vm.yr
 AND mmt.mn = vm.mn
WHERE mmt.types_in_month > 1
ORDER BY mmt.yr, mmt.mn, mmt.member_id;

WITH member_month_restaurants AS (
    SELECT 
        YEAR(o.date)  AS yr,
        MONTH(o.date) AS mn,
        MONTHNAME(o.date) AS month_name,
        o.member_id,
        COUNT(DISTINCT r.id) AS restaurants_visited
    FROM orders o
    JOIN restaurants r ON o.restaurant_id = r.id
    GROUP BY YEAR(o.date), MONTH(o.date), MONTHNAME(o.date), o.member_id
),
member_counts AS (
    SELECT 
        m.yr,
        m.mn,
        m.month_name,
        m.restaurants_visited,
        COUNT(DISTINCT m.member_id) AS members_count
    FROM member_month_restaurants m
    JOIN valid_months vm 
      ON m.yr = vm.yr 
     AND m.mn = vm.mn
    GROUP BY m.yr, m.mn, m.month_name, m.restaurants_visited
),
total_per_month AS (
    SELECT 
        yr,
        mn,
        SUM(members_count) AS total_members
    FROM member_counts
    GROUP BY yr, mn
)
SELECT 
    c.yr,
    c.month_name,
    c.restaurants_visited,
    c.members_count,
    ROUND(100.0 * c.members_count / t.total_members, 2) AS pct_of_members
FROM member_counts c
JOIN total_per_month t 
  ON c.yr = t.yr 
 AND c.mn = t.mn
ORDER BY c.yr, c.mn, c.restaurants_visited DESC;

-- What is the churn rate by city? (members inactive for multiple months)
-- Build monthly member activity
WITH m_activity AS (
  SELECT
      m.id AS member_id, c.city,
      YEAR(o.date)  AS yr,
      MONTH(o.date) AS mn
  FROM members m
  JOIN cities c ON c.id = m.city_id
  LEFT JOIN orders o ON o.member_id = m.id
  GROUP BY m.id, c.city, YEAR(o.date), MONTH(o.date)
),
calendar AS (
  SELECT DISTINCT YEAR(o.date) AS yr, MONTH(o.date) AS mn
  FROM orders o
),
grid AS (
  SELECT a.member_id, a.city, cal.yr, cal.mn
  FROM (SELECT DISTINCT member_id, city FROM m_activity) a
  CROSS JOIN calendar cal
),
flagged AS (
  SELECT
    g.city, g.member_id, g.yr, g.mn,
    MAX(CASE WHEN ma.yr = g.yr AND ma.mn = g.mn THEN 1 ELSE 0 END) AS active_flag
  FROM grid g
  LEFT JOIN m_activity ma
    ON ma.member_id = g.member_id AND ma.city = g.city AND ma.yr = g.yr AND ma.mn = g.mn
  GROUP BY g.city, g.member_id, g.yr, g.mn
),
churned AS (
  SELECT
    city, yr, mn, member_id,
    active_flag,
    CASE
      WHEN active_flag = 0
       AND COALESCE(LAG(active_flag,1) OVER (PARTITION BY member_id ORDER BY yr, mn),0) = 0
       AND COALESCE(LAG(active_flag,2) OVER (PARTITION BY member_id ORDER BY yr, mn),0) = 0
      THEN 1 ELSE 0
    END AS churn_flag
  FROM flagged
)
SELECT
  city, yr, mn,
  SUM(churn_flag)                                   AS churned_members,
  COUNT(DISTINCT member_id)                          AS members_in_city,
  ROUND(100.0 * SUM(churn_flag) /
        NULLIF(COUNT(DISTINCT member_id),0), 2)      AS churn_rate_pct
FROM churned
GROUP BY city, yr, mn
ORDER BY yr, mn, city;

-- Which members frequently order hot meals vs cold meals?
WITH member_hotcold AS (
  SELECT
      o.member_id,
      me.hot_cold,
      COUNT(*) AS cnt
  FROM orders o
  JOIN order_details od ON od.order_id = o.id
  JOIN meals me ON me.id = od.meal_id
  GROUP BY o.member_id, me.hot_cold
),
ranked AS (
  SELECT
    member_id, hot_cold, cnt,
    ROW_NUMBER() OVER (PARTITION BY member_id ORDER BY cnt DESC) AS rn
  FROM member_hotcold
)
SELECT member_id,
       hot_cold AS preferred_temp,
       cnt      AS orders_count
FROM ranked
WHERE rn = 1
ORDER BY orders_count DESC;