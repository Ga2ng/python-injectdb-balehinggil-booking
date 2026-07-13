# Progress & Alur Kerja Injeksi Data (Python Data Injector)

Dokumen ini berisi rangkuman seluruh pekerjaan yang telah kita lakukan, alur kerja sistem konversi dan injeksi data, serta mekanisme *rollback* yang telah diimplementasikan secara aman.

---

## 1. Task yang Telah Dilakukan
✅ **Analisis Struktur Database Laravel**: Mempelajari relasi tabel kompleks (Guests, Units, Users, Bookings, Payments, Checkins, Checkouts, Occupancy Snapshots, dan Activity Logs).
✅ **Pembuatan Script Konversi & Injeksi (`inject_db.py`)**: Membuat sistem pintar berbasis Python yang mampu membaca file CSV rekapan tamu, memproses tipe data (tanggal, nominal uang, mapping admin), hingga langsung mengeksekusinya ke dalam struktur tabel relasional MySQL.
✅ **Penanganan Kasus Anomali Otomatis**:
   - Memisahkan status secara dinamis (`checked_in` atau `checked_out`) berdasarkan jam dan tipe durasi (Bulanan/Tahunan).
   - Menangani unit tidak terdaftar (otomatis dipetakan ke `UNKNOWN-UNIT` agar tidak menciptakan sampah unit `'-'`).
   - Menganalisis *partial payment* (sistem secara cerdas mendeteksi selisih antara `NOMINAL FULL` dan `TRANSAKSI` untuk menentukan `payment_status`).
✅ **Logika Timestamp Presisi**: Menyesuaikan waktu eksekusi (`paid_at` di `payments` dan `occurred_at` di `activity_logs`) agar akurat mengikuti jam check-in yang ada di CSV, sedangkan `created_at` dan `updated_at` mematuhi `NOW()`.
✅ **Pembuatan Sistem Rollback Super Aman (`rollback_injections.py` & `rollback_masterdata.py`)**: Mampu menghapus data hasil injeksi tanpa menyentuh sehelai pun data organik yang ada di *database production*.
✅ **Pengujian Integrasi Lintas-Environment**: Membuat sistem konfigurasi terpusat (`config.py`) yang memungkinkan kita untuk menguji injeksi di server *Local* dan melakukan *switch* secara cepat ke server *Production*.

---

## 2. Flow Convert CSV ke SQL
Proses pengolahan satu baris CSV ke dalam bahasa SQL terjadi melalui tahapan berikut:

1. **Pembacaan & Validasi Raw Data**: Sistem memotong-motong string harga ("Rp 3,000,000" menjadi angka `3000000`) dan waktu ("15 May 2026" menjadi tipe `date`).
2. **Mapping Identitas**:
   - Sistem melacak string "Nafi" dan mengubahnya menjadi User ID 13.
   - Sistem mengecek nama Guest/KTP ke dalam database (jika sudah ada, cukup ambil `id`-nya dan `total_orders + 1`; jika tidak, buatkan Guest baru).
   - Sistem mengecek nama Unit (jika ada, ambil `id`-nya; jika aneh/tidak ada, oper ke `UNKNOWN-UNIT`).
3. **Penyusunan Statement Multi-Tabel**:
   Sistem merangkai SQL secara berurutan:
   - `INSERT INTO bookings` (Menangkap ID Booking dengan `LAST_INSERT_ID()`).
   - `INSERT INTO payments` (Menambahkan riwayat pembayaran).
   - `INSERT INTO checkins` / `checkouts` (Sesuai kalkulasi status).
   - `INSERT IGNORE INTO occupancy_snapshots` (Untuk mengisi *looping* kalender setiap harinya selama masa inap).
   - `INSERT INTO activity_logs` (Mencatat jejak aktivitas ke dalam Transaction Log).
4. **Output SQL**: Semua statement tersebut ditampung, kemudian ditulis utuh ke dalam file `sql/import_booking.sql` sebagai cadangan fisik (bisa dipakai untuk eksekusi manual via phpMyAdmin).

---

## 3. Flow Inject Data & Rollback
Sistem ini menggunakan metode **"Migration Marking"** untuk memastikan bahwa proses hapus-memasukkan data terjamin keamanannya.

- **Proses Inject Data**:
  Saat `inject_db.py` berjalan, setiap data yang dimasukkan ke tabel `bookings` dan `activity_logs` akan ditambahkan label sakti: `source = 'migration'`. Label inilah pembeda utama antara data organik *production* dan data suntikan sistem Python kita.

- **Proses Rollback Injeksi (`rollback_injections.py`)**:
  Menghapus hanya Booking yang memiliki bendera `source = 'migration'`. Karena tabel Laravel di-set dengan `ON DELETE CASCADE`, ketika satu Booking dihapus, maka secara berantai MySQL akan ikut menghancurkan riwayat `payments`, `checkins`, `checkouts`, dan `occupancy_snapshots` milik booking tersebut.

- **Proses Rollback Masterdata (`rollback_masterdata.py`)**:
  Tabel `guests` dan `units` sayangnya tidak akan terhapus otomatis secara *cascade* karena mereka adalah Master Data (berada di posisi tertinggi piramida). 
  Oleh karena itu, script ini akan menghapus `guests` dan `units` yang dibuat pada hari eksekusi, **DENGAN SYARAT** mereka tidak lagi memiliki ikatan *booking* satupun (`NOT IN (SELECT DISTINCT guest_id FROM bookings)`). Mekanisme yatim-piatu ini mencegah kita terhapus tamu *production* asli!

---

## 4. Langkah Selanjutnya (Next Steps)
Seluruh sistem injeksi telah divalidasi sempurna di server lokal (*Localhost*). Kini tiba saatnya untuk mengeksekusinya ke ranah publik:

1. **Konfirmasi Final Data di Local**: Pastikan tidak ada lagi komplain terkait nominal `payments` atau jam `transaction logs` di Dashboard lokal Anda.
2. **Switch ke Konfigurasi Production**: Buka file `config.py`, beri tanda komentar (`#`) pada *Config Local*, lalu hilangkan tanda `#` pada *Config Production (Online)* (port 3307 / 3306 sesuai *tunnel* aktif Anda).
3. **Deploy the Injections**: Buka terminal dan eksekusi `python inject_db.py` untuk memompa seluruh 211 data final ini ke *Live Server* Balehinggil Anda secara permanen.
4. **Verifikasi Akhir**: Buka website live Anda (`https://balehinggil.hotelify.id`), cek visualisasi Occupancy, Payment, dan Guests!
