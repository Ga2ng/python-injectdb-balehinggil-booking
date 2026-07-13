# Roadmap Implementation Inject Data

## Selesai
1. Setup environment dan script `inject_db.py` untuk baca CSV -> generate SQL -> execute SQL.
2. Handling date parsing dan time parsing (default ke 00:00:00 jika kosong).
3. Mapping Unit ID: Memasukkan unit baru ke DB via script Python dan mengambil ID-nya untuk mengatasi masalah `unit_id` null dan foreign key constraint.
4. Membuat laporan `injector_report.txt` untuk log success dan error dari eksekusi.

## Sedang Berjalan (Current Task)
1. Mapping `MARKETING` ke `user_id`: farel = 15, lia = 14, nabila = 16, bella = 17. Pastikan user dibuat di DB jika belum ada.
2. Grouping `guests` by name or ID KTP dan menginkrementasi `total_orders`.
3. Filter Anomali:
   - Skip transaksi dengan `METODE PEMBAYARAN` selain `cash`.
   - Skip transaksi dengan `DURASI` selain TAHUN, BULAN, atau HARI.
   - Tetap masukkan transaksi dengan jam check-in/out kosong, namun log sebagai anomali (special treatment).
   - Simpan semua ini ke `data_anomali.txt`.
4. Update otomatis `occupancy_count` pada tabel `units` di akhir proses.
5. Rollback total (TRUNCATE table terkait) sebelum melakukan konversi dan injeksi ulang agar mendapatkan hasil yang bersih untuk lingkungan lokal.

## Target Berikutnya
1. Pengecekan menyeluruh sistem: `transaction-log`, `occupancy`, `guest`, `guest count`, `occupancy count`.
2. Verifikasi kesiapan script untuk dieksekusi di database Production.
