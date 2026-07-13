import mysql.connector
import os

DB_CONFIG = {
    'host': '127.0.0.1',
    'port': 3308,
    'user': 'root',
    'password': '',
    'database': 'apartement_db',
    'autocommit': True,
    'use_pure': True
}

def execute_sql_file(cursor, filepath):
    print(f"Mengimpor {filepath}...")
    with open(filepath, 'r', encoding='utf-8') as f:
        sql = f.read()
        
    # Split by delimiter if needed, but a simple way is to use multi=True
    try:
        results = cursor.execute(sql, multi=True)
        for res in results:
            pass # consume the results to avoid "Commands out of sync" error
        print(f"Sukses mengimpor {filepath}")
    except Exception as e:
        print(f"Gagal mengimpor {filepath}: {e}")

def run_import():
    conn = mysql.connector.connect(**DB_CONFIG)
    cursor = conn.cursor()
    
    files = [
        r'db_from_prod\units (1).sql',
        r'db_from_prod\unit_base_rates (1).sql',
        r'db_from_prod\guests.sql',
        r'db_from_prod\occupancy_snapshots.sql'
    ]
    
    cursor.execute("SET FOREIGN_KEY_CHECKS = 0;")
    for f in files:
        execute_sql_file(cursor, f)
    cursor.execute("SET FOREIGN_KEY_CHECKS = 1;")
    
    cursor.close()
    conn.close()

if __name__ == "__main__":
    run_import()
