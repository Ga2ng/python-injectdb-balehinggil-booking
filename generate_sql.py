import csv
import os
import uuid
import hashlib
import random
from datetime import datetime, timedelta

# Konfigurasi Folder
INPUT_CSV = os.path.join(os.path.dirname(__file__), 'csv', 'data.csv')
OUTPUT_SQL = os.path.join(os.path.dirname(__file__), 'sql', 'import_booking.sql')

# Konfigurasi ID Database (Harus disesuaikan dengan database Anda)
# Untuk memudahkan, kita asumsikan ID Farel = 2 (Cek di tabel users)
# Anda bisa menambahkan map dictionary untuk mapping nama ke ID
USER_MAPPING = {
    'Farel': 2
}

def generate_booking_number(year):
    # Format INV-YY-NNNN-HASH
    seq = random.randint(1000, 9999)
    hash_str = hashlib.md5(str(uuid.uuid4()).encode()).hexdigest()[:6]
    return f"INV-{year}-{seq}-{hash_str}"

def process_csv():
    if not os.path.exists(INPUT_CSV):
        print(f"File CSV tidak ditemukan: {INPUT_CSV}")
        print("Silakan letakkan file data CSV Anda di dalam folder 'csv' dengan nama 'data.csv'")
        return

    sql_statements = []
    
    with open(INPUT_CSV, mode='r', encoding='utf-8') as file:
        reader = csv.DictReader(file, delimiter='\t') # Sesuaikan delimiter (, atau \t)
        
        for row in reader:
            # TODO: Tambahkan logika parsing per baris di sini berdasarkan implementation_plan
            # row['NAMA TAMU'], row['NO ID'], dll.
            
            # 1. Parsing Tanggal
            # 2. SQL Insert Guests
            # 3. SQL Insert Bookings
            # 4. SQL Insert Payments
            # 5. SQL Insert Checkins/Checkouts
            # 6. SQL Insert Occupancy Snapshots
            # 7. SQL Insert Activity Logs
            
            pass

    # Tulis ke file output
    with open(OUTPUT_SQL, mode='w', encoding='utf-8') as f:
        f.write("\n".join(sql_statements))
    
    print(f"Selesai! File SQL telah dibuat di: {OUTPUT_SQL}")

if __name__ == "__main__":
    process_csv()
