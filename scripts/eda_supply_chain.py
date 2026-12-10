import pandas as pd

inv = pd.read_csv("data/inventory.csv")
sup = pd.read_csv("data/suppliers.csv")
po = pd.read_csv("data/purchase_orders.csv", parse_dates=["Order_Date", "Expected_Delivery_Date", "Actual_Delivery_Date"])

print("=== SUPPLY CHAIN & INVENTORY SUMMARY ===")
print(f"Total SKUs            : {len(inv)}")
print(f"Total Inventory Value : ${inv['Inventory_Value_USD'].sum():,.2f}")
print(f"Out of Stock SKUs     : {(inv['Stock_Status'] == 'Out of Stock').sum()}")
print(f"Low Stock SKUs        : {(inv['Stock_Status'] == 'Low Stock').sum()}")

delivered = po[po["On_Time_Flag"].isin(["On-Time", "Late"])]
print(f"On-Time Delivery Rate : {(delivered['On_Time_Flag'] == 'On-Time').mean()*100:.2f}%")

print("\n--- Inventory Value by Warehouse ---")
print(inv.groupby("Warehouse_Location").agg(
    SKUs=("SKU_ID", "count"),
    Value_USD=("Inventory_Value_USD", "sum")
).sort_values("Value_USD", ascending=False))
