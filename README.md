# Website Company Profile Sanggar Tari Kinar

UAS Pemrograman Web: Sari (D1041241061)

Sanggar Tari Kinar adalah sanggar seni tari yang berpusat di Kecamatan Tekarang, Kabupaten Sambas, Kalimantan Barat, dengan pusat latihan di SMAN 1 Tekarang. Website ini adalah **company profile** sanggar, dengan layanan penyewaan kostum dan properti tari sebagai fitur pelengkap.

## Link Demo Aplikasi

- **Live Website (Hosting):** http://sanggartarikinar.infinityfreeapp.com
- **Lokal (Laragon):** `http://localhost/UAS_PEMWEB`

## Akun Uji Coba (Demo)

- **Admin:** `admin@sanggar.test` | Password: `admin123`
- **Pelanggan:** Dapat mendaftar langsung melalui halaman **Daftar** (`register.php`).

## Fitur

- **Halaman publik:** Beranda, profil (visi, misi, kontak), daftar tari, agenda kegiatan, galeri foto (dengan lightbox), dan katalog sewa kostum
- **Autentikasi:** Register, login, dan logout (password di-hash menggunakan `password_hash`, proteksi CSRF token, serta session aman)
- **Role & Access Control (RBAC):** **Admin** (mengelola seluruh konten situs dan persetujuan sewa) dan **Pelanggan** (mengajukan serta memantau riwayat penyewaan)
- **CRUD Admin:** Kegiatan, galeri foto (multi-upload), tari, katalog sewa (lengkap dengan unggah foto), pengaturan profil situs, serta verifikasi status sewa (otomatis memperbarui stok)

## Tech Stack

PHP Native (8.x), MySQL (PDO), HTML5, CSS3, dan Vanilla JavaScript tanpa framework.

## Struktur Folder

```text
├── admin/              -> Halaman khusus role admin (dashboard, kegiatan, galeri, tari, katalog, sewa, pengaturan)
├── assets/
│   ├── css/            -> kinar.css (stylesheet utama)
│   └── js/             -> main.js (interaksi navbar, toast, lightbox galeri)
├── database/           -> db_sanggar.sql (skema database + data lengkap sanggar)
├── includes/           -> bootstrap, db, auth (RBAC), helpers (CSRF, upload, setting), header, footer, admin_header, admin_footer
├── uploads/            -> Direktori penyimpanan foto unggahan
├── index.php           -> Beranda company profile
├── profil.php          -> Profil sanggar (visi, misi, pusat latihan & kontak)
├── tari.php            -> Daftar tarian yang dibawakan sanggar
├── kegiatan.php        -> Agenda & dokumentasi kegiatan sanggar
├── galeri.php          -> Galeri foto sanggar
├── katalog.php         -> Katalog sewa kostum & properti tari (layanan pelengkap)
├── katalog_detail.php  -> Detail item sewa
├── register.php / login.php / logout.php
├── sewa_ajukan.php     -> Form pengajuan sewa (pelanggan)
└── sewa_saya.php       -> Riwayat & status sewa pelanggan
```

## Menjalankan di Lokal

1. Pastikan Laragon (Apache & MySQL) sudah berjalan.
2. Buat database `db_sanggar` di phpMyAdmin dan import file `database/db_sanggar.sql` (atau jalankan `mysql -u root -p < database/db_sanggar.sql`).
3. Sesuaikan kredensial koneksi database di `includes/db.php` bila perlu (default lokal: host `localhost`, database `db_sanggar`, user `root`, password kosong).
4. Akses aplikasi melalui browser di `http://localhost/UAS_PEMWEB` (atau jalankan `php -S localhost:8000` dari folder proyek).

## Mengisi Foto dan Konten

Masuk sebagai admin, lalu buka **Panel Admin**:

- **Pengaturan situs:** Foto latar beranda, foto bagian tentang, teks profil, visi, misi, jadwal latihan, WhatsApp, email, dan Instagram
- **Galeri foto:** Unggah banyak foto sekaligus
- **Kegiatan, Tari, Katalog sewa:** Tambah, ubah, dan hapus data beserta fotonya

## Deploy ke Hosting (InfinityFree)

1. Buat database MySQL melalui panel hosting dan catat **MySQL Host Name**, **Database Name**, **Username**, serta **Password**.
2. Import `database/db_sanggar.sql` ke database hosting melalui phpMyAdmin (hapus baris `CREATE DATABASE` dan `USE` jika database sudah dibuat otomatis oleh panel hosting).
3. Sesuaikan kredensial database pada `includes/db.php` dengan detail database hosting.
4. Unggah seluruh file proyek ke dalam folder `htdocs` melalui File Manager / FTP dan pastikan folder `uploads/` memiliki izin tulis (`755` atau `775`).

## Progres Pengerjaan

### Tahap 1 (20 November 2026)
- Analisis kebutuhan sistem: fitur utama (company profile, autentikasi, CRUD, role admin dan pelanggan)
- Perancangan basis data (ERD) dan wireframe halaman utama
- Setup repository Git, struktur folder, dan scaffold awal (auth, CRUD, role-based access control)

### Tahap 2 (27 November 2026)
- Pembaruan skema database `db_sanggar.sql` dengan penambahan tabel `settings`, `tari`, `kegiatan`, dan `galeri`
- Penambahan fitur CRUD admin untuk mengelola tarian, kegiatan sanggar, galeri foto, serta pengaturan profil situs
- Perombakan tampilan beranda dan halaman publik agar berfokus pada company profile Sanggar Tari Kinar (Tekarang, Sambas)
- Penambahan proteksi CSRF dan fitur unggah foto pada formulir

### Tahap 3 (3 Desember 2026)
- Pengisian data asli Sanggar Tari Kinar beserta unggahan 34+ dokumentasi foto pada daftar tari, kegiatan, galeri, dan katalog kostum
- Ekspor dump database final (`database/db_sanggar.sql`) untuk sinkronisasi antara lingkungan lokal dan produksi
- Deployment aplikasi ke hosting InfinityFree (`http://sanggartarikinar.infinityfreeapp.com`) dan finalisasi dokumentasi proyek

## Catatan Pengembangan Lanjutan

- Integrasi *payment gateway* otomatis untuk pembayaran penyewaan kostum.
- Perhitungan ketersediaan stok kostum berbasis rentang tanggal sewa (*date-range availability*).
```