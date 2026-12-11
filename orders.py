import pandas as pd

orders = [
    {"order_id": "O1", "product": "Wireless Mouse",
     "category": "electronics", "qty": 3, "unit_price": 20.0},

    {"order_id": "O2", "product": "wireless mouse",
     "category": "Electronics", "qty": 2, "unit_price": 20.0},

    {"order_id": "O3", "product": "Yoga Mat",
     "category": "", "qty": 5, "unit_price": 15.0},

    {"order_id": "O4", "product": "Desk Lamp",
     "category": "Home", "qty": 1, "unit_price": 25.0},

    {"order_id": "O5", "product": "Yoga Mat",
     "category": "Fitness", "qty": 2, "unit_price": 15.0}
]

# Convert orders into a DataFrame
df = pd.DataFrame(orders)

# Standardize product and category names
df["product"] = df["product"].str.strip().str.title()
df["category"] = df["category"].str.strip().str.title()

# Store products with known categories
product_categories = {}

for index, row in df.iterrows():
    if row["category"] != "":
        product_categories[row["product"]] = row["category"]

# Fill missing categories
for index, row in df.iterrows():
    if row["category"] == "":
        df.at[index, "category"] = product_categories.get(
            row["product"], "Unknown"
        )

# Calculate revenue for each order
df["revenue"] = df["qty"] * df["unit_price"]

print("Cleaned dataset:")
print(df)

# Calculate total revenue per category
category_revenue = df.groupby("category")["revenue"].sum()

print("\nTotal revenue per category:")
print(category_revenue)

# Find the top 2 best-selling products
product_sales = df.groupby("product")["qty"].sum()

sorted_sales = product_sales.sort_values(ascending=False)

top_products = sorted_sales.head(2)

print("\nTop 2 best-selling products:")
print(top_products)