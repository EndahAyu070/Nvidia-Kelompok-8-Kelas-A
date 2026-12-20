# E-Pengadaan Kelompok 8

Sistem E-Katalog dan E-Tender Pengadaan Pemerintah Daerah berbasis Laravel 13, PHP 8.5, MariaDB (XAMPP), dan Vite.

## Fitur Utama

- **Publik**: Beranda, katalog & detail produk, pencarian/filter kategori, daftar & detail tender (termasuk ringkasan jenis & dokumen persyaratan), pengumuman.
- **Admin**: Dashboard, manajemen pengguna, **manajemen kategori terpisah** (CRUD, pencarian, pagination, proteksi hapus jika masih dipakai), manajemen katalog, manajemen tender, **dokumen persyaratan tender** (upload, daftar, unduh privat, ganti, hapus), verifikasi penyedia (pencatatan admin verifikator, tanggal, alasan penolakan, dan jejak perubahan dokumen legal), evaluasi penawaran & penentuan pemenang, pengumuman, laporan & ekspor CSV, audit log.
- **Vendor**: Registrasi, login, dashboard (termasuk alasan penolakan jika ditolak), profil perusahaan & unggah dokumen legalitas (perubahan non-legal tidak membatalkan status terverifikasi; perubahan legal memicu verifikasi ulang), peluang tender & unduh dokumen persyaratan privat, pengiriman penawaran dengan validasi dokumen sesuai jenis tender, riwayat & status evaluasi.

## Persyaratan Lokal

1. PHP 8.3+ (disarankan 8.5) dengan ekstensi `pdo_mysql`, `pdo_sqlite`, `mbstring`, `fileinfo`, `intl`, `openssl`, `xml`.
2. Composer.
3. Node.js dan npm.
4. XAMPP dengan MariaDB aktif (port 3306).
5. Visual Studio Code atau editor lain.

## Panduan Instalasi & XAMPP (Database Baru atau Lama)

1. Buat backup folder lokal `C:\e-pengadaan-kelompok-8` jika sudah ada data.
2. Ekstrak ZIP ini lalu salin isinya (Merge/Replace). **Pertahankan `.env` lokal Anda.**
3. Jika instalasi baru, salin `.env.example` menjadi `.env` lalu isi koneksi MariaDB:
   - `DB_CONNECTION=mariadb`
   - `DB_HOST=127.0.0.1`
   - `DB_PORT=3306`
   - `DB_DATABASE=e_pengadaan_kelompok_8`
   - `DB_USERNAME=root`
   - `DB_PASSWORD=` sesuai XAMPP lokal
4. Buat database `e_pengadaan_kelompok_8` di phpMyAdmin (bila belum ada).
5. Jalankan perintah berikut dari folder project:

```powershell
composer install
php artisan optimize:clear
php artisan key:generate   # HANYA jika APP_KEY di .env masih kosong
php artisan migrate:status
php artisan migrate
php artisan storage:link
npm.cmd install
```

> **PENTING:** Jangan menjalankan `php artisan migrate:fresh` pada database yang berisi data. Perintah tersebut menghapus seluruh tabel dan data.

## Seeder Data Demonstrasi (Khusus Local / Testing)

```powershell
php artisan db:seed
```

- Seeder (`DemoDataSeeder`) **diblokir di luar lingkungan `local` dan `testing`** sehingga aman untuk `production`.
- Bersifat idempotent (aman dijalankan berulang kali tanpa menggandakan kategori, produk, tender, pengumuman, atau akun).
- Semua data contoh ditandai `[DEMO]` / `[DATA DEMO]`.
- Tidak ada password demo plaintext di source code. Jika `SEED_ADMIN_PASSWORD` / `SEED_VENDOR_PASSWORD` di `.env` dikosongkan, seeder membuat password acak yang kuat dan menampilkannya **satu kali** di terminal saat akun dibuat. Password akun yang sudah ada tidak pernah ditimpa.

## Menjalankan Aplikasi

Terminal 1:
```powershell
npm.cmd run dev
```

Terminal 2:
```powershell
php artisan serve
```

Buka `http://127.0.0.1:8000`.

## Pengujian dan Kualitas Kode

```powershell
composer format:check
php artisan route:list --except-vendor
php artisan view:cache
php artisan view:clear
php artisan test
npm.cmd run build
```

> Catatan: Build Vite menggunakan `laravel-vite-plugin/fonts` (Bunny Fonts `Instrument Sans`), sehingga membutuhkan koneksi internet saat menjalankan `npm.cmd run build`.

## Daftar Dokumentasi

- `LAPORAN-PERBAIKAN-LANJUTAN.md` — rincian perbaikan prioritas 1–6, daftar migration, dan hasil pengujian terverifikasi.
- `PANDUAN-PENERAPAN.md` — langkah penerapan aman ke project lokal.
- `PANDUAN-PENGGUNAAN.md` — alur penggunaan Admin, Vendor, dan Publik.
- `CHECKLIST-UJI-FUNGSI.md` — checklist uji fungsi yang sudah dan belum diuji.
- `PANDUAN-STYLE-CODING.md` — standar penulisan kode.

## Catatan Keamanan

- Paket ZIP tidak menyertakan `.env`, `vendor`, `node_modules`, cache, log, database lokal, maupun token/password.
- Dokumen legalitas Vendor, dokumen persyaratan tender, dan dokumen penawaran disimpan pada disk `local` (`storage/app/private`) dan hanya dapat diunduh melalui Controller dengan pemeriksaan autentikasi serta hak akses.
