# Integrasi Database Production & Re-injeksi CSV

Merespon permintaan Anda untuk menggunakan data SQL master dari Production (`db_from_prod`) dan memastikan flow database tidak terganggu.

## Open Questions
> [!IMPORTANT]
> 1. Anda menyebutkan ada data `users`, tetapi di folder `db_from_prod` yang saya temukan hanya ada: `guests.sql`, `occupancy_snapshots.sql`, `unit_base_rates (1).sql`, dan `units (1).sql`. Apakah tidak masalah jika tabel `users` tidak di-import dari SQL prod? (Skrip saya tetap akan memastikan user marketing farel, lia, nabila, bella tersedia).
> 2. Kolom `occupancy_count` pada tabel `units` ternyata di codebase sistem berarti **"Jumlah Kapasitas Hunian"** (Kapasitas orang), bukan total jumlah booking. Oleh karena itu, saya **TIDAK AKAN** menghitung ulang/meng-update kolom ini di akhir skrip agar tidak merusak data kapasitas kamar dari production. Laporan "Occupancy" di dashboard memang membaca langsung jumlah dari `occupancy_snapshots`. Apakah Anda setuju?

## Proposed Changes

### 1. Rollback Total (Blank Slate)
Saya akan mengosongkan semua tabel transaksi yang pernah kita buat di environment lokal menggunakan perintah `TRUNCATE` agar kembali ke posisi 0.

### 2. Import Master Data Production
Saya akan mengimpor file SQL dari `c:\DEV\python-data-injector\db_from_prod` ke database `apartement_db` lokal Anda melalui command line MySQL. 
Tabel yang terisi master data:
- `units`
- `unit_base_rates`
- `guests`
- `occupancy_snapshots`

### 3. Modifikasi `inject_db.py`

#### [MODIFY] [inject_db.py](file:///c:/DEV/python-data-injector/inject_db.py)
- **Perbaikan Snapshot Status**: `status` untuk `occupancy_snapshots` akan diset secara akurat: Jika `checked_out` atau `checked_in`, maka snapshot-nya akan berstatus `checked_in`. Jika baru `confirmed`, maka `reserved`. (Ini akan menjawab kenapa occupancy lokal Anda sebelumnya tidak bertambah di dashboard).
- **Hapus Override Occupancy Count**: Skrip tidak akan lagi meng-overwrite nilai `occupancy_count` di tabel `units`.
- **Aman Menambahkan Data**: Logika insert `get_or_create_unit` dan `get_or_create_guest` akan dipertahankan dengan `INSERT IGNORE` / pengecekan awal, sehingga **hanya menambahkan data** tanpa merubah data production yang sudah Anda import.

## Verification Plan
### Manual Verification
Setelah saya menjalankan ulang semua proses (Rollback -> Import Prod -> Inject CSV), mohon Anda mengecek:
1. Data Units tidak ada yang tertimpa kapasitasnya.
2. Dashboard Occupancy Report sekarang menampikan okupansi yang bertambah sesuai data CSV.
3. Transaksi anomali tetap tersaring.
