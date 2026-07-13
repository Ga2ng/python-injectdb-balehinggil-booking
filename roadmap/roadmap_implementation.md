# Roadmap Perjalanan & Implementasi
**Proyek:** Python Data Injector untuk Apartement Project
**Lokasi Proyek:** `C:\DEV\python-data-injector`

Dokumen ini mencatat histori *prompt* dan perkembangan yang telah kita lakukan secara bertahap selama sesi pengerjaan proyek injeksi data CSV ke MySQL, sehingga mempermudah dalam melanjutkan atau menelusuri ulang progres (*save point*).

---

## Tahap 1: Pemahaman & Skenario Awal
- **Prompt User:** Meminta dibuatkan skenario untuk injeksi data dari 2 contoh sampel CSV (Guest, Unit, Check-in, Check-out, Selisih, dll) agar masuk ke dalam flow aplikasi `apartement-project` (mengurus checkin, checkout, occupancy, logs). Syaratnya: data guest (email/telp) dikosongkan terlebih dahulu.
- **Tindakan Agent:** 
  1. Menganalisis file dokumentasi aplikasi (`documentation.md` & `erd-mermaid.txt`).
  2. Menyusun **Implementation Plan** tentang logika relasi antar tabel (`guests`, `bookings`, `payments`, `checkins`, `checkouts`, `occupancy_snapshots`, `activity_logs`).
  3. Menemukan kesimpulan penentuan status akhir (berdasarkan `JAM CHECK-IN` dan `JAM CHECK-OUT`) dan mapping tipe durasi (`stay_type`).

## Tahap 2: Persiapan Infrastruktur Eksternal
- **Prompt User:** Meminta dibuatkan folder khusus untuk Python yang diletakkan **di luar** `apartement-project` agar tidak masuk ke Git. Meminta folder untuk `csv` dan `sql`.
- **Tindakan Agent:** 
  1. Membuat struktur folder `C:\DEV\python-data-injector`.
  2. Membangun subfolder `\csv` (untuk file input) dan `\sql` (sebagai slot output awal).
  3. Membuat file *dummy/template* awal bernama `generate_sql.py`.
  4. Mengupdate dokumen *Implementation Plan* untuk sinkronisasi pemahaman.

## Tahap 3: Pemrograman Eksekusi Database Langsung
- **Prompt User:** Meminta agar script tidak hanya membuat file `.sql`, melainkan langsung mengeksekusi (*inject*) data CSV tersebut ke dalam database `.env` milik `apartement-project`.
- **Tindakan Agent:** 
  1. Membaca konfigurasi koneksi langsung dari file `.env` Laravel (Port: `3308`, DB: `apartement_db`).
  2. Menulis script baru `inject_db.py` berbasis *mysql-connector-python*.
  3. Menyematkan logika pencarian `unit_id` dari string ruangan (Misal "B-27-28") dan `user_id` dari string marketing (Misal "Farel").
  4. Script tereksekusi, namun tertahan pada koneksi server lokal MySQL (10061) - mengonfirmasi ke user untuk menghidupkan MySQL/XAMPP/Laragon.

## Tahap 4: Sistem Pelaporan & Rollback
- **Prompt User:** Meminta agar dibuatkan analisis berbentuk file teks (`.txt`) berisi data yang gagal/berhasil diconvert dan dinject. Serta meminta fitur script tambahan untuk **Rollback** jika ada kesalahan data.
- **Tindakan Agent:** 
  1. Memperbarui `inject_db.py` dengan metode *Try-Catch* per baris CSV.
  2. Menambahkan fitur output log laporan lengkap dengan nama file `injector_report.txt`.
  3. Membuat file *tracking* berbentuk `injected_ids.json` (mencatat ID booking dan guest yang baru terbuat).
  4. Membuat script ke-2 `rollback_db.py` untuk membaca ID yang dicatat di JSON, lalu merestorasi / menghapus datanya dengan bersih di seluruh 7 tabel terkait secara otomatis.

