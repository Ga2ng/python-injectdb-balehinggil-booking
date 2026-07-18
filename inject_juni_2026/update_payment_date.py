import mysql.connector
from config import DB_CONFIG

BOOKING_NUMBER = 'INV-26-0590-8405cc'
NEW_DATE = '2026-06-20 14:00:00'

def update_payment_date():
    print(f"\n==================================================")
    print(f"[EXECUTE] Mengubah tanggal payment {BOOKING_NUMBER} ke 20 Juni 2026")
    print(f"==================================================\n")
    
    try:
        conn = mysql.connector.connect(**DB_CONFIG)
        cursor = conn.cursor(dictionary=True)
        
        # Cari booking ID
        cursor.execute("SELECT id FROM bookings WHERE booking_number = %s", (BOOKING_NUMBER,))
        booking = cursor.fetchone()
        
        if not booking:
            print(f" [!] Error: Booking {BOOKING_NUMBER} tidak ditemukan.")
            return
            
        b_id = booking['id']
        
        try:
            # Update payments table
            cursor.execute("""
                UPDATE payments 
                SET paid_at = %s, created_at = %s, updated_at = %s
                WHERE booking_id = %s
            """, (NEW_DATE, NEW_DATE, NEW_DATE, b_id))
            
            # Update activity_logs for payment_recorded
            cursor.execute("""
                UPDATE activity_logs 
                SET occurred_at = %s, created_at = %s, updated_at = %s
                WHERE subject_type = 'App\\\\Models\\\\Booking' AND subject_id = %s AND action = 'payment_recorded'
            """, (NEW_DATE, NEW_DATE, NEW_DATE, b_id))
            
            conn.commit()
            print(f" [V] Berhasil! Tanggal riwayat transaksi untuk {BOOKING_NUMBER} telah dirubah ke {NEW_DATE}.")
            
        except Exception as e:
            conn.rollback()
            print(f" [!] Gagal saat eksekusi query: {e}")
            
    except Exception as e:
        print(f" [!] Gagal koneksi database: {e}")
    finally:
        if 'cursor' in locals(): cursor.close()
        if 'conn' in locals() and conn.is_connected(): conn.close()

if __name__ == "__main__":
    update_payment_date()
