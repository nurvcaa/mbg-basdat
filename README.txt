WEBSITE SUPERADMIN MBG–SPPG (DEMO LOKAL)

Kebutuhan:
- XAMPP dengan Apache dan MySQL/MariaDB
- PHP 8+ disarankan
- Database db_mbg_sppg dari file SQL yang diberikan

CARA MENJALANKAN:
1. Jalankan Apache dan MySQL dari XAMPP Control Panel.
2. Buka http://localhost/phpmyadmin
3. Import db_mbg_sppg.sql. Jika database belum ada, SQL dump biasanya akan perlu database db_mbg_sppg dibuat terlebih dahulu:
   CREATE DATABASE db_mbg_sppg CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
   lalu pilih database tersebut dan import file SQL.
4. Salin folder mbg_superadmin ke C:\xampp\htdocs\
5. Buka http://localhost/mbg_superadmin/
6. Jika username/password MySQL berbeda, ubah konfigurasi $DB di bagian atas index.php.

FITUR:
- Dashboard statistik dari data database
- CRUD generik untuk tabel: sppg, sekolah, siswa, paket_menu, bahan_baku, detail_menu_bahan, pengiriman, riwayat_alergi
- Dropdown untuk foreign key berdasarkan relasi di database
- Pencarian data
- Validasi input dasar, prepared statements PDO, token CSRF, konfirmasi penghapusan
- Tabel pengiriman terbaru menggunakan JOIN

CATATAN:
- Sesuai permintaan, halaman ini tidak memakai login dan ditujukan untuk demo lokal.
- Jangan dipasang langsung ke internet tanpa menambahkan autentikasi dan kontrol akses.
- Penghapusan data yang masih direferensikan foreign key bisa ditolak oleh database; itu disengaja untuk menjaga integritas relasi.
- Data yang ditampilkan maksimal 250 baris per halaman modul. Pencarian dapat membantu menemukan data.
- Database dipakai sesuai nama tabel dan kolom dari db_mbg_sppg.sql.
