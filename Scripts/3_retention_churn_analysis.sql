WITH customer_purchase_history AS (
    SELECT 
        customer_id,
        order_date,
        ROW_NUMBER() OVER (PARTITION BY customer_id ORDER BY order_date DESC) AS transaction_recency_rank,
        MIN(order_date) OVER (PARTITION BY customer_id) AS first_purchase_date,
        TO_CHAR(MIN(order_date) OVER (PARTITION BY customer_id), 'YYYY') AS cohort_year
    FROM
        sales
), customer_status_classification AS (
    SELECT
        customer_id,
        cohort_year,
        order_date AS last_purchase_date,
        CASE 
            WHEN order_date < (SELECT MAX(order_date) FROM sales) - INTERVAL '6 months' THEN 'Churned'
            ELSE 'Active'
        END AS customer_lifecycle_status
    FROM 
        customer_purchase_history 
    WHERE 
        transaction_recency_rank = 1
        AND first_purchase_date < (SELECT MAX(order_date) FROM sales) - INTERVAL '6 months'
)
SELECT 
    cohort_year,
    customer_lifecycle_status,
    COUNT(customer_id) AS customer_segment_count,
    SUM(COUNT(customer_id)) OVER (PARTITION BY cohort_year) AS total_cohort_customer_count,
    ROUND(
        (COUNT(customer_id)::NUMERIC / SUM(COUNT(customer_id)) OVER (PARTITION BY cohort_year)::NUMERIC) * 100, 
        2
    ) AS cohort_status_percentage
FROM  
    customer_status_classification 
GROUP BY 
    cohort_year,
    customer_lifecycle_status
ORDER BY 
    cohort_year ASC,
    customer_lifecycle_status DESC;