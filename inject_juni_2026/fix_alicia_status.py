import mysql.connector
from config import DB_CONFIG

BOOKING_NUMBER = 'INV-26-0469-e9b68b'

def fix_alicia_status():
    print(f"\n==================================================")
    print(f"[EXECUTE] Mengubah status Alicia ({BOOKING_NUMBER}) kembali ke checked_in")
    print(f"==================================================\n")
    
    try:
        conn = mysql.connector.connect(**DB_CONFIG)
        cursor = conn.cursor(dictionary=True)
        
        cursor.execute("SELECT id FROM bookings WHERE booking_number = %s", (BOOKING_NUMBER,))
        booking = cursor.fetchone()
        
        if not booking:
            print(f" [!] Error: Booking tidak ditemukan.")
            return
            
        b_id = booking['id']
        
        try:
            # 1. Update status booking
            cursor.execute("UPDATE bookings SET status = 'checked_in' WHERE id = %s", (b_id,))
            
            # 2. Hapus checkout record
            cursor.execute("DELETE FROM checkouts WHERE booking_id = %s", (b_id,))
            
            # 3. Hapus activity_log checkout
            cursor.execute("DELETE FROM activity_logs WHERE subject_type = 'App\\\\Models\\\\Booking' AND subject_id = %s AND action = 'checked_out'", (b_id,))
            
            conn.commit()
            print(f" [V] Berhasil! Booking Alicia sekarang berstatus 'checked_in'.")
            print(f" [V] Data checkouts & logs checkout telah dihapus.")
            
        except Exception as e:
            conn.rollback()
            print(f" [!] Gagal saat eksekusi query: {e}")
            
    except Exception as e:
        print(f" [!] Gagal koneksi database: {e}")
    finally:
        if 'cursor' in locals(): cursor.close()
        if 'conn' in locals() and conn.is_connected(): conn.close()

if __name__ == "__main__":
    fix_alicia_status()
