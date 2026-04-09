-- Q1: Revenue by channel
SELECT sales_channel, SUM(amount) AS revenue
FROM clinic_sales
GROUP BY sales_channel;

-- Q2: Total Revenue per month
SELECT MONTH(sale_date) AS month,
       SUM(amount) AS revenue
FROM clinic_sales
GROUP BY month;

-- Q3: Profit/Loss
SELECT 
    MONTH(c.sale_date) AS month,
    SUM(c.amount) AS revenue,
    SUM(e.amount) AS expense,
    SUM(c.amount) - SUM(e.amount) AS profit
FROM clinic_sales c
JOIN expenses e ON MONTH(c.sale_date) = MONTH(e.expense_date)
GROUP BY month;