-- Overall business performance
SELECT ROUND(SUM(Sales),2) AS total_sales,
       ROUND(SUM(Profit),2) AS total_profit,
       ROUND(SUM(Profit)/SUM(Sales)*100,2) AS margin_pct,
       COUNT(DISTINCT `Order ID`) AS total_orders,
       ROUND(SUM(Sales)/COUNT(DISTINCT `Order ID`),2) AS avg_order_value
FROM superstore;


-- Sales trend
SELECT YEAR(`Order Date`) AS order_year,
       SUM(Sales) AS sales,
       SUM(Profit) AS profit,
       ROUND((SUM(Sales) / LAG(SUM(Sales)) OVER (ORDER BY YEAR(`Order Date`)) - 1)*100, 2) AS growth_pct
FROM superstore
GROUP BY YEAR(`Order Date`)
ORDER BY order_year;


-- Product profitability
SELECT Category, `Sub-Category`,
       SUM(Sales) AS sales,
       SUM(Profit) AS profit,
       ROUND(SUM(Profit)/SUM(Sales)*100,2) AS margin_pct
FROM superstore
GROUP BY Category, `Sub-Category`
ORDER BY profit;


-- Discount impact
SELECT Discount,
       COUNT(*) AS total_rows,
       SUM(Sales) AS sales,
       SUM(Profit) AS profit,
       ROUND(AVG(Profit),2) AS avg_profit
FROM superstore
GROUP BY Discount
ORDER BY Discount;


-- Regional performance
SELECT Region, State,
       SUM(Sales) AS sales,
       SUM(Profit) AS profit,
       ROUND(AVG(Discount)*100,1) AS avg_discount_pct
FROM superstore
GROUP BY Region, State
ORDER BY profit;


-- Customer analysis
SELECT `Customer ID`, `Customer Name`,
       DATEDIFF((SELECT MAX(`Order Date`) FROM superstore), MAX(`Order Date`)) AS recency_days,
       COUNT(DISTINCT `Order ID`) AS frequency,
       SUM(Sales) AS monetary
FROM superstore
GROUP BY `Customer ID`, `Customer Name`
ORDER BY monetary DESC;


-- Shipping performance
SELECT `Ship Mode`,
       COUNT(DISTINCT `Order ID`) AS total_orders,
       ROUND(AVG(DATEDIFF(`Ship Date`, `Order Date`)),1) AS avg_shipping_days
FROM superstore
GROUP BY `Ship Mode`
ORDER BY avg_shipping_days;