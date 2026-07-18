import sys
import json
import argparse
from datetime import datetime
import mysql.connector
from config import DB_CONFIG

TARGET_BOOKING = 'INV-26-0149-820174'
BACKUP_FILE = f'backup_{TARGET_BOOKING}.json'

# Helper to handle datetime serialization
def default_serializer(obj):
    if isinstance(obj, datetime):
        return obj.strftime('%Y-%m-%d %H:%M:%S')
    return str(obj)

def run_delete(dry_run=True):
    mode_text = "[DRY RUN] " if dry_run else "[EXECUTE] "
    print(f"\n{'='*50}")
    print(f"{mode_text}Memulai proses Delete Booking {TARGET_BOOKING}")
    print(f"{'='*50}\n")
    
    try:
        conn = mysql.connector.connect(**DB_CONFIG)
        cursor = conn.cursor(dictionary=True)
        
        # 1. Cari data booking
        cursor.execute("SELECT * FROM bookings WHERE booking_number = %s", (TARGET_BOOKING,))
        booking = cursor.fetchone()
        
        if not booking:
            print(f" [!] Error: Booking {TARGET_BOOKING} tidak ditemukan.")
            return
            
        booking_id = booking['id']
        
        # Ambil data dari tabel berelasi untuk keperluan backup/rollback
        tables_to_backup = {
            'bookings': [booking],
            'payments': [],
            'checkins': [],
            'checkouts': [],
            'occupancy_snapshots': [],
            'activity_logs': []
        }
        
        queries = {
            'payments': "SELECT * FROM payments WHERE booking_id = %s",
            'checkins': "SELECT * FROM checkins WHERE booking_id = %s",
            'checkouts': "SELECT * FROM checkouts WHERE booking_id = %s",
            'occupancy_snapshots': "SELECT * FROM occupancy_snapshots WHERE booking_id = %s",
            'activity_logs': "SELECT * FROM activity_logs WHERE subject_type = 'App\\\\Models\\\\Booking' AND subject_id = %s"
        }
        
        for table, query in queries.items():
            cursor.execute(query, (booking_id,))
            tables_to_backup[table] = cursor.fetchall()
        
        # Cetak statistik data yang akan dihapus
        print("Data yang akan dihapus:")
        for table, rows in tables_to_backup.items():
            print(f" - {table}: {len(rows)} baris")
            
        if not dry_run:
            # Tulis backup ke file sebelum menghapus
            with open(BACKUP_FILE, 'w', encoding='utf-8') as f:
                json.dump(tables_to_backup, f, default=default_serializer, indent=4)
            print(f"\n [V] File backup berhasil dibuat: {BACKUP_FILE} (Gunakan file ini jika ingin rollback/restore)")
            
            # Proses Hapus
            try:
                # Sebagian besar tabel menggunakan ON DELETE CASCADE, tapi kita pastikan activity_logs dihapus manual
                cursor.execute("DELETE FROM activity_logs WHERE subject_type = 'App\\\\Models\\\\Booking' AND subject_id = %s", (booking_id,))
                
                # Menghapus parent booking otomatis akan menghapus child tables karena CASCADE
                cursor.execute("DELETE FROM bookings WHERE id = %s", (booking_id,))
                
                conn.commit()
                print(" [V] Proses hapus data berhasil dieksekusi di database.")
            except Exception as e:
                conn.rollback()
                print(f" [X] Gagal melakukan penghapusan: {e}")
        else:
            print(f"\n [!] Ini hanya Dry Run. Data belum dihapus. Gunakan '--execute' untuk menghapus secara nyata.")
            
    except Exception as db_err:
        print(f"Kesalahan koneksi Database: {db_err}")
    finally:
        if 'cursor' in locals():
            cursor.close()
        if 'conn' in locals() and conn.is_connected():
            conn.close()

if __name__ == "__main__":
    parser = argparse.ArgumentParser(description="Script untuk menghapus booking dan membuat backup rollback.")
    parser.add_argument('--execute', action='store_true', help="Eksekusi penghapusan data secara nyata")
    args = parser.parse_args()
    
    run_delete(dry_run=not args.execute)
