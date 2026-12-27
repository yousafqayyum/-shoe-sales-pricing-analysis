select current_database()
select * from shoes_sales_2018;
SELECT COUNT(*) 
FROM shoes_sales_2018;

SELECT column_name, data_type
FROM information_schema.columns
WHERE table_name = 'shoes_sales_2018';

SELECT * 
FROM shoes_sales_2018
LIMIT 10;

SELECT COUNT(*)
FROM shoes_sales_2018
WHERE TRIM(LOWER("Season")) = 'noseason'; 

SELECT 
    "Season",
    SUM("Number_of_sales") AS total_sales
FROM shoes_sales_2018
GROUP BY "Season"
ORDER BY total_sales DESC;

SELECT 
    "Discount",
    SUM("Number_of_sales") AS total_sales,
    ROUND(SUM("Total_cost"::numeric), 2) AS total_revenue
FROM shoes_sales_2018
GROUP BY "Discount"
ORDER BY total_sales DESC;

SELECT 
    "Customer_Type",
    COUNT(*) AS total_orders,
    ROUND(SUM("Total_cost"::numeric), 2) AS total_revenue
FROM shoes_sales_2018
GROUP BY "Customer_Type"
ORDER BY total_orders DESC;

SELECT 
    "Season",
    COUNT(*) AS total_orders,
    ROUND(SUM("Total_cost"::numeric), 2) AS total_revenue
FROM shoes_sales_2018
GROUP BY "Season"
ORDER BY total_orders DESC;

SELECT 
    "Gender_of_Product",
    "Product_Name",
    "Season",
    SUM("Number_of_sales") AS total_sales
FROM shoes_sales_2018
GROUP BY "Gender_of_Product", "Product_Name", "Season"
ORDER BY total_sales DESC
LIMIT 10;

SELECT 
    "Province",
    "Gender_of_Product",
    "Product_Name",
    SUM("Number_of_sales") AS total_sales
FROM shoes_sales_2018
GROUP BY "Province", "Gender_of_Product", "Product_Name"
ORDER BY total_sales DESC
LIMIT 10;

SELECT 
    "Province",
    SUM("Number_of_sales") AS total_sales
FROM shoes_sales_2018
WHERE "Season" = 'Summer'
GROUP BY "Province"
ORDER BY total_sales ASC
LIMIT 10;

SELECT 
    "Discount",
    SUM("Number_of_sales") AS total_sales,
    ROUND(SUM("Total_cost"::numeric), 2) AS total_revenue
FROM shoes_sales_2018
WHERE "Season" = 'Summer'
GROUP BY "Discount"
ORDER BY total_sales DESC;

SELECT 
    "Product_Name",
    SUM("Number_of_sales") AS total_sales
FROM shoes_sales_2018
WHERE "Season" = 'Summer'
GROUP BY "Product_Name"
ORDER BY total_sales ASC
LIMIT 10;

SELECT 
    "Customer_Type",
    COUNT(*) AS total_orders,
    ROUND(SUM("Total_cost"::numeric), 2) AS total_revenue
FROM shoes_sales_2018
WHERE "Season" = 'Summer'
GROUP BY "Customer_Type"
ORDER BY total_orders DESC;

SELECT 
    "Province",
    "Season",
    SUM("Number_of_sales") AS total_sales
FROM shoes_sales_2018
WHERE "Province" = 'MOsCOW'
GROUP BY "Province", "Season"
ORDER BY total_sales DESC;