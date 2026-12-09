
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

# Extract payment data

payment_query = "SELECT * FROM payments"
df_payments = pd.read_sql(payment_query, engine)

print("Payment Data:")
print(df_payments.head())

print("\nPayment Dataset Information:")
print(df_payments.info())

# Check missing values

print("\nMissing Values:")
print(df_payments.isnull().sum())

# Check duplicate records

print("\nDuplicate Records:")
print(df_payments.duplicated().sum())

# Check duplicate payment IDs

print("\nDuplicate Payment IDs:")
print(df_payments["payment_id"].duplicated().sum())

# Transform payment data

df_payments["payment_method"] = (
    df_payments["payment_method"].str.strip().str.title()
)

df_payments["payment_status"] = (
    df_payments["payment_status"].str.strip().str.title()
)

# Display transformed data

print("\nTransformed Payment Data:")
print(df_payments.head())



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

df_load = df_payments[
    [
        "payment_id",
        "order_id",
        "payment_date",
        "payment_method",
        "payment_status",
        "amount"
    ]
]

# Load payment data

df_load.to_sql(
    name="dim_payments",
    con=dw_engine,
    if_exists="append",
    index=False
)

print("Payment data loaded successfully!")
