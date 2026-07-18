import mysql.connector
from config import DB_CONFIG
from datetime import datetime

# Data target
BOOKING_NUMBER = 'INV-2026-7273-140bbc'
FEE_AMOUNT = 200000
INJECT_DATE = '2026-06-12 08:00:00'
SOURCE_MARKER = 'migration_2'

def inject_extend_fee():
    print(f"\n==================================================")
    print(f"[EXECUTE] Inject Extend Fee Rp {FEE_AMOUNT:,} untuk {BOOKING_NUMBER}")
    print(f"==================================================\n")
    
    try:
        conn = mysql.connector.connect(**DB_CONFIG)
        cursor = conn.cursor(dictionary=True)
        
        # Ambil payment_type_id (asumsi ID 1 untuk cash/default)
        cursor.execute("SELECT id FROM payment_types LIMIT 1")
        payment_type = cursor.fetchone()
        payment_type_id = payment_type['id'] if payment_type else 1
        
        # 1. Cari data booking
        cursor.execute("SELECT id, user_id FROM bookings WHERE booking_number = %s", (BOOKING_NUMBER,))
        booking = cursor.fetchone()
        
        if not booking:
            print(f" [!] Error: Booking dengan nomor {BOOKING_NUMBER} tidak ditemukan di database.")
            return
            
        booking_id = booking['id']
        user_id = booking['user_id']
        
        try:
            # 2. Update total_amount di tabel bookings
            update_booking_query = """
                UPDATE bookings 
                SET total_amount = total_amount + %s,
                    updated_at = %s
                WHERE id = %s
            """
            cursor.execute(update_booking_query, (FEE_AMOUNT, INJECT_DATE, booking_id))
            
            # 3. Masukkan data pembayaran ke tabel payments
            insert_payment_query = """
                INSERT INTO payments 
                (booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at)
                VALUES (%s, %s, %s, %s, 'IDR', 'full', %s, %s, %s)
            """
            cursor.execute(insert_payment_query, (
                booking_id, payment_type_id, SOURCE_MARKER, FEE_AMOUNT, INJECT_DATE, INJECT_DATE, INJECT_DATE
            ))
            
            payment_id = cursor.lastrowid
            
            conn.commit()
            print(f" [V] Berhasil inject extend fee sebesar Rp {FEE_AMOUNT:,} untuk {BOOKING_NUMBER}.")
            print(f"     Tanggal transaksi diset ke: {INJECT_DATE}")
            
        except Exception as e:
            conn.rollback()
            print(f" [!] Terjadi kesalahan saat mengupdate database: {e}")
            
    except Exception as db_e:
        print(f" [!] Gagal koneksi database: {db_e}")
    finally:
        if 'cursor' in locals(): cursor.close()
        if 'conn' in locals() and conn.is_connected(): conn.close()

if __name__ == "__main__":
    inject_extend_fee()
