import mysql.connector
from config import DB_CONFIG

try:
    conn = mysql.connector.connect(**DB_CONFIG)
    cursor = conn.cursor()
    
    # Hapus Guest yang dibuat hari ini NAMUN pastikan mereka TIDAK MEMILIKI booking sama sekali
    # (Karena booking hasil injeksi sudah dihapus oleh rollback_injections.py, 
    # maka guest buatan injektor akan yatim piatu / 0 booking)
    cursor.execute("""
        DELETE FROM guests 
        WHERE created_at >= '2026-06-09' 
        AND id NOT IN (SELECT DISTINCT guest_id FROM bookings)
    """)
    print(f"Guests deleted (Orphaned): {cursor.rowcount}")
    
    # Hapus Units anomali (seperti unit '-') yang yatim piatu / tidak dipakai
    cursor.execute("""
        DELETE FROM units 
        WHERE created_at >= '2026-06-09' 
        AND id NOT IN (SELECT DISTINCT unit_id FROM bookings)
    """)
    print(f"Units deleted: {cursor.rowcount}")
    
    # Hapus Users dummy
    cursor.execute("DELETE FROM users WHERE email LIKE '%@hotelify.com'")
    print(f"Users deleted: {cursor.rowcount}")
    
    conn.commit()
    print("Masterdata rollback sukses!")
except Exception as e:
    print(f"Error: {e}")
finally:
    if 'conn' in locals() and conn.is_connected():
        cursor.close()
        conn.close()
