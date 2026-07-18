import sys
import json
import argparse
import mysql.connector
from config import DB_CONFIG

def run_restore(backup_file, dry_run=True):
    mode_text = "[DRY RUN] " if dry_run else "[EXECUTE] "
    print(f"\n{'='*50}")
    print(f"{mode_text}Memulai proses Rollback/Restore dari {backup_file}")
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
        
        # Urutan insert yang benar agar tidak kena Foreign Key constraint
        tables_order = ['bookings', 'payments', 'checkins', 'checkouts', 'occupancy_snapshots', 'activity_logs']
        
        total_restored = 0
        
        try:
            for table in tables_order:
                rows = backup_data.get(table, [])
                if not rows:
                    continue
                    
                print(f"-> Mengembalikan {len(rows)} baris ke tabel {table}...")
                
                for row in rows:
                    columns = ', '.join(row.keys())
                    placeholders = ', '.join(['%s'] * len(row))
                    # Convert None (null) and handle string values
                    values = tuple(val if val != 'None' else None for val in row.values())
                    
                    query = f"INSERT INTO {table} ({columns}) VALUES ({placeholders})"
                    if not dry_run:
                        cursor.execute(query, values)
                
                total_restored += len(rows)
                
            if dry_run:
                conn.rollback()
                print(f"\n [!] Simulasi selesai. Akan mengembalikan {total_restored} baris data. Gunakan '--execute' untuk restore nyata.")
            else:
                conn.commit()
                print(f"\n [V] Restore berhasil! {total_restored} baris data dikembalikan ke database.")
                
        except Exception as e:
            conn.rollback()
            print(f" [X] Gagal melakukan restore: {e}")
            
    except Exception as db_err:
        print(f"Kesalahan koneksi Database: {db_err}")
    finally:
        if 'cursor' in locals():
            cursor.close()
        if 'conn' in locals() and conn.is_connected():
            conn.close()

if __name__ == "__main__":
    parser = argparse.ArgumentParser(description="Script untuk rollback / restore data booking dari file backup JSON.")
    parser.add_argument('backup_file', help="Path ke file backup JSON (misal: backup_INV-xxx.json)")
    parser.add_argument('--execute', action='store_true', help="Eksekusi restore data secara nyata")
    args = parser.parse_args()
    
    run_restore(args.backup_file, dry_run=not args.execute)
