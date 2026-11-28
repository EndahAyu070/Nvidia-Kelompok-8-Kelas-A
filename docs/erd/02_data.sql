-- 02_data.sql - Kelompok 8 Tim NVIDIA
-- Sistem E-Katalog dan Lelang Pengadaan Pemerintah Daerah
USE db_ekatalog_etender;

-- 1. PENGGUNA (8 baris: 1 admin, 2 pejabat pengadaan, 5 vendor)
insert into pengguna (id_pengguna, username, password_hash, nama_lengkap, email, peran, status_aktif) values
(1, 'admin_ukpbj', '$2y$10$hashadmin01', 'Raden Mas Suryo', 'admin@ukpbj.jogjaprov.go.id', 'admin_ukpbj', true),
(2, 'ppk_dinas1', '$2y$10$hashppk01', 'Ir. Siti Aminah, M.T.', 'siti.aminah@jogjaprov.go.id', 'pejabat_pengadaan', true),
(3, 'ppk_dinas2', '$2y$10$hashppk02', 'Bambang Pamungkas, S.Kom.', 'bambang.p@jogjaprov.go.id', 'pejabat_pengadaan', true),
(4, 'vendor_nusantara', '$2y$10$hashvnd01', 'Andi Pratama', 'andi@nusantaratech.co.id', 'vendor', true),
(5, 'vendor_mataram', '$2y$10$hashvnd02', 'Dewi Kartika', 'dewi@mataramkonstruksi.com', 'vendor', true),
(6, 'vendor_merapi', '$2y$10$hashvnd03', 'Hendra Wijaya', 'hendra@merapialkes.co.id', 'vendor', true),
(7, 'vendor_kaliurang', '$2y$10$hashvnd04', 'Rina Marlina', 'rina@kaliurangatk.id', 'vendor', true),
(8, 'vendor_parangtritis', '$2y$10$hashvnd05', 'Fajar Nugroho', 'fajar@parangtritismedia.co.id', 'vendor', false);

-- 2. KATEGORI (5 baris, ada kolom deskripsi yang NULL)
insert into kategori (id_kategori, nama_kategori, deskripsi) values
(1, 'Perangkat Keras IT', 'Laptop, PC, server, dan perangkat jaringan kantor'),
(2, 'Alat Tulis Kantor (ATK)', 'Kertas, tinta printer, dan perlengkapan administrasi'),
(3, 'Alat Kesehatan', 'Peralatan medis dan habis pakai rumah sakit daerah'),
(4, 'Konstruksi & Renovasi', NULL),
(5, 'Jasa Konsultansi & Media', NULL);

-- 3. VENDOR (5 baris; vendor 5 belum diverifikasi & belum punya produk/tender)
insert into vendor (id_vendor, id_pengguna, nama_perusahaan, npwp, nib, alamat, status_verifikasi) values
(1, 4, 'PT Nusantara Teknologi Solusi', '01.234.567.8-541.000', '9120001112221', 'Jl. Kaliurang Km 5, Sleman', 'terverifikasi'),
(2, 5, 'CV Mataram Karya Konstruksi', '02.345.678.9-542.000', '9120001112222', 'Jl. Bantul No. 45, Bantul', 'terverifikasi'),
(3, 6, 'PT Merapi Medika Sejahtera', '03.456.789.0-541.000', '9120001112223', 'Jl. Magelang Km 8, Sleman', 'terverifikasi'),
(4, 7, 'CV Kaliurang Mandiri ATK', '04.567.890.1-543.000', '9120001112224', 'Jl. Gejayan No. 12, Yogyakarta', 'terverifikasi'),
(5, 8, 'PT Parangtritis Digital Media', '05.678.901.2-542.000', '9120001112225', 'Jl. Parangtritis Km 11, Bantul', 'menunggu');

