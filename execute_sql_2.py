import mysql.connector
import os
from config import DB_CONFIG

SQL_FILE = os.path.join(os.path.dirname(__file__), 'sql', 'import_booking_2.sql')

def run_import():
    print(f"Membaca file SQL: {SQL_FILE}")
    with open(SQL_FILE, 'r', encoding='utf-8') as f:
        sql_script = f.read()
        
    print("Mengkoneksikan ke Database localhost...")
    conn = mysql.connector.connect(**DB_CONFIG)
    cursor = conn.cursor()
    
    # Memisahkan berdasarkan 'START TRANSACTION;' atau ';' dan mengeksekusi
    # Namun karena execute() tidak selalu mendukung multiple statements dengan baik,
    # kita bisa gunakan parameter multi=True pada execute().
    
    try:
        conn.start_transaction()
        for statement in sql_script.split(';'):
            stmt = statement.strip()
            if stmt and not stmt.startswith('--'):
                cursor.execute(stmt)
        conn.commit()
        print("Injeksi ke localhost berhasil dijalankan!")
    except Exception as e:
        conn.rollback()
        print(f"Gagal melakukan injeksi: {e}")
    finally:
        cursor.close()
        conn.close()

if __name__ == "__main__":
    run_import()
