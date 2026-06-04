WITH customer_daily_summary AS (
    SELECT 
        s.customer_id,
        s.order_date,
        c.age,
        c.gender,
        c.loyalty_member,
        SUM(s.revenue) AS daily_revenue,
        COUNT(s.order_id) AS daily_order_count
    FROM 
        sales s
    LEFT JOIN 
        customers c ON s.customer_id = c.customer_id
    GROUP BY 
        s.customer_id, s.order_date, c.age, c.gender, c.loyalty_member
), customer_cohort_birth AS (
    SELECT 
        customer_id,
        order_date,
        daily_revenue,
        daily_order_count,
        age,
        gender,
        loyalty_member,
        MIN(order_date) OVER (PARTITION BY customer_id) AS first_purchase_date
    FROM 
        customer_daily_summary
), cohort_periods AS (
    SELECT 
        customer_id,
        age,
        gender,
        loyalty_member,
        daily_revenue,
        daily_order_count,
        TO_CHAR(first_purchase_date, 'YYYY-MM') AS cohort_month,
        TO_CHAR(order_date, 'YYYY-MM') AS activity_month,
        (EXTRACT(YEAR FROM order_date) - EXTRACT(YEAR FROM first_purchase_date)) * 12 +
        (EXTRACT(MONTH FROM order_date) - EXTRACT(MONTH FROM first_purchase_date)) AS cohort_index
    FROM 
        customer_cohort_birth
), cohort_sizes AS (
    SELECT 
        cohort_month,
        COUNT(DISTINCT customer_id) AS initial_cohort_size
    FROM 
        cohort_periods
    GROUP BY 
        cohort_month
), cohort_final_metrics AS (
    SELECT 
        cp.cohort_month,
        cp.cohort_index,
        cs.initial_cohort_size,
        COUNT(DISTINCT cp.customer_id) AS active_customers,
        ROUND(SUM(cp.daily_revenue), 2) AS cohort_revenue,
        SUM(cp.daily_order_count) AS cohort_orders,
        ROUND(AVG(cp.age), 1) AS avg_cohort_age
    FROM 
        cohort_periods cp
    JOIN 
        cohort_sizes cs ON cp.cohort_month = cs.cohort_month
    GROUP BY 
        cp.cohort_month, cp.cohort_index, cs.initial_cohort_size
)
SELECT 
    cfm.cohort_month,
    cfm.initial_cohort_size,
    cfm.cohort_index AS months_elapsed,
    cfm.active_customers,
    ROUND((cfm.active_customers::NUMERIC / cfm.initial_cohort_size::NUMERIC) * 100, 2) AS retention_rate_percentage,
    cfm.cohort_revenue AS revenue_generated,
    cfm.cohort_orders AS orders_placed,
    ROUND((cfm.cohort_revenue / cfm.active_customers), 2) AS avg_revenue_per_active_user,
    cfm.avg_cohort_age
FROM 
    cohort_final_metrics cfm
ORDER BY 
    cfm.cohort_month ASC, 
    cfm.cohort_index ASC;