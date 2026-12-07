import duckdb

ORDERS_PATH = "labs/03-sql/data/orders.csv"

con = duckdb.connect()                         # open Duckdb
row_count = con.execute(f"SELECT COUNT(*) FROM '{ORDERS_PATH}'").fetchone()[0]
print(f"orders rows: {row_count}")
