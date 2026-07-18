import mysql.connector
from config import DB_CONFIG
from datetime import datetime

# Daftar Invoices beserta nominal biaya extend-nya
EXTEND_FEES = [
    {'booking_number': 'INV-26-0168-be22f5', 'amount': 40000},
    {'booking_number': 'INV-26-0144-90d3bd', 'amount': 100000},
    {'booking_number': 'INV-26-0184-077864', 'amount': 50000},
    {'booking_number': 'INV-26-0169-3201af', 'amount': 250000},
]

SOURCE_MARKER = 'migration_2'

def inject_extend_fee():
    try:
        conn = mysql.connector.connect(**DB_CONFIG)
        cursor = conn.cursor(dictionary=True)
        
        # Ambil payment_type_id (asumsi ID 1 untuk cash/default)
        cursor.execute("SELECT id FROM payment_types LIMIT 1")
        payment_type = cursor.fetchone()
        payment_type_id = payment_type['id'] if payment_type else 1
        
        for fee_data in EXTEND_FEES:
            booking_num = fee_data['booking_number']
            fee_amount = fee_data['amount']
            
            print(f"Memproses biaya extend Rp {fee_amount:,} untuk {booking_num}...")
            
            # 1. Cari data booking dan jam checkout
            cursor.execute("""
                SELECT b.id, b.user_id, c.actual_checkout_time 
                FROM bookings b
                LEFT JOIN checkouts c ON c.booking_id = b.id
                WHERE b.booking_number = %s
            """, (booking_num,))
            booking = cursor.fetchone()
            
            if not booking:
                print(f" [!] Error: Booking dengan nomor {booking_num} tidak ditemukan di database.")
                continue
                
            booking_id = booking['id']
            user_id = booking['user_id']
            checkout_time = booking['actual_checkout_time']
            
            # Jika belum ada checkout_time, kita fallback ke NOW()
            time_value = checkout_time if checkout_time else datetime.now()
            
            try:
                # 2. Update total_amount di tabel bookings
                update_booking_query = """
                    UPDATE bookings 
                    SET total_amount = total_amount + %s,
                        updated_at = NOW()
                    WHERE id = %s
                """
                cursor.execute(update_booking_query, (fee_amount, booking_id))
                
                # 3. Insert data pembayaran baru (payments)
                insert_payment_query = """
                    INSERT INTO payments (
                        booking_id, payment_type_id, channel, amount, currency, 
                        status, paid_at, created_at, updated_at
                    ) VALUES (%s, %s, 'migration_2', %s, 'IDR', 'full', %s, NOW(), NOW())
                """
                cursor.execute(insert_payment_query, (booking_id, payment_type_id, fee_amount, time_value))
                
                # 4. Insert activity log
                insert_log_query = """
                    INSERT INTO activity_logs (
                        type, subject_type, subject_id, action, user_id, 
                        source, occurred_at, created_at, updated_at
                    ) VALUES ('payment', 'App\\\\Models\\\\Booking', %s, 'payment_recorded', %s, %s, %s, NOW(), NOW())
                """
                cursor.execute(insert_log_query, (booking_id, user_id, SOURCE_MARKER, time_value))
                
                conn.commit()
                print(f" [V] Berhasil inject extend fee untuk {booking_num} pada waktu {time_value}.")
            except Exception as e:
                conn.rollback()
                print(f" [X] Gagal memproses {booking_num}: {e}")
                
    except Exception as db_err:
        print(f"Kesalahan koneksi Database: {db_err}")
    finally:
        if 'cursor' in locals():
            cursor.close()
        if 'conn' in locals() and conn.is_connected():
            conn.close()

if __name__ == "__main__":
    inject_extend_fee()

