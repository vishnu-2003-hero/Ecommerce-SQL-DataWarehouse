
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

# Extract order data

order_query = "SELECT * FROM orders"
df_orders = pd.read_sql(order_query, engine)

print("Order Data:")
print(df_orders.head())

print("\nOrder Dataset Information:")
print(df_orders.info())


# Check missing values

print("\nMissing Values:")
print(df_orders.isnull().sum())


# Check duplicate records

print("\nDuplicate Records:")
print(df_orders.duplicated().sum())


# Check duplicate order IDs

print("\nDuplicate Order IDs:")
print(df_orders["order_id"].duplicated().sum())


# Standardize order status

df_orders["order_status"] = (
    df_orders["order_status"].str.strip().str.title()
)

# Display transformed data

print("\nTransformed Order Data:")
print(df_orders.head())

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

# Select required columns

df_load = df_orders[
    [
        "order_id",
        "customer_id",
        "order_date",
        "order_status",
        "total_amount"
    ]
]

# Load order data

df_load.to_sql(
    name="dim_orders",
    con=dw_engine,
    if_exists="append",
    index=False
)

print("Order data loaded successfully!")