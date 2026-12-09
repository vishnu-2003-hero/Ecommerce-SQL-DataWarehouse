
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

# Extract inventory data

inventory_query = "SELECT * FROM inventory"
df_inventory = pd.read_sql(inventory_query, engine)

print("Inventory Data:")
print(df_inventory.head())

print("\nInventory Dataset Information:")
print(df_inventory.info())

# Check missing values

print("\nMissing Values:")
print(df_inventory.isnull().sum())

# Check duplicate records

print("\nDuplicate Records:")
print(df_inventory.duplicated().sum())

# Check duplicate inventory IDs

print("\nDuplicate Inventory IDs:")
print(df_inventory["inventory_id"].duplicated().sum())

# Transform inventory data

df_inventory["transaction_type"] = (
    df_inventory["transaction_type"].str.strip().str.title()
)

# Display transformed data

print("\nTransformed Inventory Data:")
print(df_inventory.head())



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

df_load = df_inventory[
    [
        "inventory_id",
        "product_id",
        "transaction_type",
        "quantity",
        "transaction_date",
        "remarks"
    ]
].rename(columns={
    "product_id": "product_key"
})

# Load inventory data

df_load.to_sql(
    name="fact_inventory",
    con=dw_engine,
    if_exists="append",
    index=False
)

print("Inventory data loaded successfully!")
