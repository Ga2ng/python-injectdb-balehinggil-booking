# Walkthrough: Injeksi Data CSV ke Database (Selesai)

Saya telah menyelesaikan proses rollback dan injeksi ulang data sesuai dengan data master di production.

## 1. Rollback & Penyelarasan Skema
- **Kendala Foreign Key (`errno: 150`)**: Ditemukan bahwa file *dump* produksi `units (1).sql` memerlukan tabel dependency seperti `owners`, `users`, `unit_types`, `interior_types`, dan `unit_views` yang belum tersedia.
- **Penyelesaian**: 
  - Melakukan `php artisan migrate:fresh --seed` untuk me-rebuild ulang skema database beserta seedernya (termasuk users, roles, dll) dari awal yang sangat bersih.
  - Membuat script khusus `import_data_only.py` untuk mengimpor **hanya** statement `INSERT INTO` dari file dump SQL produksi tanpa mengganggu skema, yang memastikan kita tidak mendapatkan error foreign key.
  - Memasukkan data dari production untuk tabel: `units`, `unit_base_rates`, `guests`, dan `occupancy_snapshots`.

## 2. Pembaruan Logika Injeksi (`inject_db.py`)
- **Penambahan User**: Menambahkan ID user 17 (`Bella`) ke dalam list user awal di `inject_db.py` agar tidak terjadi gagal import data booking (Error *Cannot add or update a child row*).
- **Update Occupancy Snapshots**: Injeksi sekarang menggunakan status `checked_in` dan `reserved` dengan benar di tabel `occupancy_snapshots` alih-alih mengambil status general.
- **Penghapusan Occupancy Count**: Saya telah menghilangkan skrip perhitungan *occupancy_count*, sehingga tidak akan mengganggu field statis *capacity* milik model *unit* yang digunakan oleh dashboard produksi.

## 3. Hasil Injeksi
- Injeksi telah dijalankan dan **seluruh 209 baris data booking berhasil dikonversi dan dimasukkan (injected)** ke database, tanpa ada satupun yang *failed*.
- Laporan lengkap mengenai keberhasilan ini ada di file `injector_report.txt`.
- Laporan data yang diskip karena bukan *cash* atau durasi tidak standar tercatat di `data_anomali.txt`.

Data di database saat ini sudah sama persis strukturnya dengan _booking engine_ production kita!
