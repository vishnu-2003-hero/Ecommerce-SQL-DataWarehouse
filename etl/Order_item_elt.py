
import pandas as pd
from sqlalchemy import create_engine, URL

username = "root"
password = "Your_MySql_Password"
host = "localhost"

# MySQL connection

connection_url = URL.create(
    drivername="mysql+pymysql",
    username=username,
    password=password,
    host=host,
    port=3306,
    database="ecommerce_oltp"
)

engine = create_engine(connection_url)

# Extract order item data

order_items_query = "SELECT * FROM order_items"
df_order_items = pd.read_sql(order_items_query, engine)

print("Order Items Data:")
print(df_order_items.head())

print("\nOrder Items Dataset Information:")
print(df_order_items.info())

# Check missing values

print("\nMissing Values:")
print(df_order_items.isnull().sum())

# Check duplicate records

print("\nDuplicate Records:")
print(df_order_items.duplicated().sum())

# Check duplicate order item IDs

print("\nDuplicate Order Item IDs:")
print(df_order_items["order_item_id"].duplicated().sum())

# Validate subtotal

df_order_items["subtotal"] = (
    df_order_items["quantity"] * df_order_items["unit_price"]
)

print("\nTransformed Order Items Data:")
print(df_order_items.head())

# Data Warehouse connection

dw_engine = create_engine(
    URL.create(
        drivername="mysql+pymysql",
        username=username,
        password=password,
        host=host,
        port=3306,
        database="ecommerce_dw"
    )
)

# Load order item data

df_load = df_order_items[
    [
        "order_item_id",
        "order_id",
        "product_id",
        "quantity",
        "unit_price",
        "subtotal"
    ]
].rename(columns={
    "order_id": "order_key",
    "product_id": "product_key"
})

df_load.to_sql(
    name="fact_order_items",
    con=dw_engine,
    if_exists="append",
    index=False
)

print("Order Items data loaded successfully!")
