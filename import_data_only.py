import mysql.connector
import os
import re

DB_CONFIG = {
    'host': '127.0.0.1',
    'port': 3308,
    'user': 'root',
    'password': '',
    'database': 'apartement_db',
    'autocommit': True
}

def execute_insert_only(cursor, filepath):
    print(f"Mengekstrak dan mengimpor INSERT dari {filepath}...")
    with open(filepath, 'r', encoding='utf-8') as f:
        content = f.read()
    
    import re
    # Remove single line comments
    content = re.sub(r'--.*$', '', content, flags=re.MULTILINE)
    # Remove block comments
    content = re.sub(r'/\*.*?\*/', '', content, flags=re.DOTALL)
    
    statements = content.split(';')
    
    inserts_count = 0
    for stmt in statements:
        stmt = stmt.strip()
        if stmt.upper().startswith('INSERT INTO'):
            try:
                cursor.execute(stmt)
                inserts_count += 1
            except Exception as e:
                print(f"Error saat insert: {e}")
                print(f"Query: {stmt[:100]}...")
                
    print(f"Berhasil mengimpor {inserts_count} statement INSERT dari {filepath}")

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
        execute_insert_only(cursor, f)
    cursor.execute("SET FOREIGN_KEY_CHECKS = 1;")
    
    cursor.close()
    conn.close()

if __name__ == "__main__":
    run_import()
