USE supply_chain_analytics;

SELECT COUNT(*) AS total_records
FROM retail_inventory;
SELECT
    Category,
    SUM(`Units Sold`) AS total_units_sold,
    ROUND(AVG(Price), 2) AS average_price,
    ROUND(SUM(`Units Sold` * Price), 2) AS estimated_sales_revenue
FROM retail_inventory
GROUP BY Category
ORDER BY estimated_sales_revenue DESC;

SELECT
    Region,
    SUM(`Units Sold`) AS total_units_sold,
    ROUND(SUM(`Units Sold` * Price), 2) AS estimated_sales_revenue,
    ROUND(AVG(`Inventory Level`), 2) AS average_inventory
FROM retail_inventory
GROUP BY Region
ORDER BY estimated_sales_revenue DESC;

SELECT
    `Store ID`,
    SUM(`Units Sold`) AS total_units_sold,
    ROUND(SUM(`Units Sold` * Price), 2) AS estimated_sales_revenue,
    ROUND(AVG(`Inventory Level`), 2) AS average_inventory
FROM retail_inventory
GROUP BY `Store ID`
ORDER BY estimated_sales_revenue DESC;

SELECT
    `Store ID`,
    Category,
    COUNT(*) AS low_inventory_records,
    SUM(`Units Sold`) AS units_sold
FROM retail_inventory
WHERE `Inventory Level` < `Units Sold`
GROUP BY `Store ID`, Category
ORDER BY low_inventory_records DESC
LIMIT 10;

SELECT COUNT(*) AS potential_low_inventory_records
FROM retail_inventory
WHERE `Inventory Level` < `Units Sold`;

SELECT
    COUNT(*) AS total_records,
    SUM(CASE WHEN `Demand Forecast` < 0 THEN 1 ELSE 0 END)
        AS negative_forecast_records,
    ROUND(MIN(`Demand Forecast`), 2) AS minimum_forecast,
    ROUND(MAX(`Demand Forecast`), 2) AS maximum_forecast,
    ROUND(AVG(`Demand Forecast`), 2) AS average_forecast
FROM retail_inventory;



