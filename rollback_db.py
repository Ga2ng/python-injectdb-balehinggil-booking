import os
import json
import mysql.connector

# DB Config (From .env)
DB_CONFIG = {
    'host': '127.0.0.1',
    'port': 3308,
    'user': 'root',
    'password': '',
    'database': 'apartement_db',
    'autocommit': False
}

BASE_DIR = os.path.dirname(__file__)
IDS_JSON = os.path.join(BASE_DIR, 'injected_ids.json')

def rollback():
    if not os.path.exists(IDS_JSON):
        print(f"File tracking ID tidak ditemukan di: {IDS_JSON}")
        print("Tidak ada data yang bisa di-rollback.")
        return

    try:
        with open(IDS_JSON, 'r') as f:
            data = json.load(f)
    except Exception as e:
        print(f"Gagal membaca file tracking: {e}")
        return

    booking_ids = data.get('booking_ids', [])
    guest_ids = data.get('guest_ids', [])

    if not booking_ids and not guest_ids:
        print("Tidak ada ID yang tercatat untuk di-rollback.")
        return

    print(f"Memulai rollback untuk {len(booking_ids)} bookings dan {len(guest_ids)} guests baru...")

    try:
        conn = mysql.connector.connect(**DB_CONFIG)
        cursor = conn.cursor()
        
        conn.start_transaction()
        
        # 1. Rollback Activity Logs (by subject_id / booking)
        if booking_ids:
            format_strings = ','.join(['%s'] * len(booking_ids))
            cursor.execute(f"DELETE FROM activity_logs WHERE subject_id IN ({format_strings}) AND subject_type = 'App\\\\Models\\\\Booking' AND source = 'migration'", tuple(booking_ids))
            print(f"- Menghapus log aktivitas: {cursor.rowcount} baris")

            # 2. Rollback Occupancy Snapshots
            cursor.execute(f"DELETE FROM occupancy_snapshots WHERE booking_id IN ({format_strings})", tuple(booking_ids))
            print(f"- Menghapus occupancy snapshots: {cursor.rowcount} baris")

            # 3. Rollback Checkouts
            cursor.execute(f"DELETE FROM checkouts WHERE booking_id IN ({format_strings})", tuple(booking_ids))
            print(f"- Menghapus checkouts: {cursor.rowcount} baris")

            # 4. Rollback Checkins
            cursor.execute(f"DELETE FROM checkins WHERE booking_id IN ({format_strings})", tuple(booking_ids))
            print(f"- Menghapus checkins: {cursor.rowcount} baris")

            # 5. Rollback Payments
            cursor.execute(f"DELETE FROM payments WHERE booking_id IN ({format_strings})", tuple(booking_ids))
            print(f"- Menghapus payments: {cursor.rowcount} baris")

            # 6. Rollback Bookings
            cursor.execute(f"DELETE FROM bookings WHERE id IN ({format_strings}) AND source = 'migration'", tuple(booking_ids))
            print(f"- Menghapus bookings: {cursor.rowcount} baris")

        # 7. Rollback Guests
        if guest_ids:
            format_strings_guest = ','.join(['%s'] * len(guest_ids))
            cursor.execute(f"DELETE FROM guests WHERE id IN ({format_strings_guest})", tuple(guest_ids))
            print(f"- Menghapus guests (yang dibuat saat injeksi): {cursor.rowcount} baris")

        conn.commit()
        print("\nRollback berhasil! Semua data yang diinjeksi sebelumnya telah dihapus dari database.")
        
        # Opsi: Ganti nama file json agar tidak sengaja di-rollback dua kali
        os.rename(IDS_JSON, IDS_JSON + ".done")
        
    except Exception as e:
        conn.rollback()
        print(f"\nTerjadi error saat rollback: {e}")
        print("Proses di-batalkan, tidak ada data yang terhapus.")
    finally:
        if 'cursor' in locals():
            cursor.close()
        if 'conn' in locals() and conn.is_connected():
            conn.close()

if __name__ == "__main__":
    rollback()