-- 4. PRODUK_KATALOG (6 baris)
insert into produk_katalog (id_produk, id_vendor, id_kategori, kode_produk, nama_produk, spesifikasi, harga_tayang, stok, status_tayang) values
(1, 1, 1, 'PRD-IT-001', 'Laptop Dinas Pro 14', 'Core i7, RAM 16GB, SSD 512GB, Win 11 Pro', 14500000.00, 25, 'tayang'),
(2, 1, 1, 'PRD-IT-002', 'Server Rack Enterprise 2U', 'Xeon Silver, RAM 64GB, 2x2TB NVMe', 48000000.00, 5, 'tayang'),
(3, 4, 2, 'PRD-ATK-001', 'Kertas HVS A4 80gr (1 Dus)', 'Isi 5 rim, putih bersih standar SNI', 265000.00, 150, 'tayang'),
(4, 3, 3, 'PRD-ALK-001', 'Patient Monitor ICU 5 Parameter', 'Layar 12 inch, ECG, SpO2, NIBP, Temp', 22000000.00, 8, 'tayang'),
(5, 2, 4, 'PRD-KNS-001', 'Paket Pengecatan Gedung Kantor', 'Cat eksterior weatherproof per 100m2', 8500000.00, 10, 'menunggu_verifikasi'),
(6, 4, 2, 'PRD-ATK-002', 'Toner Printer LaserJet Hitam', 'Kapasitas cetak 3000 halaman', 950000.00, 0, 'nonaktif');

-- 5. PAKET_TENDER (5 baris; tender 5 baru draft dan sengaja belum ada pesertanya)
insert into paket_tender (id_tender, id_pembuat, kode_tender, nama_paket, pagu_anggaran, waktu_buka, waktu_tutup, status_tender) values
(1, 2, 'TDR-2026-001', 'Pengadaan Komputer Laboratorium Sekolah', 500000000.00, '2026-10-01 08:00:00', '2026-10-10 16:00:00', 'selesai'),
(2, 2, 'TDR-2026-002', 'Renovasi Gedung Pelayanan Terpadu', 850000000.00, '2026-10-05 08:00:00', '2026-10-15 16:00:00', 'selesai'),
(3, 3, 'TDR-2026-003', 'Pengadaan Alat Kesehatan RSUD', 600000000.00, '2026-10-12 08:00:00', '2026-10-22 16:00:00', 'evaluasi'),
(4, 3, 'TDR-2026-004', 'Pengadaan ATK Tahunan Sekretariat Daerah', 150000000.00, '2026-11-01 08:00:00', '2026-11-12 16:00:00', 'dibuka'),
(5, 2, 'TDR-2026-005', 'Pengadaan Server Data Center Pemda', 950000000.00, '2026-12-01 08:00:00', '2026-12-10 16:00:00', 'draft');

-- 6. PESERTA_TENDER (8 baris - tabel jembatan minimal 8 baris)
insert into peserta_tender (id_peserta, id_tender, id_vendor, waktu_daftar, status_kualifikasi) values
(1, 1, 1, '2026-10-02 09:15:00', 'lolos_kualifikasi'),
(2, 1, 4, '2026-10-02 10:30:00', 'lolos_kualifikasi'),
(3, 2, 2, '2026-10-06 08:45:00', 'lolos_kualifikasi'),
(4, 2, 1, '2026-10-07 11:20:00', 'gugur'),
(5, 3, 3, '2026-10-13 13:10:00', 'lolos_kualifikasi'),
(6, 3, 1, '2026-10-14 14:00:00', 'lolos_kualifikasi'),
(7, 4, 4, '2026-11-02 09:00:00', 'terdaftar'),
(8, 4, 1, '2026-11-03 15:25:00', 'terdaftar');

-- 7. PENAWARAN (6 baris)
insert into penawaran (id_penawaran, id_peserta, nilai_penawaran, waktu_kirim_server, hash_integritas_waktu, status_penawaran) values
(1, 1, 475000000.00, '2026-10-08 14:20:11', 'a1b2c3d4e5f60001a1b2c3d4e5f60001a1b2c3d4e5f60001a1b2c3d4e5f60001', 'sah'),
(2, 2, 490000000.00, '2026-10-09 10:05:44', 'a1b2c3d4e5f60002a1b2c3d4e5f60002a1b2c3d4e5f60002a1b2c3d4e5f60002', 'sah'),
(3, 3, 810000000.00, '2026-10-12 15:50:02', 'a1b2c3d4e5f60003a1b2c3d4e5f60003a1b2c3d4e5f60003a1b2c3d4e5f60003', 'sah'),
(4, 5, 565000000.00, '2026-10-20 11:12:30', 'a1b2c3d4e5f60004a1b2c3d4e5f60004a1b2c3d4e5f60004a1b2c3d4e5f60004', 'sah'),
(5, 6, 585000000.00, '2026-10-21 09:40:18', 'a1b2c3d4e5f60005a1b2c3d4e5f60005a1b2c3d4e5f60005a1b2c3d4e5f60005', 'sah'),
(6, 7, 142000000.00, '2026-11-05 16:00:00', 'a1b2c3d4e5f60006a1b2c3d4e5f60006a1b2c3d4e5f60006a1b2c3d4e5f60006', 'terkirim');

