# Supply Chain & Inventory Analytics

## Project Overview
Multi-table supply chain analytics project integrating **60 SKUs**, **15 global suppliers**, and **300 purchase orders** to monitor stockout risk, warehouse inventory valuation, and supplier on-time delivery performance. Built with **Excel, SQL, Python (Pandas), and Power BI**.

## Key Metrics Snapshot
- **Total Inventory Value:** $1,504,668.22
- **Out of Stock SKUs:** 5
- **Low Stock SKUs:** 11
- **Supplier On-Time Delivery (OTD):** 56.9%

## Repository Structure
```text
02-supply-chain-inventory/
├── data/
│   ├── inventory.csv                     # 60 SKUs with stock status & valuation
│   ├── suppliers.csv                     # 15 suppliers with contract lead times & ratings
│   ├── purchase_orders.csv               # 300 POs with delivery variance & OTD flags
│   └── Supply_Chain_Inventory_Data.xlsx  # Styled Excel workbook with KPI summary & chart
├── sql/
│   └── supply_chain_analysis.sql         # Stockout, warehouse & supplier OTD queries
├── scripts/
│   └── eda_supply_chain.py               # Python exploratory data analysis script
├── dashboard/                            # Add your Power BI (.pbix) & screenshots here
└── README.md
```

## Power BI Data Model
- **Relationships:**
  - `inventory[SKU_ID]` (1) → `purchase_orders[SKU_ID]` (*)
  - `suppliers[Supplier_ID]` (1) → `purchase_orders[Supplier_ID]` (*)
- **Recommended Visuals:** Stock Status Donut Chart, Inventory Value by Warehouse, Supplier On-Time Delivery % Leaderboard, Monthly PO Spend Trend.
