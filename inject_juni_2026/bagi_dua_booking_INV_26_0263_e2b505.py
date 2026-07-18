import sys
import json
import argparse
from datetime import datetime, date
import mysql.connector
from config import DB_CONFIG

TARGET_BOOKING = 'INV-26-0263-e2b505'
BACKUP_FILE = f'backup_update_{TARGET_BOOKING}.json'

# Helper to handle datetime serialization
def default_serializer(obj):
    if isinstance(obj, (datetime, date)):
        return obj.strftime('%Y-%m-%d %H:%M:%S')
    return str(obj)

def run_fix(dry_run=True):
    mode_text = "[DRY RUN] " if dry_run else "[EXECUTE] "
    print(f"\n{'='*50}")
    print(f"{mode_text}Memulai proses Pembagian 2 (Revisi 1 Malam) untuk {TARGET_BOOKING}")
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
            'occupancy_snapshots': []
        }
        
        cursor.execute("SELECT * FROM payments WHERE booking_id = %s", (booking_id,))
        tables_to_backup['payments'] = cursor.fetchall()
        
        cursor.execute("SELECT * FROM occupancy_snapshots WHERE booking_id = %s", (booking_id,))
        tables_to_backup['occupancy_snapshots'] = cursor.fetchall()
        
        if not dry_run:
            # Tulis backup ke file sebelum mengubah
            with open(BACKUP_FILE, 'w', encoding='utf-8') as f:
                json.dump(tables_to_backup, f, default=default_serializer, indent=4)
            print(f" [V] File backup berhasil dibuat: {BACKUP_FILE}")
            
            try:
                # 1. Update tabel bookings (dibagi 2, jadikan 1 malam)
                update_booking = """
                    UPDATE bookings 
                    SET total_amount = total_amount / 2,
                        subtotal = subtotal / 2,
                        total_nights = 1,
                        check_out_date = DATE_ADD(check_in_date, INTERVAL 1 DAY),
                        updated_at = NOW()
                    WHERE id = %s
                """
                cursor.execute(update_booking, (booking_id,))
                
                # 2. Update tabel payments (dibagi 2)
                update_payment = "UPDATE payments SET amount = amount / 2 WHERE booking_id = %s"
                cursor.execute(update_payment, (booking_id,))
                
                # 3. Hapus snapshot occupancy selain hari pertama (check_in_date)
                delete_snapshots = """
                    DELETE FROM occupancy_snapshots 
                    WHERE booking_id = %s AND date != %s
                """
                cursor.execute(delete_snapshots, (booking_id, booking['check_in_date']))
                
                conn.commit()
                print(" [V] Proses perbaikan data berhasil dieksekusi di database.")
            except Exception as e:
                conn.rollback()
                print(f" [X] Gagal melakukan perbaikan: {e}")
        else:
            print(f" [!] Data yang akan diubah untuk {TARGET_BOOKING}:")
            print(f"     - Total Amount: {booking['total_amount']} -> {float(booking['total_amount'])/2}")
            print(f"     - Total Nights: {booking['total_nights']} -> 1")
            print(f"     - Payments akan dibagi 2 nominalnya.")
            print(f"     - Occupancy snapshots selain hari pertama akan dihapus.")
            print(f"\n [!] Ini hanya Dry Run. Data belum diubah. Gunakan '--execute' untuk mengubah secara nyata.")
            
    except Exception as db_err:
        print(f"Kesalahan koneksi Database: {db_err}")
    finally:
        if 'cursor' in locals():
            cursor.close()
        if 'conn' in locals() and conn.is_connected():
            conn.close()

if __name__ == "__main__":
    parser = argparse.ArgumentParser(description="Script untuk membagi dua nominal invoice dan jadi 1 malam.")
    parser.add_argument('--execute', action='store_true', help="Eksekusi perubahan data secara nyata")
    args = parser.parse_args()
    
    run_fix(dry_run=not args.execute)
