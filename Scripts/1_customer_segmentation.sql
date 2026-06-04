WITH customer_ltv AS (
    SELECT 
        s.customer_id,
        c.age,
        c.gender,
        c.loyalty_member,
        SUM(s.revenue) AS total_revenue_ltv,
        SUM(s.profit) AS total_profit_contributed
    FROM 
        sales s
    JOIN 
        customers c ON s.customer_id = c.customer_id
    GROUP BY 
        s.customer_id, c.age, c.gender, c.loyalty_member
), customer_percentiles AS (
    SELECT
        PERCENTILE_CONT(0.25) WITHIN GROUP (ORDER BY total_revenue_ltv) AS ltv_25th_percentile,
        PERCENTILE_CONT(0.75) WITHIN GROUP (ORDER BY total_revenue_ltv) AS ltv_75th_percentile
    FROM
        customer_ltv 
), segmented_customers AS (
    SELECT 
         c.*,
         CASE 
            WHEN c.total_revenue_ltv < cp.ltv_25th_percentile THEN '1 - Low-Value'
            WHEN c.total_revenue_ltv <= cp.ltv_75th_percentile THEN '2 - Mid-Value'
            ELSE '3 - High-Value (VIP)'
         END AS customer_segment
    FROM 
        customer_ltv c,
        customer_percentiles cp
)
SELECT 
    sc.customer_segment AS business_segment,
    COUNT(sc.customer_id) AS total_customer_count,
    ROUND(SUM(sc.total_revenue_ltv), 2) AS aggregate_revenue,
    ROUND(SUM(sc.total_profit_contributed), 2) AS aggregate_profit,
    ROUND(AVG(sc.total_revenue_ltv), 2) AS avg_lifetime_value,
    ROUND(AVG(sc.age), 1) AS average_age,
    SUM(sc.loyalty_member) AS loyalty_program_subscribers
FROM 
    segmented_customers sc
GROUP BY 
    sc.customer_segment 
ORDER BY 
    sc.customer_segment DESC;