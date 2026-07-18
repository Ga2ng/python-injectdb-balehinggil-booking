import csv
import os
import uuid
import hashlib
import random
import re
import json
from datetime import datetime, timedelta, date, time
import mysql.connector

# DB Config (From .env)
from config import DB_CONFIG

BASE_DIR = os.path.dirname(__file__)
INPUT_CSV = os.path.join(BASE_DIR, 'csv', 'REKAP TAMU BELUM TERINPUT HOTELIFY_2.csv')
REPORT_TXT = os.path.join(BASE_DIR, 'injector_report_2.txt')
IDS_JSON = os.path.join(BASE_DIR, 'injected_ids_2.json')
SQL_OUT = os.path.join(BASE_DIR, 'sql', 'import_booking_2.sql')

def parse_date(date_str):
    date_str = date_str.strip().lower()
    if not date_str:
        return None
    
    # Remove range if it exists (e.g. 9-10 Juni -> 9 Juni)
    date_str = re.sub(r'(\d+)\s*-\s*\d+', r'\1', date_str)
    date_str = date_str.replace('.', ' ')
    parts = date_str.split()
    if len(parts) >= 2:
        day = int(re.sub(r'\D', '', parts[0]) or 1)
        month_str = parts[1]
        year_str = re.sub(r'\D', '', parts[2]) if len(parts) >= 3 else ''
        year = int(year_str) if year_str else 2026
        
        months_map = {
            'januari': 1, 'jan': 1, 'january': 1,
            'februari': 2, 'feb': 2, 'february': 2,
            'maret': 3, 'mar': 3, 'march': 3,
            'april': 4, 'apr': 4,
            'mei': 5, 'may': 5,
            'juni': 6, 'jun': 6, 'june': 6,
            'juli': 7, 'jul': 7, 'july': 7,
            'agustus': 8, 'agu': 8, 'aug': 8, 'august': 8,
            'september': 9, 'sep': 9,
            'oktober': 10, 'okt': 10, 'oct': 10, 'october': 10,
            'november': 11, 'nov': 11,
            'desember': 12, 'des': 12, 'dec': 12, 'december': 12
        }
        
        month = months_map.get(month_str, 1)
        return date(year, month, day)
        
    return None

def parse_time(time_str):
    time_str = time_str.strip()
    if not time_str or time_str == '-':
        return time(0, 0, 0)
    time_str = time_str.replace('.', ':')
    try:
        parts = time_str.split(':')
        if len(parts) >= 2:
            h = int(parts[0])
            m = int(parts[1])
            s = int(parts[2]) if len(parts) > 2 else 0
            return time(h, m, s)
    except ValueError:
        pass
    return time(0, 0, 0)

def parse_currency(curr_str):
    if not curr_str or curr_str == '-':
        return 0
    curr_str = curr_str.replace('Rp', '').replace(',', '').replace('.', '').replace('"', '').strip()
    if not curr_str:
        return 0
    try:
        return int(curr_str)
    except:
        return 0

def generate_booking_number(year):
    seq = random.randint(1000, 9999)
    hash_str = hashlib.md5(str(uuid.uuid4()).encode()).hexdigest()[:6]
    return f"INV-{year}-{seq}-{hash_str}"

def get_or_create_unit(cursor, unit_number):
    unit_number = unit_number.strip()
    if not unit_number or unit_number == '-':
        raise ValueError("Unit kosong atau tidak valid (-)")
        
    cursor.execute("SELECT id FROM units WHERE unit_number = %s LIMIT 1", (unit_number,))
    res = cursor.fetchone()
    if res:
        return res['id']
        
    raise ValueError(f"Unit '{unit_number}' tidak terdaftar di database")

def ensure_users_exist(cursor):
    users = [
        (13, 'Nafi', 'nafi@hotelify.com'),
        (14, 'Lia', 'lia@hotelify.com'),
        (15, 'Farel', 'farel@hotelify.com'),
        (17, 'Bella', 'bella@hotelify.com'),
    ]
    for uid, name, email in users:
        cursor.execute("SELECT id FROM users WHERE id = %s", (uid,))
        if not cursor.fetchone():
            try:
                cursor.execute(
                    "INSERT INTO users (id, name, email, password, role_id, created_at, updated_at) "
                    "VALUES (%s, %s, %s, '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 1, NOW(), NOW())",
                    (uid, name, email)
                )
            except Exception as e:
                print(f"Gagal membuat user {name}: {e}")

def get_or_create_guest(cursor, name, id_type, id_number):
    cursor.execute("SELECT id FROM guests WHERE id_number = %s OR name = %s LIMIT 1", (id_number, name))
    res = cursor.fetchone()
    if res:
        guest_id = res['id']
        cursor.execute("UPDATE guests SET total_orders = total_orders + 1, updated_at = NOW() WHERE id = %s", (guest_id,))
        return guest_id
    
    cursor.execute(
        "INSERT INTO guests (name, id_type, id_number, total_orders, created_at, updated_at) "
        "VALUES (%s, %s, %s, 1, NOW(), NOW())",
        (name, id_type, id_number)
    )
    return cursor.lastrowid

