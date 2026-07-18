import mysql.connector
from config import DB_CONFIG
from datetime import datetime, timedelta

# Target data
BOOKING_NUMBER = 'INV-26-0469-e9b68b'
NEW_CHECKIN = datetime(2026, 6, 29, 14, 0, 0)
NEW_CHECKOUT = datetime(2026, 7, 29, 12, 0, 0)
NEW_CHECKIN_DATE = NEW_CHECKIN.date()
NEW_CHECKOUT_DATE = NEW_CHECKOUT.date()

def fix_alicia():
    print(f"\n==================================================")
    print(f"[EXECUTE] Memulai perbaikan Booking Alicia: {BOOKING_NUMBER}")
    print(f"==================================================\n")
    
    try:
        conn = mysql.connector.connect(**DB_CONFIG)
        cursor = conn.cursor(dictionary=True)
        
        # 1. Cari data booking
        cursor.execute("SELECT id, unit_id, guest_id, user_id FROM bookings WHERE booking_number = %s", (BOOKING_NUMBER,))
        booking = cursor.fetchone()
        
        if not booking:
            print(f" [!] Error: Booking {BOOKING_NUMBER} tidak ditemukan.")
            return
            
        b_id = booking['id']
        unit_id = booking['unit_id']
        guest_id = booking['guest_id']
        user_id = booking['user_id']
        
        # Update tables
        try:
            # 2. Bookings
            cursor.execute("""
                UPDATE bookings 
                SET check_in_date = %s, check_out_date = %s, total_nights = 30, stay_type = 'monthly', status = 'checked_out', created_at = %s, updated_at = %s
                WHERE id = %s
            """, (NEW_CHECKIN_DATE, NEW_CHECKOUT_DATE, NEW_CHECKIN, NEW_CHECKIN, b_id))
            
            # 3. Payments
            cursor.execute("""
                UPDATE payments
                SET paid_at = %s, created_at = %s, updated_at = %s
                WHERE booking_id = %s
            """, (NEW_CHECKIN, NEW_CHECKIN, NEW_CHECKIN, b_id))
            
            # 4. Checkins
            cursor.execute("""
                UPDATE checkins
                SET checked_in_at = %s, actual_checkin_time = %s, created_at = %s, updated_at = %s
                WHERE booking_id = %s
            """, (NEW_CHECKIN, NEW_CHECKIN, NEW_CHECKIN, NEW_CHECKIN, b_id))
            
            # 5. Checkouts
            cursor.execute("SELECT id FROM checkouts WHERE booking_id = %s", (b_id,))
            checkout = cursor.fetchone()
            if checkout:
                cursor.execute("""
                    UPDATE checkouts
                    SET checked_out_at = %s, actual_checkout_time = %s, created_at = %s, updated_at = %s
                    WHERE booking_id = %s
                """, (NEW_CHECKOUT, NEW_CHECKOUT, NEW_CHECKOUT, NEW_CHECKOUT, b_id))
            else:
                cursor.execute("""
                    INSERT INTO checkouts (booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at)
                    VALUES (%s, %s, %s, %s, %s, 0, 0, %s, %s)
                """, (b_id, guest_id, user_id, NEW_CHECKOUT, NEW_CHECKOUT, NEW_CHECKOUT, NEW_CHECKOUT))
                
            # 6. Activity Logs
            # General booking logs to checkin time
            cursor.execute("""
                UPDATE activity_logs
                SET occurred_at = %s, created_at = %s, updated_at = %s
                WHERE subject_type = 'App\\\\Models\\\\Booking' AND subject_id = %s AND action != 'checked_out'
            """, (NEW_CHECKIN, NEW_CHECKIN, NEW_CHECKIN, b_id))
            
            # Checkout log to checkout time
            cursor.execute("""
                UPDATE activity_logs
                SET occurred_at = %s, created_at = %s, updated_at = %s
                WHERE subject_type = 'App\\\\Models\\\\Booking' AND subject_id = %s AND action = 'checked_out'
            """, (NEW_CHECKOUT, NEW_CHECKOUT, NEW_CHECKOUT, b_id))
            
            # Check if checkout log exists, if not, create it
            cursor.execute("SELECT id FROM activity_logs WHERE subject_type = 'App\\\\Models\\\\Booking' AND subject_id = %s AND action = 'checked_out'", (b_id,))
            if not cursor.fetchone():
                cursor.execute("""
                    INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)
                    VALUES ('checkout', 'App\\\\Models\\\\Booking', %s, 'checked_out', %s, 'migration_2', %s, %s, %s)
                """, (b_id, user_id, NEW_CHECKOUT, NEW_CHECKOUT, NEW_CHECKOUT))
                
            # 7. Occupancy Snapshots
            cursor.execute("DELETE FROM occupancy_snapshots WHERE booking_id = %s", (b_id,))
            
            curr_date = NEW_CHECKIN_DATE
            while curr_date < NEW_CHECKOUT_DATE:
                cursor.execute("""
                    INSERT IGNORE INTO occupancy_snapshots (unit_id, date, status, booking_id, created_at, updated_at)
                    VALUES (%s, %s, 'occupied', %s, %s, %s)
                """, (unit_id, curr_date, b_id, NEW_CHECKIN, NEW_CHECKIN))
                curr_date += timedelta(days=1)
                
            conn.commit()
            print(f" [V] Sukses merevisi booking Alicia ({BOOKING_NUMBER})!")
            print(f"     Checkin  : {NEW_CHECKIN}")
            print(f"     Checkout : {NEW_CHECKOUT} (1 Bulan)")
            print(f"     Status   : checked_out")
            
        except Exception as e:
            conn.rollback()
            print(f" [!] Gagal saat eksekusi query: {e}")
            
    except Exception as e:
        print(f" [!] Gagal koneksi database: {e}")
    finally:
        if 'cursor' in locals(): cursor.close()
        if 'conn' in locals() and conn.is_connected(): conn.close()

if __name__ == "__main__":
    fix_alicia()
