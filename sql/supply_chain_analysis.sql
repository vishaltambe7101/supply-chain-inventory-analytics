-- Supply Chain & Inventory Analytics
-- Compatible with SQLite, PostgreSQL, and MySQL

-- 1. Inventory Health Summary by Stock Status
SELECT
    Stock_Status,
    COUNT(*) AS sku_count,
    ROUND(SUM(Inventory_Value_USD), 2) AS total_inventory_value_usd
FROM inventory
GROUP BY Stock_Status
ORDER BY total_inventory_value_usd DESC;

-- 2. Warehouse Inventory Value & Stockout Risk
SELECT
    Warehouse_Location,
    COUNT(*) AS sku_count,
    ROUND(SUM(Inventory_Value_USD), 2) AS inventory_value_usd,
    SUM(CASE WHEN Stock_Status = 'Out of Stock' THEN 1 ELSE 0 END) AS out_of_stock_skus,
    SUM(CASE WHEN Stock_Status = 'Low Stock' THEN 1 ELSE 0 END) AS low_stock_skus
FROM inventory
GROUP BY Warehouse_Location
ORDER BY inventory_value_usd DESC;

-- 3. Supplier On-Time Delivery (OTD) Performance
SELECT
    s.Supplier_ID,
    s.Supplier_Name,
    s.Category,
    COUNT(po.PO_ID) AS completed_orders,
    ROUND(AVG(po.Lead_Time_Days), 1) AS avg_actual_lead_time,
    s.Contract_Lead_Time_Days,
    ROUND(100.0 * SUM(CASE WHEN po.On_Time_Flag = 'On-Time' THEN 1 ELSE 0 END) / COUNT(po.PO_ID), 1) AS on_time_pct
FROM purchase_orders po
JOIN suppliers s ON po.Supplier_ID = s.Supplier_ID
WHERE po.On_Time_Flag IN ('On-Time', 'Late')
GROUP BY s.Supplier_ID, s.Supplier_Name, s.Category, s.Contract_Lead_Time_Days
ORDER BY on_time_pct DESC;

-- 4. Top 10 SKUs by Procurement Spend
SELECT
    i.SKU_ID,
    i.Product_Name,
    i.Category,
    SUM(po.Order_Qty) AS total_units_ordered,
    ROUND(SUM(po.Total_Cost_USD), 2) AS total_spend_usd
FROM purchase_orders po
JOIN inventory i ON po.SKU_ID = i.SKU_ID
GROUP BY i.SKU_ID, i.Product_Name, i.Category
ORDER BY total_spend_usd DESC
LIMIT 10;
