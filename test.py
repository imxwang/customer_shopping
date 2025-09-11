import duckdb
import pandas as pd

# Show all columns when printing
pd.set_option('display.max_columns', None)
pd.set_option('display.width', 200) 

# Connect to your DuckDB database used by dbt
con = duckdb.connect("C:\\Users\irism\Documents\dbt\mydb.duckdb")

# Preview your seed table
df = con.execute("SELECT * FROM main.stg_csv__state_population LIMIT 10").fetchdf()
print(df)

df = con.execute("SELECT * FROM main.stg_csv__purchases LIMIT 10").fetchdf()
print(df)

df = con.execute("SELECT * FROM main.stg_csv__purchases_normalized LIMIT 10").fetchdf()
print(df)

df = con.execute("SELECT * FROM main.stg_csv__item LIMIT 10").fetchdf()
print(df)

df = con.execute("SELECT * FROM main.stg_csv__customer LIMIT 10").fetchdf()
print(df)

df = con.execute("SELECT * FROM main.stg_csv__customer_demog LIMIT 10").fetchdf()
print(df)