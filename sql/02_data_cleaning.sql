-- Based on data exploration that has been done, the dataset is already relatively clean
-- In this data cleaning, the only thing that needs to be done is to change Order Date and Ship Date data type

-- Add temporary DATE columns
ALTER TABLE superstore
ADD COLUMN order_date_new DATE,
ADD COLUMN ship_date_new DATE;

-- Convert VARCHAR columns to DATE
UPDATE superstore
SET
    order_date_new = STR_TO_DATE(`Order Date`, '%m/%d/%Y'),
    ship_date_new = STR_TO_DATE(`Ship Date`, '%m/%d/%Y');

-- Verify date conversion
SELECT
    `Order Date`,
    order_date_new,
    `Ship Date`,
    ship_date_new
FROM superstore
LIMIT 10;

-- Replace old VARCHAR columns with DATE columns
ALTER TABLE superstore
DROP COLUMN `Order Date`,
DROP COLUMN `Ship Date`;

ALTER TABLE superstore
CHANGE COLUMN order_date_new `Order Date` DATE,
CHANGE COLUMN ship_date_new `Ship Date` DATE;

-- Verify updated data type
DESCRIBE superstore;