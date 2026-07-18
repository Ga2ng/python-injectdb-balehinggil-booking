import sys
import mysql.connector
from config import DB_CONFIG

OUTPUT_FILE = 'result_inject_2.txt'

def run_check():
    try:
        conn = mysql.connector.connect(**DB_CONFIG)
        cursor = conn.cursor(dictionary=True)
        
        # Cari pembayaran berdasarkan booking yang bersumber dari migration_2 (Data dari CSV)
        query_csv = """
            SELECT COUNT(*) AS total_rows, SUM(p.amount) AS total_amount
            FROM payments p
            JOIN bookings b ON p.booking_id = b.id
            WHERE b.source = 'migration_2'
        """
        cursor.execute(query_csv)
        result_csv = cursor.fetchone()
        
        # Cari pembayaran khusus (Extend Fee) yang ditandai dengan channel migration_2
        query_extend = """
            SELECT COUNT(*) AS total_rows, SUM(amount) AS total_amount
            FROM payments
            WHERE channel = 'migration_2'
        """
        cursor.execute(query_extend)
        result_extend = cursor.fetchone()
        
        # Kalkulasi
        csv_count = result_csv['total_rows'] or 0
        csv_amount = result_csv['total_amount'] or 0
        
        extend_count = result_extend['total_rows'] or 0
        extend_amount = result_extend['total_amount'] or 0
        
        total_count = csv_count + extend_count
        total_amount = csv_amount + extend_amount
        
        # Format hasil
        output = []
        output.append("=== HASIL PENGECEKAN PAYMENT MIGRATION_2 ===")
        output.append("")
        output.append(f"1. Pembayaran dari Injeksi Data CSV (bookings.source = 'migration_2'):")
        output.append(f"   - Jumlah Transaksi : {csv_count} transaksi")
        output.append(f"   - Total Nominal    : Rp {csv_amount:,.0f}")
        output.append("")
        output.append(f"2. Pembayaran dari Injeksi Extend Fee (payments.channel = 'migration_2'):")
        output.append(f"   - Jumlah Transaksi : {extend_count} transaksi")
        output.append(f"   - Total Nominal    : Rp {extend_amount:,.0f}")
        output.append("")
        output.append("-" * 50)
        output.append(f"TOTAL KESELURUHAN MIGRATION_2:")
        output.append(f"   - Total Transaksi  : {total_count} transaksi")
        output.append(f"   - Total Nominal    : Rp {total_amount:,.0f}")
        output.append("-" * 50)
        
        result_text = "\n".join(output)
        
        with open(OUTPUT_FILE, 'w', encoding='utf-8') as f:
            f.write(result_text)
            
        print(f"Hasil pengecekan berhasil disimpan ke: {OUTPUT_FILE}")
        print(result_text)
        
    except Exception as e:
        print(f"Terjadi kesalahan: {e}")
    finally:
        if 'cursor' in locals():
            cursor.close()
        if 'conn' in locals() and conn.is_connected():
            conn.close()

if __name__ == "__main__":
    run_check()
