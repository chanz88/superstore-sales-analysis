USE superstore_db

-- Check the table (10 rows)
SELECT *
FROM superstore
LIMIT 10;

-- See total rows
SELECT COUNT(*)
FROM superstore;

-- Check every column and it's data type
DESCRIBE superstore;

-- Number of unique customers, orders, and products
SELECT
    COUNT(DISTINCT `Customer ID`) AS unique_customers,
    COUNT(DISTINCT `Order ID`) AS unique_orders,
    COUNT(DISTINCT `Product ID`) AS unique_products
FROM superstore;

-- Number of unique product categories
SELECT
    COUNT(DISTINCT Category) AS unique_categories,
    COUNT(DISTINCT `Sub-Category`) AS unique_subcategories
FROM superstore;

-- Explore transactions by product category
SELECT
    Category,
    COUNT(*) AS total_transactions
FROM superstore
GROUP BY Category
ORDER BY total_transactions DESC;

-- Explore transactions by region
SELECT
    Region,
    COUNT(*) AS total_transactions
FROM superstore
GROUP BY Region
ORDER BY total_transactions DESC;

-- Explore transactions by shipping mode
SELECT
    `Ship Mode`,
    COUNT(*) AS total_transactions
FROM superstore
GROUP BY `Ship Mode`
ORDER BY total_transactions DESC;

-- Explore date range and numerical statistics
SELECT
    MIN(STR_TO_DATE(`Order Date`, '%m/%d/%Y')) AS earliest_order,
    MAX(STR_TO_DATE(`Order Date`, '%m/%d/%Y')) AS latest_order,
    MIN(Sales) AS minimum_sales,
    MAX(Sales) AS maximum_sales,
    AVG(Sales) AS average_sales,
    MIN(Profit) AS minimum_profit,
    MAX(Profit) AS maximum_profit,
    AVG(Profit) AS average_profit
FROM superstore;

-- Check NULL Values in Each Column
SELECT
    COUNT(*) AS total_rows,
    SUM(CASE WHEN `Row ID` IS NULL THEN 1 ELSE 0 END) AS row_id_null,
    SUM(CASE WHEN `Order ID` IS NULL THEN 1 ELSE 0 END) AS order_id_null,
    SUM(CASE WHEN `Order Date` IS NULL THEN 1 ELSE 0 END) AS order_date_null,
    SUM(CASE WHEN `Ship Date` IS NULL THEN 1 ELSE 0 END) AS ship_date_null,
    SUM(CASE WHEN `Ship Mode` IS NULL THEN 1 ELSE 0 END) AS ship_mode_null,
    SUM(CASE WHEN `Customer ID` IS NULL THEN 1 ELSE 0 END) AS customer_id_null,
    SUM(CASE WHEN `Customer Name` IS NULL THEN 1 ELSE 0 END) AS customer_name_null,
    SUM(CASE WHEN Segment IS NULL THEN 1 ELSE 0 END) AS segment_null,
    SUM(CASE WHEN Country IS NULL THEN 1 ELSE 0 END) AS country_null,
    SUM(CASE WHEN City IS NULL THEN 1 ELSE 0 END) AS city_null,
    SUM(CASE WHEN State IS NULL THEN 1 ELSE 0 END) AS state_null,
    SUM(CASE WHEN `Postal Code` IS NULL THEN 1 ELSE 0 END) AS postal_code_null,
    SUM(CASE WHEN Region IS NULL THEN 1 ELSE 0 END) AS region_null,
    SUM(CASE WHEN `Product ID` IS NULL THEN 1 ELSE 0 END) AS product_id_null,
    SUM(CASE WHEN Category IS NULL THEN 1 ELSE 0 END) AS category_null,
    SUM(CASE WHEN `Sub-Category` IS NULL THEN 1 ELSE 0 END) AS sub_category_null,
    SUM(CASE WHEN `Product Name` IS NULL THEN 1 ELSE 0 END) AS product_name_null,
    SUM(CASE WHEN Sales IS NULL THEN 1 ELSE 0 END) AS sales_null,
    SUM(CASE WHEN Quantity IS NULL THEN 1 ELSE 0 END) AS quantity_null,
    SUM(CASE WHEN Discount IS NULL THEN 1 ELSE 0 END) AS discount_null,
    SUM(CASE WHEN Profit IS NULL THEN 1 ELSE 0 END) AS profit_null
FROM superstore;

-- Check empty/blank Values
SELECT
    SUM(CASE WHEN TRIM(Category) = '' THEN 1 ELSE 0 END) AS category_empty,
    SUM(CASE WHEN TRIM(Region) = '' THEN 1 ELSE 0 END) AS region_empty,
    SUM(CASE WHEN TRIM(City) = '' THEN 1 ELSE 0 END) AS city_empty,
    SUM(CASE WHEN TRIM(`Customer Name`) = '' THEN 1 ELSE 0 END) AS customer_name_empty,
    SUM(CASE WHEN TRIM(`Product Name`) = '' THEN 1 ELSE 0 END) AS product_name_empty
FROM superstore;

-- Check duplicate records
SELECT
    COUNT(*) AS total_rows,
    COUNT(DISTINCT `Row ID`) AS unique_row_ids
FROM superstore;

-- Check negative or invalid numerical values
SELECT *
FROM superstore
WHERE Sales < 0
   OR Quantity <= 0
   OR Discount < 0
   OR Discount > 1;

-- Check unique values in categorical columns (to ensure consistency)
SELECT DISTINCT Segment FROM superstore;
SELECT DISTINCT Region FROM superstore;
SELECT DISTINCT `Ship Mode` FROM superstore;
SELECT DISTINCT Category FROM superstore;
SELECT DISTINCT `Sub-Category` FROM superstore;
