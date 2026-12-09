
import pandas as pd
from sqlalchemy import create_engine, URL

username = "root"
password = "Your_MySql_Password"
host = "localhost"
database = "ecommerce_oltp"

connection_url = URL.create(
    drivername="mysql+pymysql",
    username=username,
    password=password,
    host=host,
    port=3306,
    database=database
)

engine = create_engine(connection_url)

query = "SELECT * FROM customers"
df = pd.read_sql(query, engine)

print("First 5 Records:")
print(df.head())

print("\nDataset Information:")
print(df.info())

print("\nMissing Values:")
print(df.isnull().sum())

# Check duplicate records

print("Total Duplicate Records:")
print(df.duplicated().sum())

# Check duplicate customer IDs

print("Duplicate Customer IDs:")
print(df["customer_id"].duplicated().sum())


# Standardize text columns

df["first_name"] = df["first_name"].str.strip().str.title()
df["last_name"] = df["last_name"].str.strip().str.title()
df["email"] = df["email"].str.strip().str.lower()
df["gender"] = df["gender"].str.strip().str.title()
df["customer_status"] = df["customer_status"].str.strip().str.title()

# Display cleaned data

print("Standardized Customer Data:")
print(df.head())


# Validate email addresses

df["email_valid"] = df["email"].str.match(
    r"^[\w.-]+@[\w.-]+\.\w+$"
)

print("Email Validation Results:")
print(df[["email", "email_valid"]])

print("\nInvalid Email Count:")
print((~df["email_valid"]).sum())

print("MySQL connection successful!")


# STEP 1: Data Warehouse connection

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

print("Data Warehouse connection successful!")


# STEP 2: Load customer data

df_load = df[
    [
        "customer_id",
        "first_name",
        "last_name",
        "email",
        "phone",
        "gender",
        "registration_date",
        "customer_status"
    ]
]

df_load.to_sql(
    name="dim_customers",
    con=dw_engine,
    if_exists="append",
    index=False
)

print("Customer data loaded successfully!")


# STEP 3: Extract product data

product_query = "SELECT * FROM products"
df_products = pd.read_sql(product_query, engine)

print("\nProduct Data:")
print(df_products.head())

print("\nProduct Dataset Information:")
print(df_products.info())
