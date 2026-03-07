SELECT 
    mmt.member_id,
    mmt.first_name,
    mmt.surname,
    mmt.monthly_budget AS monthly_budget_table,
    mmt.total_expense AS total_expense_table,
    mmt.commission AS commission_table,
    mmt.balance AS balance_table,

    -- From raw data
    ROUND(SUM(me.price), 2) AS total_expense_calc,
    ROUND(SUM(me.price) * 0.07425, 5) AS commission_calc,  -- Example: 7.425% commission
    ROUND(m.monthly_budget - SUM(me.price), 2) AS balance_excl_comm,
    ROUND(m.monthly_budget - (SUM(me.price) + (SUM(me.price) * 0.07425)), 2) AS balance_incl_comm

FROM monthly_member_totals mmt
JOIN members m 
    ON mmt.member_id = m.id
JOIN orders o 
    ON o.member_id = m.id
    AND mmt.year = YEAR(o.date)
    AND mmt.month = MONTH(o.date)
JOIN order_details od 
    ON o.id = od.order_id
JOIN meals me 
    ON od.meal_id = me.id

WHERE mmt.member_id = 47
  AND mmt.year = 2020
  AND mmt.month = 1

GROUP BY 
    mmt.member_id,
    mmt.first_name,
    mmt.surname,
    mmt.monthly_budget,
    mmt.total_expense,
    mmt.commission,
    mmt.balance,
    m.monthly_budget;
