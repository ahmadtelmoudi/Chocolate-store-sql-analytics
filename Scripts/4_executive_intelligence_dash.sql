WITH monthly_financial_summary AS (
    SELECT 
        TO_CHAR(order_date, 'YYYY-MM') AS financial_month,
        SUM(quantity) AS total_units_sold,
        ROUND(SUM(revenue), 2) AS monthly_revenue,
        ROUND(SUM(cost), 2) AS monthly_cost,
        ROUND(SUM(profit), 2) AS monthly_profit
    FROM 
        sales
    GROUP BY 
        TO_CHAR(order_date, 'YYYY-MM')
), time_series_analytics AS (
    SELECT 
        financial_month,
        total_units_sold,
        monthly_revenue,
        monthly_profit,
        ROUND(
            ((monthly_revenue - LAG(monthly_revenue) OVER (ORDER BY financial_month)) / 
            NULLIF(LAG(monthly_revenue) OVER (ORDER BY financial_month), 0)) * 100, 
            2
        ) AS month_revenue_growth_rate,
        ROUND(
            AVG(monthly_revenue) OVER (
                ORDER BY financial_month 
                ROWS BETWEEN 2 PRECEDING AND CURRENT ROW
            ), 
            2
        ) AS moving_avg_revenue,
        ROUND(
            SUM(monthly_profit) OVER (
                PARTITION BY LEFT(financial_month, 4) 
                ORDER BY financial_month
            ), 
            2
        ) AS ytd_total_profit
    FROM 
        monthly_financial_summary
)
SELECT 
    financial_month,
    total_units_sold,
    monthly_revenue,
    monthly_profit,
    month_revenue_growth_rate,
    moving_avg_revenue,
    ytd_total_profit
FROM 
    time_series_analytics
ORDER BY 
    financial_month ASC;