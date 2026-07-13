import mysql.connector
from config import DB_CONFIG

try:
    conn = mysql.connector.connect(**DB_CONFIG)
    cursor = conn.cursor()
    cursor.execute("SELECT unit_number FROM units WHERE unit_number LIKE '%27-28%' OR unit_number LIKE '%26-18%' OR unit_number LIKE '%26-20%'")
    print("MATCHES:", cursor.fetchall())
except Exception as e:
    print(f"Error: {e}")
finally:
    if 'conn' in locals() and conn.is_connected():
        cursor.close()
        conn.close()
