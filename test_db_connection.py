import mysql.connector
import os
from datetime import datetime

from config import DB_CONFIG

BASE_DIR = os.path.dirname(__file__)
OUTPUT_FILE = os.path.join(BASE_DIR, 'test_connection.txt')

def test_connection():
    log_messages = []
    log_messages.append("=== LAPORAN TEST KONEKSI DATABASE ===")
    log_messages.append(f"Waktu: {datetime.now().strftime('%Y-%m-%d %H:%M:%S')}")
    log_messages.append(f"Host: {DB_CONFIG['host']}:{DB_CONFIG['port']}")
    log_messages.append(f"Database: {DB_CONFIG['database']}\n")
    
    try:
        conn = mysql.connector.connect(**DB_CONFIG)
        if conn.is_connected():
            db_info = conn.get_server_info()
            log_messages.append("STATUS: BERHASIL TERHUBUNG")
            log_messages.append(f"Server Version: {db_info}")
            
            cursor = conn.cursor()
            cursor.execute("SELECT DATABASE();")
            record = cursor.fetchone()
            log_messages.append(f"Terhubung ke database: {record[0]}")
            
            cursor.execute("SELECT COUNT(*) FROM bookings WHERE source = 'migration';")
            count = cursor.fetchone()[0]
            log_messages.append(f"Jumlah baris data injeksi (bookings) saat ini: {count}")
            
    except mysql.connector.Error as e:
        log_messages.append(f"STATUS: GAGAL TERHUBUNG")
        log_messages.append(f"Error Code: {e.errno}")
        log_messages.append(f"Error Message: {e.msg}")
    finally:
        if 'conn' in locals() and conn.is_connected():
            cursor.close()
            conn.close()
            log_messages.append("\nKoneksi MySQL telah ditutup.")

    with open(OUTPUT_FILE, 'w', encoding='utf-8') as f:
        f.write("\n".join(log_messages))
        
    print(f"File laporan koneksi telah dibuat di: {OUTPUT_FILE}")

if __name__ == "__main__":
    test_connection()