-- 8. DOKUMEN_PENAWARAN (6 baris)
insert into dokumen_penawaran (id_dokumen, id_penawaran, nama_file, jenis_dokumen, path_storage, checksum_sha256, iv_enkripsi, ukuran_byte) values
(1, 1, 'adm_nusantara_tdr1.pdf', 'administrasi', '/vault/2026/10/adm_nusantara_tdr1.enc', 'f1e2d3c4b5a69788f1e2d3c4b5a69788f1e2d3c4b5a69788f1e2d3c4b5a69788', '101112131415161718191a1b1c1d1e1f', 1048576),
(2, 1, 'tek_nusantara_tdr1.pdf', 'teknis', '/vault/2026/10/tek_nusantara_tdr1.enc', 'f1e2d3c4b5a69789f1e2d3c4b5a69789f1e2d3c4b5a69789f1e2d3c4b5a69789', '201112131415161718191a1b1c1d1e1f', 2450120),
(3, 2, 'hrg_kaliurang_tdr1.pdf', 'harga', '/vault/2026/10/hrg_kaliurang_tdr1.enc', 'f1e2d3c4b5a69790f1e2d3c4b5a69790f1e2d3c4b5a69790f1e2d3c4b5a69790', '301112131415161718191a1b1c1d1e1f', 890400),
(4, 3, 'tek_mataram_tdr2.pdf', 'teknis', '/vault/2026/10/tek_mataram_tdr2.enc', 'f1e2d3c4b5a69791f1e2d3c4b5a69791f1e2d3c4b5a69791f1e2d3c4b5a69791', '401112131415161718191a1b1c1d1e1f', 5120000),
(5, 4, 'adm_merapi_tdr3.pdf', 'administrasi', '/vault/2026/10/adm_merapi_tdr3.enc', 'f1e2d3c4b5a69792f1e2d3c4b5a69792f1e2d3c4b5a69792f1e2d3c4b5a69792', '501112131415161718191a1b1c1d1e1f', 1530000),
(6, 5, 'hrg_nusantara_tdr3.pdf', 'harga', '/vault/2026/10/hrg_nusantara_tdr3.enc', 'f1e2d3c4b5a69793f1e2d3c4b5a69793f1e2d3c4b5a69793f1e2d3c4b5a69793', '601112131415161718191a1b1c1d1e1f', 980200);

-- 9. EVALUASI_PENAWARAN (5 baris)
insert into evaluasi_penawaran (id_evaluasi, id_penawaran, id_evaluator, skor_administrasi, skor_teknis, skor_harga, status_rekomendasi) values
(1, 1, 2, 95.00, 90.00, 92.50, 'pemenang'),
(2, 2, 2, 90.00, 82.00, 85.00, 'lulus'),
(3, 3, 2, 92.00, 88.00, 90.00, 'pemenang'),
(4, 4, 3, 94.00, 91.00, 89.00, 'lulus'),
(5, 5, 3, 85.00, 74.00, 80.00, 'tidak_lulus');

-- 10. AUDIT_LOG (5 baris; ada id_pengguna dan data_lama yang NULL)
insert into audit_log (id_log, id_pengguna, nama_tabel, id_rekaman, aksi, data_lama, data_baru, ip_address, waktu_aksi) values
(1, 1, 'pengguna', 1, 'LOGIN', NULL, '{"status": "sukses"}', '192.168.1.10', '2026-10-01 07:50:00'),
(2, 2, 'paket_tender', 1, 'INSERT', NULL, '{"kode_tender": "TDR-2026-001"}', '192.168.1.15', '2026-10-01 07:55:00'),
(3, 4, 'penawaran', 1, 'INSERT', NULL, '{"nilai_penawaran": 475000000}', '103.112.45.12', '2026-10-08 14:20:11'),
(4, 2, 'evaluasi_penawaran', 1, 'UPDATE', '{"status_rekomendasi": "lulus"}', '{"status_rekomendasi": "pemenang"}', '192.168.1.15', '2026-10-11 10:00:00'),
(5, NULL, 'pengguna', NULL, 'ACCESS_DENIED', NULL, '{"percobaan_user": "unknown_bot"}', '45.77.120.88', '2026-11-01 02:14:09');
