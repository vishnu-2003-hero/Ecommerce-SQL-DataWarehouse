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

# Extract product data

product_query = "SELECT * FROM products"
df_products = pd.read_sql(product_query, engine)

print("Product Data:")
print(df_products.head())

print("\nProduct Dataset Information:")
print(df_products.info())

# Check missing values

print("\nMissing Values:")
print(df_products.isnull().sum())

# Check duplicate records

print("\nDuplicate Records:")
print(df_products.duplicated().sum())

# Check duplicate product IDs

print("\nDuplicate Product IDs:")
print(df_products["product_id"].duplicated().sum())

# Standardize product text columns

df_products["product_name"] = df_products["product_name"].str.strip().str.title()

df_products["category"] = df_products["category"].str.strip().str.title()

# Display transformed data

print("\nTransformed Product Data:")
print(df_products.head())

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

df_load = df_products[
    [
        "product_id",
        "product_name",
        "category",
        "price",
        "stock_quantity",
        "created_at"
    ]
]

# Load product data

df_load.to_sql(
    name="dim_products",
    con=dw_engine,
    if_exists="append",
    index=False
)

print("Product data loaded successfully!")