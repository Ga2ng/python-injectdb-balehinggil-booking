import sys
import json
import argparse
import mysql.connector
from config import DB_CONFIG

def run_rollback(backup_file, dry_run=True):
    mode_text = "[DRY RUN] " if dry_run else "[EXECUTE] "
    print(f"\n{'='*50}")
    print(f"{mode_text}Memulai proses Rollback dari {backup_file}")
    print(f"{'='*50}\n")
    
    try:
        with open(backup_file, 'r', encoding='utf-8') as f:
            backup_data = json.load(f)
    except Exception as e:
        print(f" [!] Gagal membaca file backup: {e}")
        return
        
    try:
        conn = mysql.connector.connect(**DB_CONFIG)
        cursor = conn.cursor()
        
        try:
            # 1. Restore bookings
            if backup_data.get('bookings'):
                for b in backup_data['bookings']:
                    if not dry_run:
                        cursor.execute("""
                            UPDATE bookings 
                            SET total_amount = %s, subtotal = %s 
                            WHERE id = %s
                        """, (b['total_amount'], b['subtotal'], b['id']))
                print(f" [V] Bookings dikembalikan ke nilai semula.")
                
            # 2. Restore payments
            if backup_data.get('payments'):
                for p in backup_data['payments']:
                    if not dry_run:
                        cursor.execute("UPDATE payments SET amount = %s, notes = %s WHERE id = %s", (p['amount'], p['notes'], p['id']))
                print(f" [V] Payments dikembalikan ke nilai semula (termasuk notes).")
                
            if dry_run:
                print(f"\n [!] Simulasi selesai. Gunakan '--execute' untuk rollback nyata.")
            else:
                conn.commit()
                print(f"\n [V] Rollback 25k berhasil dieksekusi!")
                
        except Exception as e:
            if not dry_run:
                conn.rollback()
            print(f" [X] Gagal melakukan rollback: {e}")
            
    except Exception as db_err:
        print(f"Kesalahan koneksi Database: {db_err}")
    finally:
        if 'cursor' in locals():
            cursor.close()
        if 'conn' in locals() and conn.is_connected():
            conn.close()

if __name__ == "__main__":
    parser = argparse.ArgumentParser(description="Script untuk rollback 25k.")
    parser.add_argument('backup_file', help="Path ke file backup JSON")
    parser.add_argument('--execute', action='store_true', help="Eksekusi rollback secara nyata")
    args = parser.parse_args()
    
    run_rollback(args.backup_file, dry_run=not args.execute)
