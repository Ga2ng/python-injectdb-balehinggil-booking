import csv
import os
import mysql.connector

# DB Config (From .env)
from config import DB_CONFIG

BASE_DIR = os.path.dirname(__file__)
INPUT_CSV = os.path.join(BASE_DIR, 'csv', 'REKAP TAMU BELUM TERINPUT HOTELIFY_2.csv')

def check_anomalies():
    if not os.path.exists(INPUT_CSV):
        print(f"File CSV tidak ditemukan: {INPUT_CSV}")
        return

    try:
        conn = mysql.connector.connect(**DB_CONFIG)
        cursor = conn.cursor(dictionary=True)
    except Exception as db_err:
        print(f"Gagal koneksi database awal: {db_err}")
        return

    unregistered_units = set()
    total_rows = 0
    
    with open(INPUT_CSV, mode='r', encoding='utf-8-sig') as file:
        reader = csv.DictReader(file, delimiter=';')
        
        for row_num, row in enumerate(reader, start=2):
            if not row.get('NAMA TAMU') or row['NAMA TAMU'].strip() == '':
                continue
                
            total_rows += 1
            unit_number = row.get('UNIT', '').strip()
            
            if not unit_number or unit_number == '-':
                print(f"Baris {row_num}: Unit kosong atau '-' (Tamu: {row.get('NAMA TAMU')})")
                continue
                
            cursor.execute("SELECT id FROM units WHERE unit_number = %s LIMIT 1", (unit_number,))
            res = cursor.fetchone()
            
            if not res:
                unregistered_units.add(unit_number)
                print(f"Baris {row_num}: Unit '{unit_number}' tidak terdaftar di database (Tamu: {row.get('NAMA TAMU')})")
    
    cursor.close()
    conn.close()
    
    print("\n=== HASIL PENGECEKAN ANOMALI ===")
    print(f"Total baris valid yang diproses: {total_rows}")
    if unregistered_units:
        print("Terdapat unit yang tidak terdaftar:")
        for u in unregistered_units:
            print(f" - {u}")
    else:
        print("Semua unit terdaftar di database (Aman!).")

if __name__ == "__main__":
    check_anomalies()