## Tahap 5: Dokumentasi Progres
- **Prompt User:** Meminta dibuatkan dokumen *roadmap* berformat markdown (`.md`) dalam foldernya sendiri untuk menyimpan/menyimpan progres ini.
- **Tindakan Agent:** 
  1. Membuat folder `\roadmap` di dalam direktori `python-data-injector`.
  2. Menghasilkan file dokumentasi `roadmap_implementation.md` yang sedang Anda baca ini.

---

## Tahap 6: Sinkronisasi Data Master Production & Rollback Penuh
- **Prompt User:** User mengalami kendala *Foreign Key Constraint* karena *database local* tidak memiliki _master data_ dari server *production* (seperti `users`, `units`, dll). User meminta untuk menyelesaikan isu *error* *foreign key* dan mengeksekusi injeksi sepenuhnya menggunakan _database_ _production_.
- **Tindakan Agent:** 
  1. Menjalankan *rollback* total (`php artisan migrate:fresh --seed`) untuk mendapatkan skema Laravel yang stabil dan bersih.
  2. Membuat `import_data_only.py` untuk mengimpor **hanya statement INSERT** dari *dump sql* produksi (`units.sql`, `guests.sql`, `occupancy_snapshots.sql`) dan melewati pembuatan skema/constraint agar sinkron tanpa _error_.
  3. Memperbaiki logika `occupancy_snapshots` sehingga hanya bergantung pada *snapshot table* seperti di produksi (tanpa manipulasi field `occupancy_count` yang statis).

## Tahap 7: Eksekusi Final 211 Data & Penanganan Partial Payment
- **Prompt User:** Mengeluhkan bahwa dari total 212 data, hanya 209 yang masuk di tahap sebelumnya. Meminta seluruh anomali (termasuk *booking.com* dan non-cash) diproses. User juga meminta *treatment* khusus terkait *partial payment* (Contoh: Baris 5 Fuat Imran dengan DP 6,5 Juta dari total 25 Juta) dan penyesuaian logika durasi TAHUNAN / BULANAN. Terakhir, meminta rangkuman _command_ eksekusi.
- **Tindakan Agent:** 
  1. Melakukan deteksi baris: baris ke-212 ternyata adalah baris total (bukan data _booking_ valid). Total data riil adalah 211.
  2. Memperbarui `inject_db.py` dengan logika baru: 
     - Menghilangkan _skip_ filter untuk durasi/pembayaran tidak wajar.
     - `NOMINAL FULL` dialokasikan untuk total_amount _booking_.
     - `TRANSAKSI` dialokasikan untuk _payment amount_, dan jika lebih kecil, _payment status_ menjadi `partial`.
     - Logika durasi: Durasi *TAHUNAN* otomatis berstatus `checked_in`. Durasi *BULANAN* dikalkulasi tanggalnya, dan status bergantung pada apakah masa tinggal belum melewati tanggal eksekusi. *Jam kosong* diset `checked_out`.
  3. Membuat file `rollback_injections.py` yang lebih handal untuk mendelete seluruh entri dengan `source='migration'`.
  4. Mengeksekusi penuh seluruh data secara lancar. Seluruh 211 data di-insert tanpa *error*.
  5. Membuat file `command.txt` berisi daftar perintah CMD dan `test_db_connection.py` untuk menguji koneksi *database*.

---

### Daftar File Saat Ini
```text
C:\DEV\python-data-injector\
 ├── csv\
 │    └── REKAP TAMU BELUM TERINPUT HOTELIFY - Sheet1.csv
 ├── roadmap\
 │    └── roadmap_implementation.md   <-- (Anda di sini)
 ├── inject_db.py                     <-- Script Injeksi & Log Text
 ├── rollback_injections.py           <-- Script Pembatalan (Undo spesifik migration)
 ├── import_data_only.py              <-- Script Injeksi khusus master data production
 ├── test_db_connection.py            <-- Script Test Koneksi & Versi MySQL
 ├── command.txt                      <-- Daftar instruksi cara run script
 ├── injected_ids.json                <-- (File otomatis, tracker ID setelah injeksi)
 ├── injector_report.txt              <-- (File otomatis, log laporan setelah injeksi)
 ├── rollback_log.txt                 <-- (File otomatis, log historis rollback)
 └── data_anomali.txt                 <-- (File otomatis, log pengecualian)
```
