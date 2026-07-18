import sys
import json
import argparse
from datetime import datetime, date
import mysql.connector
from config import DB_CONFIG

TARGET_BOOKINGS = ['INV-26-0290-7e9b56', 'INV-26-0314-bfb709']
BACKUP_FILE = 'backup_25k.json'

def default_serializer(obj):
    if isinstance(obj, (datetime, date)):
        return obj.strftime('%Y-%m-%d %H:%M:%S')
    return str(obj)

def run_fix(dry_run=True):
    mode_text = "[DRY RUN] " if dry_run else "[EXECUTE] "
    print(f"\n{'='*50}")
    print(f"{mode_text}Memulai proses pengurangan Rp 25.000")
    print(f"{'='*50}\n")
    
    try:
        conn = mysql.connector.connect(**DB_CONFIG)
        cursor = conn.cursor(dictionary=True)
        
        tables_to_backup = {'bookings': [], 'payments': []}
        
        for booking_num in TARGET_BOOKINGS:
            # 1. Cari data booking
            cursor.execute("SELECT * FROM bookings WHERE booking_number = %s", (booking_num,))
            booking = cursor.fetchone()
            
            if not booking:
                print(f" [!] Error: Booking {booking_num} tidak ditemukan.")
                continue
                
            tables_to_backup['bookings'].append(booking)
            booking_id = booking['id']
            
            # Cari payment yang 250rb
            cursor.execute("SELECT * FROM payments WHERE booking_id = %s AND amount = 250000", (booking_id,))
            payments = cursor.fetchall()
            
            for p in payments:
                tables_to_backup['payments'].append(p)
                
            if dry_run:
                print(f" [!] Simulasi {booking_num}:")
                print(f"     - Bookings total_amount: {booking['total_amount']} -> {float(booking['total_amount']) - 25000}")
                if payments:
                    print(f"     - Payment amount: 250000 -> 225000")
                else:
                    print(f"     - Peringatan: Tidak ditemukan payment senilai 250000!")
                    
        if not dry_run:
            with open(BACKUP_FILE, 'w', encoding='utf-8') as f:
                json.dump(tables_to_backup, f, default=default_serializer, indent=4)
            print(f" [V] File backup berhasil dibuat: {BACKUP_FILE}")
            
            try:
                for booking_num in TARGET_BOOKINGS:
                    cursor.execute("SELECT id FROM bookings WHERE booking_number = %s", (booking_num,))
                    b_row = cursor.fetchone()
                    if not b_row: continue
                    b_id = b_row['id']
                    
                    # Update bookings
                    cursor.execute("""
                        UPDATE bookings 
                        SET total_amount = total_amount - 25000,
                            subtotal = subtotal - 25000,
                            updated_at = NOW()
                        WHERE id = %s
                    """, (b_id,))
                    
                    # Update payments (kurangi 25rb dari yg awalnya 250rb dan update notes)
                    cursor.execute("""
                        UPDATE payments 
                        SET amount = amount - 25000,
                            notes = REPLACE(notes, '250.000', '225.000')
                        WHERE booking_id = %s AND amount = 250000
                    """, (b_id,))
                    
                    print(f" [V] Pengurangan 25.000 berhasil dieksekusi untuk {booking_num}.")
                    
                conn.commit()
            except Exception as e:
                conn.rollback()
                print(f" [X] Gagal melakukan eksekusi: {e}")
        else:
            print(f"\n [!] Ini hanya Dry Run. Data belum diubah. Gunakan '--execute' untuk mengubah secara nyata.")
            
    except Exception as db_err:
        print(f"Kesalahan koneksi Database: {db_err}")
    finally:
        if 'cursor' in locals(): cursor.close()
        if 'conn' in locals() and conn.is_connected(): conn.close()

if __name__ == "__main__":
    parser = argparse.ArgumentParser(description="Script untuk mengurangi biaya 25k.")
    parser.add_argument('--execute', action='store_true', help="Eksekusi perubahan nyata")
    args = parser.parse_args()
    run_fix(dry_run=not args.execute)
