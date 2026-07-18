import mysql.connector
import os
from datetime import datetime

from config import DB_CONFIG

BASE_DIR = os.path.dirname(__file__)
ROLLBACK_LOG = os.path.join(BASE_DIR, 'rollback_log.txt')

def run_rollback():
    log_messages = []
    log_messages.append("=== LAPORAN ROLLBACK INJEKSI ===")
    log_messages.append(f"Waktu: {datetime.now().strftime('%Y-%m-%d %H:%M:%S')}")
    log_messages.append("")
    
    try:
        conn = mysql.connector.connect(**DB_CONFIG)
        cursor = conn.cursor()
        
        # We delete bookings with source='migration'.
        # ON DELETE CASCADE will handle payments, checkins, checkouts, occupancy_snapshots.
        # Then we delete activity_logs with source='migration'.
        
        conn.start_transaction()
        
        cursor.execute("SELECT COUNT(*) FROM bookings WHERE source = 'migration_2'")
        count_bookings = cursor.fetchone()[0]
        
        cursor.execute("DELETE FROM bookings WHERE source = 'migration_2'")
        
        cursor.execute("SELECT COUNT(*) FROM activity_logs WHERE source = 'migration_2'")
        count_logs = cursor.fetchone()[0]
        
        cursor.execute("DELETE FROM activity_logs WHERE source = 'migration_2'")
        
        # Reset total_orders for guests? 
        # Optional: We can just let guests total_orders stay incremented or run a recalculate. 
        # For safety and since the prompt didn't mandate guests truncation, we'll keep guests.
        
        conn.commit()
        
        log_messages.append(f"BERHASIL ROLLBACK: {count_bookings} baris dari tabel bookings (beserta cascade payment, checkin, checkout, occupancy_snapshots)")
        log_messages.append(f"BERHASIL ROLLBACK: {count_logs} baris dari tabel activity_logs")
        
    except Exception as e:
        if 'conn' in locals() and conn.is_connected():
            conn.rollback()
        log_messages.append(f"GAGAL ROLLBACK: Terjadi kesalahan -> {e}")
    finally:
        if 'cursor' in locals(): cursor.close()
        if 'conn' in locals() and conn.is_connected(): conn.close()
        
    with open(ROLLBACK_LOG, 'w', encoding='utf-8') as f:
        f.write("\n".join(log_messages))
        
    for msg in log_messages:
        print(msg)

if __name__ == "__main__":
    run_rollback()