def process_csv():
    if not os.path.exists(INPUT_CSV):
        print(f"File CSV tidak ditemukan: {INPUT_CSV}")
        return

    success_convert = []
    fail_convert = []
    success_inject = []
    fail_inject = []
    sql_statements_all = []
    anomali_data = []
    
    failed_rows_csv = []
    success_money = 0
    fail_money = 0
    headers = None

    marketing_map = {
        'farel': 15,
        'lia': 14,
        'nafi': 13,
        'bella': 17
    }

    try:
        conn = mysql.connector.connect(**DB_CONFIG)
        cursor = conn.cursor(dictionary=True)
        ensure_users_exist(cursor)
        conn.commit()
    except Exception as db_err:
        print(f"Gagal koneksi database awal: {db_err}")
        return

    with open(INPUT_CSV, mode='r', encoding='utf-8-sig') as file:
        reader = csv.DictReader(file, delimiter=',')
        headers = reader.fieldnames
        
        for row_num, row in enumerate(reader, start=2):
            if not row.get('NAMA TAMU') or row['NAMA TAMU'].strip() == '':
                continue
                
            guest_name = row['NAMA TAMU'].strip()
            row_label = f"Baris {row_num}: {guest_name}"
            
            jam_checkin_raw = row.get('JAM CHECK-IN', '').strip()
            jam_checkout_raw = row.get('JAM CHECK-OUT', '').strip()
            metode_pembayaran = row.get('METODE PEMBAYARAN', '').strip().lower()
            durasi_raw = row.get('DURASI', '').strip().upper()
            
            try:
                # == DATA CONVERSION PHASE ==
                id_type = row['ID'].strip() if row.get('ID') else 'KTP'
                id_number = row['NO ID'].strip() if row.get('NO ID') else f"DUMMY-{uuid.uuid4().hex[:8]}"
                
                check_in_date_raw = parse_date(row['TANGGAL MASUK'])
                if not check_in_date_raw:
                    raise ValueError(f"Format tanggal tidak valid: {row['TANGGAL MASUK']}")
                    
                unit_number = row['UNIT'].strip()
                
                jam_checkin = parse_time(jam_checkin_raw)
                jam_checkout = parse_time(jam_checkout_raw)
                
                marketing_raw = row['MARKETING'].strip().lower() if row.get('MARKETING') else ''
                user_id = 1
                for key, val in marketing_map.items():
                    if key in marketing_raw:
                        user_id = val
                        break
                        
                sql_user_id = str(user_id) if user_id != 0 else "NULL"
                
                durasi = durasi_raw if durasi_raw else '1 HARI'
                stay_type = 'daily'
                total_nights = 1
                
                if 'TAHUN' in durasi:
                    stay_type = 'yearly'
                    total_nights = 365
                elif 'BULAN' in durasi:
                    stay_type = 'monthly'
                    total_nights = 30
                else:
                    match = re.search(r'\d+', durasi)
                    if match:
                        total_nights = int(match.group())
                        
                check_out_date_raw = check_in_date_raw + timedelta(days=total_nights)
                
                total_amount = parse_currency(row.get('NOMINAL FULL', '0'))
                paid_amount = parse_currency(row.get('TRANSAKSI', '0'))
                if total_amount == 0:
                    total_amount = paid_amount
                    
                channel = 'ota' if 'booking' in metode_pembayaran else 'cash'
                payment_status = 'partial' if paid_amount < total_amount else 'full'
                
                # STATUS LOGIC
                status = 'checked_out' # Default fallback
                
                if 'TAHUN' in durasi:
                    status = 'checked_in'
                elif 'BULAN' in durasi:
                    if check_out_date_raw > date(2026, 6, 10):
                        status = 'checked_in'
                    else:
                        status = 'checked_out'
                else:
                    if not jam_checkin_raw or jam_checkin_raw == '-':
                        status = 'checked_out'
                    elif jam_checkout_raw and jam_checkout_raw != '-':
                        status = 'checked_out'
                    else:
                        status = 'checked_in'

                # PURE PYTHON DB OPS TO PREPARE FOREIGN KEYS (Unit & Guest)
                try:
                    conn.start_transaction()
                    unit_id = get_or_create_unit(cursor, unit_number)
                    guest_id = get_or_create_guest(cursor, guest_name, id_type, id_number)
                    conn.commit()
                except Exception as db_err:
                    conn.rollback()
                    raise ValueError(f"Gagal menyiapkan unit/guest: {db_err}")

                # == GENERATE PURE SQL ==
                sq_guest_name = guest_name.replace("'", "\\'")
                booking_number = generate_booking_number(check_in_date_raw.year)
                
                actual_checkin = datetime.combine(check_in_date_raw, jam_checkin)
                if not jam_checkin_raw or jam_checkin_raw == '-':
                    jam_transaction = f"'{datetime.combine(check_in_date_raw, time(14, 0))}'" # Default 14:00
                else:
                    jam_transaction = f"'{actual_checkin}'"
                
                row_sql = []
                row_sql.append(f"-- ==================================================")
                row_sql.append(f"-- {row_label}")
                row_sql.append(f"-- ==================================================")
                
                row_sql.append(f"SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);")
                
                # Booking
                row_sql.append(f"INSERT INTO bookings (")
                row_sql.append(f"    booking_number, unit_id, guest_id, user_id, booking_by, ")
                row_sql.append(f"    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, ")
                row_sql.append(f"    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at")
                row_sql.append(f") VALUES (")
                row_sql.append(f"    '{booking_number}', {unit_id}, {guest_id}, {sql_user_id}, {sql_user_id}, ")
                row_sql.append(f"    '{sq_guest_name}', '{check_in_date_raw}', '{check_out_date_raw}', '{stay_type}', 1, {total_nights}, ")
                row_sql.append(f"    '{status}', {total_amount}, {total_amount}, 'IDR', 'migration_2', @payment_type_id, {jam_transaction}, {jam_transaction}")
                row_sql.append(f");")
                row_sql.append(f"SET @booking_id = LAST_INSERT_ID();")
                
                # Payment
                row_sql.append(f"INSERT INTO payments (")
                row_sql.append(f"    booking_id, payment_type_id, channel, amount, currency, status, paid_at, created_at, updated_at")
                row_sql.append(f") VALUES (@booking_id, @payment_type_id, '{channel}', {paid_amount}, 'IDR', '{payment_status}', {jam_transaction}, {jam_transaction}, {jam_transaction});")
                
                # Checkin
                if status in ['checked_in', 'checked_out']:
                    actual_checkin = datetime.combine(check_in_date_raw, jam_checkin)
                    row_sql.append(f"INSERT INTO checkins (")
                    row_sql.append(f"    booking_id, guest_id, checked_in_by, checked_in_at, actual_checkin_time, deposit_amount, created_at, updated_at")
                    row_sql.append(f") VALUES (@booking_id, {guest_id}, {sql_user_id}, '{actual_checkin}', '{actual_checkin}', 0, {jam_transaction}, {jam_transaction});")
                    
                # Checkout
                if status == 'checked_out':
                    actual_checkout = datetime.combine(check_out_date_raw, jam_checkout)
                    row_sql.append(f"INSERT INTO checkouts (")
                    row_sql.append(f"    booking_id, guest_id, checked_out_by, checked_out_at, actual_checkout_time, late_fee, damage_fee, created_at, updated_at")
                    row_sql.append(f") VALUES (@booking_id, {guest_id}, {sql_user_id}, '{actual_checkout}', '{actual_checkout}', 0, 0, {jam_transaction}, {jam_transaction});")
                    
                # Occupancy Snapshots
                curr_date = check_in_date_raw
                while curr_date < check_out_date_raw:
                    row_sql.append(f"INSERT IGNORE INTO occupancy_snapshots (")
                    row_sql.append(f"    unit_id, date, status, booking_id, created_at, updated_at")
                    row_sql.append(f") VALUES ({unit_id}, '{curr_date}', 'occupied', @booking_id, {jam_transaction}, {jam_transaction});")
                    curr_date += timedelta(days=1)
                    
                # Activity Logs
                row_sql.append(f"INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)")
                row_sql.append(f"VALUES ('booking', 'App\\\\Models\\\\Booking', @booking_id, 'booking_created', {sql_user_id}, 'migration_2', {jam_transaction}, {jam_transaction}, {jam_transaction});")
                
                row_sql.append(f"INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)")
                row_sql.append(f"VALUES ('payment', 'App\\\\Models\\\\Booking', @booking_id, 'payment_recorded', {sql_user_id}, 'migration_2', {jam_transaction}, {jam_transaction}, {jam_transaction});")
                
                if status in ['checked_in', 'checked_out']:
                    row_sql.append(f"INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)")
                    row_sql.append(f"VALUES ('checkin', 'App\\\\Models\\\\Booking', @booking_id, 'checked_in', {sql_user_id}, 'migration_2', '{actual_checkin}', {jam_transaction}, {jam_transaction});")
                
                if status == 'checked_out':
                    row_sql.append(f"INSERT INTO activity_logs (type, subject_type, subject_id, action, user_id, source, occurred_at, created_at, updated_at)")
                    row_sql.append(f"VALUES ('checkout', 'App\\\\Models\\\\Booking', @booking_id, 'checked_out', {sql_user_id}, 'migration_2', '{actual_checkout}', {jam_transaction}, {jam_transaction});")

                row_sql.append("") # Empty line separator
                sql_statements_all.append({
                    'label': row_label,
                    'sql': "\n".join(row_sql)
                })
                
                success_convert.append(row_label)
                success_money += parse_currency(row.get('TRANSAKSI', '0'))
                
            except Exception as e:
                fail_convert.append(f"{row_label} -> Error Convert: {e}")
                failed_rows_csv.append(row)
                fail_money += parse_currency(row.get('TRANSAKSI', '0'))

    # Write SQL to file
    os.makedirs(os.path.dirname(SQL_OUT), exist_ok=True)
    with open(SQL_OUT, 'w', encoding='utf-8') as f:
        f.write("START TRANSACTION;\n\n")
        for item in sql_statements_all:
            f.write(item['sql'] + "\n")
        f.write("\nCOMMIT;\n")
        
    print(f"File SQL berhasil di-generate: {SQL_OUT}")
    
    # Write Failed CSV
    if failed_rows_csv:
        failed_csv_path = os.path.join(BASE_DIR, 'failed_convert.csv')
        with open(failed_csv_path, 'w', encoding='utf-8-sig', newline='') as f:
            writer = csv.DictWriter(f, fieldnames=headers)
            writer.writeheader()
            writer.writerows(failed_rows_csv)
        print(f"File CSV untuk baris yang gagal berhasil digenerate: {failed_csv_path}")
    
    # Rangkuman
    print(f"\n=== RANGKUMAN KONVERSI ===")
    print(f"Berhasil : {len(success_convert)} Data (Total Rp {success_money:,.0f})")
    print(f"Gagal    : {len(failed_rows_csv)} Data (Total Rp {fail_money:,.0f})\n")
    
    # Execute SQL
    print("Generate SQL Selesai. Proses injeksi ke Database dilewati (Hanya generate file SQL).")
    # try:
    #     # Re-using the same connection for executing
    #     for item in sql_statements_all:
    #         try:
    #             conn.start_transaction()
    #             # Execute multi statements
    #             for statement in item['sql'].split(';'):
    #                 statement = statement.strip()
    #                 if statement and not statement.startswith('--'):
    #                     cursor.execute(statement)
    #             conn.commit()
    #             success_inject.append(item['label'])
    #         except Exception as db_err:
    #             conn.rollback()
    #             fail_inject.append(f"{item['label']} -> Error DB: {db_err}")
    #             
    # finally:
    #     cursor.close()
    #     conn.close()
        
    print("Proses generate selesai!\n")
    
    # Save injected IDs
    injected_data = {'success_rows': success_inject}
    with open(IDS_JSON, 'w') as f:
        json.dump(injected_data, f, indent=4)

    # Write report
    with open(REPORT_TXT, 'w', encoding='utf-8') as f:
        f.write("=== LAPORAN INJEKSI DATA BOOKING ===\n")
        f.write(f"Waktu Selesai: {datetime.now().strftime('%Y-%m-%d %H:%M:%S')}\n\n")
        
        f.write(f"1. DATA BERHASIL DI-CONVERT (Total: {len(success_convert)} baris)\n\n")
        
        f.write(f"2. DATA GAGAL DI-CONVERT (Total: {len(fail_convert)} baris)\n")
        for fail in fail_convert:
            f.write(f" - {fail}\n")
        f.write("\n")
        
        f.write(f"3. DATA BERHASIL DI-INJECT KE DB (Total: {len(success_inject)} baris) (DIPERCEPAT/DILEWATI)\n")
        for scs in success_inject:
            f.write(f" - {scs}\n")
        f.write("\n")
        
        f.write(f"4. DATA GAGAL DI-INJECT/KONEKSI DB (Total: {len(fail_inject)} baris) (DIPERCEPAT/DILEWATI)\n")
        for fail in fail_inject:
            f.write(f" - {fail}\n")
            
    # Write Anomali Data
    anomali_file = os.path.join(BASE_DIR, 'data_anomali.txt')
    with open(anomali_file, 'w', encoding='utf-8') as f:
        f.write("=== LAPORAN DATA ANOMALI (DILOMPATI / TREATMENT KHUSUS) ===\n")
        f.write(f"Waktu: {datetime.now().strftime('%Y-%m-%d %H:%M:%S')}\n\n")
        f.write(f"Total Data Anomali: {len(anomali_data)}\n\n")
        for anom in anomali_data:
            f.write(f" - {anom}\n")
            
    print("Eksekusi Selesai!")
    print(f"Laporan analisis (berhasil/gagal) disimpan di: {REPORT_TXT}")
    print(f"Laporan anomali disimpan di: {anomali_file}")

if __name__ == "__main__":
    process_csv()
