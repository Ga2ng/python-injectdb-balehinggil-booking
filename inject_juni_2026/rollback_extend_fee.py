import sys
import mysql.connector
from config import DB_CONFIG

# Daftar Invoices beserta nominal biaya extend-nya (Sama dengan script inject)
EXTEND_FEES = [
    {'booking_number': 'INV-26-0168-be22f5', 'amount': 40000},
    {'booking_number': 'INV-26-0144-90d3bd', 'amount': 100000},
    {'booking_number': 'INV-26-0184-077864', 'amount': 50000},
    {'booking_number': 'INV-26-0169-3201af', 'amount': 250000},
]

SOURCE_MARKER = 'migration_2'

def run_rollback(dry_run=True):
    mode_text = "[DRY RUN] " if dry_run else "[EXECUTE] "
    print(f"\n{'='*50}")
    print(f"{mode_text}Memulai proses Rollback Extend Fee")
    print(f"{'='*50}\n")
    
    try:
        conn = mysql.connector.connect(**DB_CONFIG)
        cursor = conn.cursor(dictionary=True)
        
        for fee_data in EXTEND_FEES:
            booking_num = fee_data['booking_number']
            fee_amount = fee_data['amount']
            
            print(f"-> Memproses rollback untuk invoice {booking_num} (Rp {fee_amount:,})")
            
            # 1. Cari data booking
            cursor.execute("SELECT id, total_amount FROM bookings WHERE booking_number = %s", (booking_num,))
            booking = cursor.fetchone()
            
            if not booking:
                print(f"   [!] Error: Booking {booking_num} tidak ditemukan, dilewati.")
                continue
                
            booking_id = booking['id']
            current_total = booking['total_amount']
            new_total = float(current_total) - float(fee_amount)
            
            try:
                # 2. Revert total_amount di tabel bookings
                if not dry_run:
                    update_booking_query = """
                        UPDATE bookings 
                        SET total_amount = total_amount - %s,
                            updated_at = NOW()
                        WHERE id = %s
                    """
                    cursor.execute(update_booking_query, (fee_amount, booking_id))
                print(f"   [V] Revert total_amount: Rp {current_total:,} -> Rp {new_total:,}")
                
                # 3. Hapus data pembayaran (payments) yang cocok
                # Kita mencari 1 payment terakhir yang channel='migration_2'
                find_payment_query = """
                    SELECT id FROM payments 
                    WHERE booking_id = %s AND amount = %s AND channel = 'migration_2' 
                    ORDER BY created_at DESC LIMIT 1
                """
                cursor.execute(find_payment_query, (booking_id, fee_amount))
                payment_record = cursor.fetchone()
                
                if payment_record:
                    if not dry_run:
                        cursor.execute("DELETE FROM payments WHERE id = %s", (payment_record['id'],))
                    print(f"   [V] Hapus payment record ID: {payment_record['id']}")
                else:
                    print(f"   [!] Peringatan: Data payment sebesar Rp {fee_amount:,} tidak ditemukan!")
                
                # 4. Hapus activity log yang kita tandai migration_2
                find_log_query = """
                    SELECT id FROM activity_logs 
                    WHERE subject_id = %s AND source = %s AND action = 'payment_recorded'
                """
                cursor.execute(find_log_query, (booking_id, SOURCE_MARKER))
                logs = cursor.fetchall()
                
                if logs:
                    log_ids = [str(log['id']) for log in logs]
                    if not dry_run:
                        # Menghapus logs sekaligus
                        format_strings = ','.join(['%s'] * len(log_ids))
                        cursor.execute(f"DELETE FROM activity_logs WHERE id IN ({format_strings})", tuple(log_ids))
                    print(f"   [V] Hapus activity_logs ID: {', '.join(log_ids)}")
                else:
                    print(f"   [!] Peringatan: Tidak ada activity_log dengan marker '{SOURCE_MARKER}'.")
                
                if dry_run:
                    conn.rollback() # Selalu pastikan ter-rollback jika mode dry-run (meskipun tidak ada perintah DML yang dieksekusi)
                else:
                    conn.commit()
                    
                print(f"   Status: {'Simulasi Berhasil' if dry_run else 'Rollback Selesai'}\n")
                
            except Exception as e:
                conn.rollback()
                print(f"   [X] Gagal memproses {booking_num}: {e}\n")
                
    except Exception as db_err:
        print(f"Kesalahan koneksi Database: {db_err}")
    finally:
        if 'cursor' in locals():
            cursor.close()
        if 'conn' in locals() and conn.is_connected():
            conn.close()

if __name__ == "__main__":
    import argparse
    parser = argparse.ArgumentParser(description="Rollback script untuk extend fee.")
    parser.add_argument('--execute', action='store_true', help="Jalankan rollback secara nyata ke database (jika tidak ada flag ini, akan jalan sebagai Dry Run)")
    args = parser.parse_args()
    
    # Jika parameter --execute dipanggil, dry_run = False
    run_rollback(dry_run=not args.execute)
