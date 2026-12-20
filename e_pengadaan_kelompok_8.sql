-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Waktu pembuatan: 20 Des 2026 pada 14.34
-- Versi server: 10.11.16-MariaDB
-- Versi PHP: 8.5.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Basis data: `e_pengadaan_kelompok_8`
--

-- --------------------------------------------------------

--
-- Struktur dari tabel `announcements`
--

CREATE TABLE `announcements` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) NOT NULL,
  `slug` varchar(255) NOT NULL,
  `body` longtext NOT NULL,
  `status` varchar(20) NOT NULL DEFAULT 'draft',
  `published_at` timestamp NULL DEFAULT NULL,
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `announcements`
--

INSERT INTO `announcements` (`id`, `title`, `slug`, `body`, `status`, `published_at`, `created_by`, `created_at`, `updated_at`) VALUES
(1, 'Panduan Melengkapi Profil Penyedia [DEMO]', 'panduan-melengkapi-profil-penyedia-demo', '[DATA DEMO] Penyedia perlu melengkapi identitas perusahaan, NIB, informasi penanggung jawab, alamat, dan dokumen legalitas sebelum Admin dapat menyelesaikan verifikasi.', 'published', '2026-12-20 01:06:32', 1, '2026-12-20 01:06:32', '2026-12-20 01:06:32'),
(2, 'Panduan Mengikuti Paket Tender [DEMO]', 'panduan-mengikuti-paket-tender-demo', '[DATA DEMO] Periksa ruang lingkup, persyaratan, anggaran, dan batas akhir setiap paket. Pengiriman penawaran hanya dapat dilakukan oleh penyedia yang profilnya telah diverifikasi.', 'published', '2026-12-20 01:06:32', 1, '2026-12-20 01:06:32', '2026-12-20 01:06:32'),
(3, 'Panduan Dokumen Penawaran [DEMO]', 'panduan-dokumen-penawaran-demo', '[DATA DEMO] Siapkan proposal teknis dan dokumen pendukung sesuai ketentuan paket tender. Pastikan file dapat dibaca dan dikirim sebelum batas akhir.', 'published', '2026-12-20 01:06:32', 1, '2026-12-20 01:06:32', '2026-12-20 01:06:32');

-- --------------------------------------------------------

--
-- Struktur dari tabel `audit_logs`
--

CREATE TABLE `audit_logs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `action` varchar(100) NOT NULL,
  `entity_type` varchar(100) DEFAULT NULL,
  `entity_id` bigint(20) UNSIGNED DEFAULT NULL,
  `description` text DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `audit_logs`
--

INSERT INTO `audit_logs` (`id`, `user_id`, `action`, `entity_type`, `entity_id`, `description`, `ip_address`, `user_agent`, `created_at`) VALUES
(1, NULL, 'login_failed', 'User', NULL, 'Percobaan login gagal untuk identifier: admin@epengadaan.test', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36', '2026-12-20 01:08:19'),
(2, NULL, 'login_failed', 'User', NULL, 'Percobaan login gagal untuk identifier: admin@epengadaan.test', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36', '2026-12-20 01:14:06'),
(3, 1, 'login', 'User', 1, 'Pengguna berhasil masuk.', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36', '2026-12-20 01:18:49'),
(4, 1, 'logout', 'User', 1, 'Pengguna keluar dari aplikasi.', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36', '2026-12-20 01:19:51'),
(5, NULL, 'login_failed', 'User', NULL, 'Percobaan login gagal untuk identifier: vendor@epengadaan.test', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36', '2026-12-20 01:20:12'),
(6, 2, 'login', 'User', 2, 'Pengguna berhasil masuk.', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36', '2026-12-20 01:20:29'),
(7, 2, 'vendor_profile_updated', 'VendorProfile', 1, 'Informasi non-legal penyedia diperbarui tanpa mengubah status verifikasi. Perubahan: NIB.', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36', '2026-12-20 01:24:28'),
(8, 2, 'logout', 'User', 2, 'Pengguna keluar dari aplikasi.', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36', '2026-12-20 01:24:31'),
(9, 2, 'login', 'User', 2, 'Pengguna berhasil masuk.', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36', '2026-12-20 01:25:22'),
(10, 2, 'logout', 'User', 2, 'Pengguna keluar dari aplikasi.', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36', '2026-12-20 01:25:49'),
(11, 2, 'login', 'User', 2, 'Pengguna berhasil masuk.', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36', '2026-12-20 01:30:37'),
(12, NULL, 'login_failed', 'User', NULL, 'Percobaan login gagal untuk identifier: admin@epengadaan.test', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36', '2026-12-20 01:54:03'),
(13, NULL, 'login_failed', 'User', NULL, 'Percobaan login gagal untuk identifier: admin@epengadaan.test', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36', '2026-12-20 01:54:07'),
(14, 3, 'login', 'User', 3, 'Pengguna berhasil masuk.', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36', '2026-12-20 01:54:33'),
(15, 3, 'logout', 'User', 3, 'Pengguna keluar dari aplikasi.', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36', '2026-12-20 01:56:55'),
(16, NULL, 'login_failed', 'User', NULL, 'Percobaan login gagal untuk identifier: vendor@epengadaan.test', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36', '2026-12-20 01:57:05'),
(17, 2, 'login', 'User', 2, 'Pengguna berhasil masuk.', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36', '2026-12-20 01:57:07'),
(18, 2, 'login', 'User', 2, 'Pengguna berhasil masuk.', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36', '2026-12-20 01:57:07'),
(19, 2, 'login', 'User', 2, 'Pengguna berhasil masuk.', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36', '2026-12-20 01:57:07'),
(20, 2, 'login', 'User', 2, 'Pengguna berhasil masuk.', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36', '2026-12-20 01:57:08'),
(21, NULL, 'login_failed', 'User', NULL, 'Percobaan login gagal untuk identifier: admin@epengadaan.test', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36', '2026-12-20 02:40:37'),
(22, NULL, 'login_failed', 'User', NULL, 'Percobaan login gagal untuk identifier: admin@epengadaan.test', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36', '2026-12-20 02:47:07'),
(23, NULL, 'login_failed', 'User', NULL, 'Percobaan login gagal untuk identifier: pejabat@epengadaan.test', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36', '2026-12-20 02:47:47'),
(24, 1, 'login', 'User', 1, 'Pengguna berhasil masuk.', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36', '2026-12-20 02:48:19'),
(25, 1, 'category_created', 'Category', 6, 'Kategori \"Peralatan medis PAKET C\" ditambahkan.', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36', '2026-12-20 02:49:54'),
(26, 1, 'logout', 'User', 1, 'Pengguna keluar dari aplikasi.', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36', '2026-12-20 02:50:13'),
(27, 2, 'login', 'User', 2, 'Pengguna berhasil masuk.', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36', '2026-12-20 02:50:42'),
(28, 2, 'logout', 'User', 2, 'Pengguna keluar dari aplikasi.', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36', '2026-12-20 02:51:43'),
(29, NULL, 'login_failed', 'User', NULL, 'Percobaan login gagal untuk identifier: admin@epengadaan.test', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36', '2026-12-20 02:51:58'),
(30, 1, 'login', 'User', 1, 'Pengguna berhasil masuk.', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36', '2026-12-20 02:52:09'),
(31, 1, 'logout', 'User', 1, 'Pengguna keluar dari aplikasi.', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36', '2026-12-20 02:54:56'),
(32, 1, 'login', 'User', 1, 'Pengguna berhasil masuk.', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36', '2026-12-20 03:00:03'),
(33, 1, 'logout', 'User', 1, 'Pengguna keluar dari aplikasi.', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36', '2026-12-20 03:01:32'),
(34, 2, 'login', 'User', 2, 'Pengguna berhasil masuk.', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36', '2026-12-20 03:01:44'),
(35, 2, 'logout', 'User', 2, 'Pengguna keluar dari aplikasi.', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36', '2026-12-20 03:04:19'),
(36, 1, 'login', 'User', 1, 'Pengguna berhasil masuk.', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36', '2026-12-20 03:04:37'),
(37, 1, 'tender_created', 'Tender', 3, 'Paket tender TDR-20261220100553-UK9 dibuat.', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36', '2026-12-20 03:05:53'),
(38, 1, 'tender_document_uploaded', 'TenderDocument', 1, 'Dokumen \"RABIES\" ditambahkan ke tender TDR-20261220100553-UK9.', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36', '2026-12-20 03:06:21'),
(39, 1, 'tender_document_updated', 'TenderDocument', 1, 'Dokumen \"RABIES\" pada tender TDR-20261220100553-UK9 diperbarui.', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36', '2026-12-20 03:06:28'),
(40, 1, 'tender_document_uploaded', 'TenderDocument', 2, 'Dokumen \"SEGERA\" ditambahkan ke tender TDR-20261220100553-UK9.', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36', '2026-12-20 03:06:52'),
(41, 1, 'tender_document_deleted', 'TenderDocument', 2, 'Dokumen \"SEGERA\" dihapus dari tender TDR-20261220100553-UK9.', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36', '2026-12-20 03:07:00'),
(42, 1, 'user_updated', 'User', 2, 'Akun vendor@epengadaan.test diperbarui. Role: vendor menjadi vendor.', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36', '2026-12-20 03:07:34'),
(43, 1, 'user_updated', 'User', 3, 'Akun pejabat@epengadaan.test diperbarui. Role: pejabat_pengadaan menjadi pejabat_pengadaan.', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36', '2026-12-20 03:07:55'),
(44, 1, 'user_updated', 'User', 3, 'Akun pejabat@epengadaan.test diperbarui. Role: pejabat_pengadaan menjadi pejabat_pengadaan.', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36', '2026-12-20 03:08:20'),
(45, 1, 'user_updated', 'User', 2, 'Akun vendor@epengadaan.test diperbarui. Role: vendor menjadi vendor.', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36', '2026-12-20 03:08:51'),
(46, 1, 'logout', 'User', 1, 'Pengguna keluar dari aplikasi.', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36', '2026-12-20 03:11:21'),
(47, 2, 'login', 'User', 2, 'Pengguna berhasil masuk.', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36', '2026-12-20 03:11:37'),
(48, 2, 'logout', 'User', 2, 'Pengguna keluar dari aplikasi.', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36', '2026-12-20 03:13:11'),
(49, 1, 'login', 'User', 1, 'Pengguna berhasil masuk.', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36', '2026-12-20 03:13:18'),
(50, 1, 'logout', 'User', 1, 'Pengguna keluar dari aplikasi.', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36', '2026-12-20 03:14:11'),
(51, 2, 'login', 'User', 2, 'Pengguna berhasil masuk.', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36', '2026-12-20 03:14:22'),
(52, 2, 'vendor_profile_updated', 'VendorProfile', 1, 'Informasi non-legal penyedia diperbarui tanpa mengubah status verifikasi.', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36', '2026-12-20 03:14:52'),
(53, 2, 'vendor_profile_updated', 'VendorProfile', 1, 'Informasi non-legal penyedia diperbarui tanpa mengubah status verifikasi. Perubahan: Dokumen NIB, Dokumen NPWP, Akta/Dokumen Usaha.', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36', '2026-12-20 03:15:14'),
(54, 2, 'vendor_profile_updated', 'VendorProfile', 1, 'Informasi non-legal penyedia diperbarui tanpa mengubah status verifikasi. Perubahan: Nama perusahaan, NPWP.', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36', '2026-12-20 03:15:37'),
(55, 2, 'logout', 'User', 2, 'Pengguna keluar dari aplikasi.', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36', '2026-12-20 03:16:03'),
(56, 1, 'login', 'User', 1, 'Pengguna berhasil masuk.', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36', '2026-12-20 03:16:09'),
(57, 1, 'vendor_verification', 'VendorProfile', 1, 'Status penyedia PT Penyedia Contoh [DEMO] BOKEP diubah menjadi verified oleh Admin Demo E-Pengadaan.', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36', '2026-12-20 03:16:13'),
(58, 1, 'logout', 'User', 1, 'Pengguna keluar dari aplikasi.', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36', '2026-12-20 03:16:16'),
(59, 2, 'login', 'User', 2, 'Pengguna berhasil masuk.', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36', '2026-12-20 03:16:25'),
(60, 2, 'bid_submitted', 'TenderBid', 1, 'Penyedia mengirim penawaran untuk tender TDR-20261220100553-UK9.', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36', '2026-12-20 03:17:03');

-- --------------------------------------------------------

--
-- Struktur dari tabel `cache`
--

CREATE TABLE `cache` (
  `key` varchar(255) NOT NULL,
  `value` mediumtext NOT NULL,
  `expiration` bigint(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `cache_locks`
--

CREATE TABLE `cache_locks` (
  `key` varchar(255) NOT NULL,
  `owner` varchar(255) NOT NULL,
  `expiration` bigint(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `catalog_items`
--

CREATE TABLE `catalog_items` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `category_id` bigint(20) UNSIGNED DEFAULT NULL,
  `created_by` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `sku` varchar(255) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `unit` varchar(50) NOT NULL DEFAULT 'unit',
  `price` decimal(16,2) NOT NULL DEFAULT 0.00,
  `stock` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `status` varchar(30) NOT NULL DEFAULT 'active',
  `image_path` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `catalog_items`
--

INSERT INTO `catalog_items` (`id`, `category_id`, `created_by`, `name`, `sku`, `description`, `unit`, `price`, `stock`, `status`, `image_path`, `created_at`, `updated_at`) VALUES
(1, 1, 1, 'Laptop Bisnis 14 Inci', 'SKU-IT-001', '[DATA DEMO] Laptop untuk kebutuhan administrasi dan pekerjaan perkantoran.', 'unit', 8750000.00, 12, 'active', NULL, '2026-12-20 01:06:32', '2026-12-20 01:06:32'),
(2, 1, 1, 'Komputer Desktop Office', 'SKU-IT-002', '[DATA DEMO] Komputer desktop untuk penggunaan kantor.', 'unit', 7950000.00, 8, 'active', NULL, '2026-12-20 01:06:32', '2026-12-20 01:06:32'),
(3, 1, 1, 'Printer Laser Monokrom', 'SKU-IT-003', '[DATA DEMO] Printer laser monokrom untuk pencetakan dokumen.', 'unit', 2850000.00, 15, 'active', NULL, '2026-12-20 01:06:32', '2026-12-20 01:06:32'),
(4, 1, 1, 'Proyektor Ruang Rapat', 'SKU-IT-004', '[DATA DEMO] Proyektor untuk presentasi dan rapat.', 'unit', 5400000.00, 5, 'active', NULL, '2026-12-20 01:06:32', '2026-12-20 01:06:32'),
(5, 1, 1, 'Router Gigabit', 'SKU-IT-005', '[DATA DEMO] Router jaringan gigabit untuk kantor.', 'unit', 1250000.00, 20, 'active', NULL, '2026-12-20 01:06:32', '2026-12-20 01:06:32'),
(6, 2, 1, 'Kertas HVS A4 80 gsm', 'SKU-ATK-001', '[DATA DEMO] Kertas fotokopi ukuran A4, 80 gsm.', 'rim', 58000.00, 120, 'active', NULL, '2026-12-20 01:06:32', '2026-12-20 01:06:32'),
(7, 2, 1, 'Pulpen Gel Hitam', 'SKU-ATK-002', '[DATA DEMO] Pulpen tinta gel hitam untuk administrasi.', 'lusin', 42000.00, 80, 'active', NULL, '2026-12-20 01:06:32', '2026-12-20 01:06:32'),
(8, 2, 1, 'Map Folder Plastik', 'SKU-ATK-003', '[DATA DEMO] Map folder untuk penyimpanan dokumen.', 'pak', 35000.00, 60, 'active', NULL, '2026-12-20 01:06:32', '2026-12-20 01:06:32'),
(9, 2, 1, 'Toner Printer Laser', 'SKU-ATK-004', '[DATA DEMO] Toner printer laser kompatibel untuk kantor.', 'unit', 465000.00, 18, 'active', NULL, '2026-12-20 01:06:32', '2026-12-20 01:06:32'),
(10, 3, 1, 'Kursi Kantor Ergonomis', 'SKU-FUR-001', '[DATA DEMO] Kursi kerja dengan sandaran dan pengaturan tinggi.', 'unit', 1450000.00, 25, 'active', NULL, '2026-12-20 01:06:32', '2026-12-20 01:06:32'),
(11, 3, 1, 'Meja Kerja 120 cm', 'SKU-FUR-002', '[DATA DEMO] Meja kerja kantor ukuran 120 cm.', 'unit', 1850000.00, 10, 'active', NULL, '2026-12-20 01:06:32', '2026-12-20 01:06:32'),
(12, 3, 1, 'Lemari Arsip 2 Pintu', 'SKU-FUR-003', '[DATA DEMO] Lemari penyimpanan arsip berbahan metal.', 'unit', 2350000.00, 6, 'active', NULL, '2026-12-20 01:06:32', '2026-12-20 01:06:32'),
(13, 4, 1, 'Jasa Pemeliharaan Komputer', 'SKU-JAS-001', '[DATA DEMO] Layanan perawatan perangkat komputer kantor.', 'paket', 3500000.00, 1, 'active', NULL, '2026-12-20 01:06:32', '2026-12-20 01:06:32'),
(14, 4, 1, 'Jasa Kebersihan Gedung', 'SKU-JAS-002', '[DATA DEMO] Layanan kebersihan area perkantoran.', 'bulan', 6500000.00, 1, 'active', NULL, '2026-12-20 01:06:32', '2026-12-20 01:06:32'),
(15, 5, 1, 'Helm Keselamatan Proyek', 'SKU-KON-001', '[DATA DEMO] Helm keselamatan untuk pekerjaan konstruksi.', 'unit', 95000.00, 100, 'active', NULL, '2026-12-20 01:06:32', '2026-12-20 01:06:32');

-- --------------------------------------------------------

--
-- Struktur dari tabel `categories`
--

CREATE TABLE `categories` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `slug` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `categories`
--

INSERT INTO `categories` (`id`, `name`, `slug`, `description`, `created_at`, `updated_at`) VALUES
(1, 'Perangkat IT', 'perangkat-it', '[DATA DEMO] Komputer, perangkat jaringan, dan perlengkapan teknologi informasi.', '2026-12-20 01:06:32', '2026-12-20 01:06:32'),
(2, 'Alat Tulis Kantor', 'alat-tulis-kantor', '[DATA DEMO] Alat tulis dan perlengkapan administrasi perkantoran.', '2026-12-20 01:06:32', '2026-12-20 01:06:32'),
(3, 'Furniture', 'furniture', '[DATA DEMO] Perabot dan perlengkapan ruang kerja.', '2026-12-20 01:06:32', '2026-12-20 01:06:32'),
(4, 'Jasa', 'jasa', '[DATA DEMO] Layanan operasional dan pemeliharaan.', '2026-12-20 01:06:32', '2026-12-20 01:06:32'),
(5, 'Konstruksi', 'konstruksi', '[DATA DEMO] Material dan perlengkapan pekerjaan konstruksi.', '2026-12-20 01:06:32', '2026-12-20 01:06:32'),
(6, 'Peralatan medis PAKET C', 'peralatan-medis-paket-c', 'Medis', '2026-12-20 02:49:54', '2026-12-20 02:49:54');

-- --------------------------------------------------------

--
-- Struktur dari tabel `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `uuid` varchar(255) NOT NULL,
  `connection` varchar(255) NOT NULL,
  `queue` varchar(255) NOT NULL,
  `payload` longtext NOT NULL,
  `exception` longtext NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `jobs`
--

CREATE TABLE `jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `queue` varchar(255) NOT NULL,
  `payload` longtext NOT NULL,
  `attempts` smallint(5) UNSIGNED NOT NULL,
  `reserved_at` int(10) UNSIGNED DEFAULT NULL,
  `available_at` int(10) UNSIGNED NOT NULL,
  `created_at` int(10) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `job_batches`
--

CREATE TABLE `job_batches` (
  `id` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `total_jobs` int(11) NOT NULL,
  `pending_jobs` int(11) NOT NULL,
  `failed_jobs` int(11) NOT NULL,
  `failed_job_ids` longtext NOT NULL,
  `options` mediumtext DEFAULT NULL,
  `cancelled_at` int(11) DEFAULT NULL,
  `created_at` int(11) NOT NULL,
  `finished_at` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `migrations`
--

CREATE TABLE `migrations` (
  `id` int(10) UNSIGNED NOT NULL,
  `migration` varchar(255) NOT NULL,
  `batch` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '0001_01_01_000000_create_users_table', 1),
(2, '0001_01_01_000001_create_cache_table', 1),
(3, '0001_01_01_000002_create_jobs_table', 1),
(4, '2026_12_19_200830_add_role_to_users_table', 1),
(5, '2026_12_19_201026_add_role_to_users_table', 1),
(6, '2026_12_19_201826_add_role_column_to_users_table_fix', 1),
(7, '2026_12_20_000001_create_vendor_profiles_table', 1),
(8, '2026_12_20_000002_create_categories_and_catalog_items_tables', 1),
(9, '2026_12_20_000003_create_tenders_and_bids_tables', 1),
(10, '2026_12_20_000004_create_audit_logs_table', 1),
(11, '2026_12_20_000005_create_announcements_table', 1),
(12, '2026_12_21_000001_add_tender_documents_and_requirements', 1),
(13, '2026_12_21_000002_enhance_vendor_verification_columns', 1),
(14, '2026_12_20_000006_add_agency_to_users_table', 2),
(15, '2026_12_20_095636_add_agency_and_approval_columns_to_users_table', 3),
(16, '2026_12_22_000001_create_procurement_requests_tables', 3),
(17, '2026_12_23_000001_add_request_tender_and_evaluation_tables', 3);

-- --------------------------------------------------------

--
-- Struktur dari tabel `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `procurement_requests`
--

CREATE TABLE `procurement_requests` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `request_code` varchar(40) NOT NULL,
  `buyer_id` bigint(20) UNSIGNED NOT NULL,
  `agency_name` varchar(255) DEFAULT NULL,
  `reason` varchar(1000) NOT NULL,
  `location` varchar(255) DEFAULT NULL,
  `needed_at` date DEFAULT NULL,
  `status` varchar(30) NOT NULL DEFAULT 'draft',
  `submitted_at` timestamp NULL DEFAULT NULL,
  `reviewed_by` bigint(20) UNSIGNED DEFAULT NULL,
  `reviewed_at` timestamp NULL DEFAULT NULL,
  `review_notes` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `procurement_request_histories`
--

CREATE TABLE `procurement_request_histories` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `procurement_request_id` bigint(20) UNSIGNED NOT NULL,
  `old_status` varchar(30) DEFAULT NULL,
  `new_status` varchar(30) NOT NULL,
  `changed_by` bigint(20) UNSIGNED DEFAULT NULL,
  `notes` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `procurement_request_items`
--

CREATE TABLE `procurement_request_items` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `procurement_request_id` bigint(20) UNSIGNED NOT NULL,
  `catalog_item_id` bigint(20) UNSIGNED DEFAULT NULL,
  `product_name` varchar(255) NOT NULL,
  `quantity` int(10) UNSIGNED NOT NULL DEFAULT 1,
  `unit` varchar(50) NOT NULL DEFAULT 'unit',
  `specifications` text DEFAULT NULL,
  `additional_notes` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `tenders`
--

CREATE TABLE `tenders` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `procurement_request_id` bigint(20) UNSIGNED DEFAULT NULL,
  `code` varchar(50) NOT NULL,
  `title` varchar(255) NOT NULL,
  `description` text NOT NULL,
  `category_id` bigint(20) UNSIGNED DEFAULT NULL,
  `tender_type` varchar(30) NOT NULL DEFAULT 'barang',
  `requires_document` tinyint(1) NOT NULL DEFAULT 1,
  `document_requirements` text DEFAULT NULL,
  `budget` decimal(16,2) NOT NULL,
  `location` varchar(255) DEFAULT NULL,
  `published_at` timestamp NULL DEFAULT NULL,
  `deadline_at` timestamp NOT NULL,
  `status` varchar(30) NOT NULL DEFAULT 'draft',
  `created_by` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `tenders`
--

INSERT INTO `tenders` (`id`, `procurement_request_id`, `code`, `title`, `description`, `category_id`, `tender_type`, `requires_document`, `document_requirements`, `budget`, `location`, `published_at`, `deadline_at`, `status`, `created_by`, `created_at`, `updated_at`) VALUES
(1, NULL, 'TDR-DEMO-2027-001', 'Pengadaan Laptop untuk Operasional Perkantoran [DEMO]', '[DATA DEMO] Pengadaan laptop untuk kebutuhan operasional perkantoran. Penyedia diminta mengirimkan proposal teknis dan dokumen penawaran sesuai ketentuan paket.', 1, 'barang', 1, 'Wajib melampirkan surat penawaran harga, spesifikasi teknis perangkat, dan pernyataan garansi resmi (PDF/DOC/DOCX).', 150000000.00, 'Yogyakarta', '2026-12-20 01:06:32', '2027-01-10 01:06:32', 'open', 1, '2026-12-20 01:06:32', '2026-12-20 01:06:32'),
(2, NULL, 'TDR-DEMO-2027-002', 'Pengadaan Perlengkapan Administrasi Kantor [DEMO]', '[DATA DEMO] Pengadaan perlengkapan administrasi dan alat tulis kantor. Detail spesifikasi akan mengikuti dokumen paket.', 2, 'barang', 0, 'Lampiran dokumen bersifat opsional untuk paket barang sederhana ini apabila rincian harga dan spesifikasi sudah lengkap pada kolom proposal teknis.', 35000000.00, 'Sleman, DI Yogyakarta', '2026-12-20 01:06:32', '2027-01-17 01:06:32', 'open', 1, '2026-12-20 01:06:32', '2026-12-20 01:06:32'),
(3, NULL, 'TDR-20261220100553-UK9', 'OBAT RABIES', 'YG MAU MAU AJA', 2, 'barang', 1, NULL, 1000000.00, 'DIY', '2026-12-20 03:05:53', '2026-12-21 10:05:00', 'open', 1, '2026-12-20 03:05:53', '2026-12-20 03:05:53');

-- --------------------------------------------------------

--
-- Struktur dari tabel `tender_bids`
--

CREATE TABLE `tender_bids` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `tender_id` bigint(20) UNSIGNED NOT NULL,
  `vendor_profile_id` bigint(20) UNSIGNED NOT NULL,
  `submitted_by` bigint(20) UNSIGNED NOT NULL,
  `bid_amount` decimal(16,2) NOT NULL,
  `proposal` text NOT NULL,
  `document_path` varchar(255) DEFAULT NULL,
  `document_original_name` varchar(255) DEFAULT NULL,
  `status` varchar(30) NOT NULL DEFAULT 'submitted',
  `evaluation_notes` text DEFAULT NULL,
  `evaluated_by` bigint(20) UNSIGNED DEFAULT NULL,
  `evaluated_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `tender_bids`
--

INSERT INTO `tender_bids` (`id`, `tender_id`, `vendor_profile_id`, `submitted_by`, `bid_amount`, `proposal`, `document_path`, `document_original_name`, `status`, `evaluation_notes`, `evaluated_by`, `evaluated_at`, `created_at`, `updated_at`) VALUES
(1, 3, 1, 2, 10000.00, '11eefeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee', 'tender-bids/3j2NDU4rrwvlXgsPlrue9HVWEzGJig7m0ESg9ORs.pdf', 'PETUNJUK TUGAS BESAR SJK.pdf', 'submitted', NULL, NULL, NULL, '2026-12-20 03:17:03', '2026-12-20 03:17:03');

-- --------------------------------------------------------

--
-- Struktur dari tabel `tender_bid_evaluations`
--

CREATE TABLE `tender_bid_evaluations` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `tender_bid_id` bigint(20) UNSIGNED NOT NULL,
  `criterion_id` bigint(20) UNSIGNED NOT NULL,
  `evaluator_id` bigint(20) UNSIGNED NOT NULL,
  `score` decimal(8,2) NOT NULL,
  `notes` text DEFAULT NULL,
  `evaluated_at` timestamp NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `tender_decision_histories`
--

CREATE TABLE `tender_decision_histories` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `tender_id` bigint(20) UNSIGNED NOT NULL,
  `tender_bid_id` bigint(20) UNSIGNED DEFAULT NULL,
  `actor_id` bigint(20) UNSIGNED NOT NULL,
  `decision` varchar(40) NOT NULL,
  `reason` text NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `tender_documents`
--

CREATE TABLE `tender_documents` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `tender_id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) NOT NULL,
  `original_name` varchar(255) NOT NULL,
  `file_path` varchar(500) NOT NULL,
  `mime_type` varchar(120) DEFAULT NULL,
  `file_size` bigint(20) UNSIGNED NOT NULL DEFAULT 0,
  `is_required` tinyint(1) NOT NULL DEFAULT 1,
  `uploaded_by` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `tender_documents`
--

INSERT INTO `tender_documents` (`id`, `tender_id`, `title`, `original_name`, `file_path`, `mime_type`, `file_size`, `is_required`, `uploaded_by`, `created_at`, `updated_at`) VALUES
(1, 3, 'RABIES', 'Project_Charter_Kelompok_8 v3 (3).docx', 'tender-documents/8j6xI17vdNSyAksSPEJKukyXhr7D3TeVjDfBYzlR.docx', 'application/vnd.openxmlformats-officedocument.wordprocessingml.document', 21885, 1, 1, '2026-12-20 03:06:21', '2026-12-20 03:06:21');

-- --------------------------------------------------------

--
-- Struktur dari tabel `tender_evaluation_criteria`
--

CREATE TABLE `tender_evaluation_criteria` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `tender_id` bigint(20) UNSIGNED NOT NULL,
  `category` varchar(30) NOT NULL,
  `criterion_name` varchar(255) NOT NULL,
  `weight` decimal(5,2) NOT NULL,
  `max_score` decimal(8,2) NOT NULL DEFAULT 100.00,
  `sort_order` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `role` varchar(30) NOT NULL DEFAULT 'vendor',
  `agency_name` varchar(255) DEFAULT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `can_approve_procurement` tinyint(1) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `role`, `agency_name`, `remember_token`, `created_at`, `updated_at`, `can_approve_procurement`) VALUES
(1, 'Admin Demo E-Pengadaan', 'admin@epengadaan.test', NULL, '$2y$12$ZygAbT22MnjEuIKbY0ZP5.nRtknv3LpPzkVlWlNoXHt3cXtQQOuz.', 'admin', NULL, NULL, '2026-12-20 01:06:32', '2026-12-20 02:45:20', 0),
(2, 'Vendor Demo', 'vendor@epengadaan.test', NULL, '$2y$12$EE9gLhx/8YoH4uwgMgYrvOgnUMj8E0qw.fA8stSUT.PmCYGmEcBYW', 'vendor', NULL, NULL, '2026-12-20 01:06:32', '2026-12-20 02:45:31', 0),
(3, 'Pejabat Pengadaan Demo', 'pejabat@epengadaan.test', NULL, '$2y$12$icA2iShKKD4J/irHU5rLP.1M2UXgQaWnHNVf7q9fiH2NPenyvkGDG', 'pejabat_pengadaan', 'Dinas Pendidikan Kabupaten Cilacap', NULL, '2026-12-20 01:52:27', '2026-12-20 03:08:20', 1);

-- --------------------------------------------------------

--
-- Struktur dari tabel `vendor_profiles`
--

CREATE TABLE `vendor_profiles` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `company_name` varchar(255) NOT NULL,
  `business_type` varchar(255) DEFAULT NULL,
  `nib` varchar(30) DEFAULT NULL,
  `npwp` varchar(30) DEFAULT NULL,
  `pic_name` varchar(255) NOT NULL,
  `phone` varchar(30) NOT NULL,
  `province` varchar(255) DEFAULT NULL,
  `city` varchar(255) DEFAULT NULL,
  `address` text NOT NULL,
  `nib_document` varchar(255) DEFAULT NULL,
  `npwp_document` varchar(255) DEFAULT NULL,
  `deed_document` varchar(255) DEFAULT NULL,
  `verification_status` varchar(30) NOT NULL DEFAULT 'pending',
  `rejection_reason` text DEFAULT NULL,
  `verified_by` bigint(20) UNSIGNED DEFAULT NULL,
  `verified_at` timestamp NULL DEFAULT NULL,
  `documents_updated_at` timestamp NULL DEFAULT NULL,
  `last_changed_fields` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `vendor_profiles`
--

INSERT INTO `vendor_profiles` (`id`, `user_id`, `company_name`, `business_type`, `nib`, `npwp`, `pic_name`, `phone`, `province`, `city`, `address`, `nib_document`, `npwp_document`, `deed_document`, `verification_status`, `rejection_reason`, `verified_by`, `verified_at`, `documents_updated_at`, `last_changed_fields`, `created_at`, `updated_at`) VALUES
(1, 2, 'PT Penyedia Contoh [DEMO] BOKEP', 'Perdagangan Umum', 'DEMO-VENDOR-0001r', '00.000.000.0-000.000d22d2e2e2', 'Penanggung Jawab Demo', '081200000001', 'DI Yogyakarta', 'Yogyakarta', '[DATA DEMO] Alamat contoh untuk demonstrasi lokal.', 'vendor-documents/sGKRDycM1iJ3UFfTQpwqyDfanqyP9ZPCQD91MllO.pdf', 'vendor-documents/DUhCiK2x32LyRA1pEMOWEFy4Xgt8laP5YCThRXDm.pdf', 'vendor-documents/FMDvyu0bQkR3SHucI5qZD9nT3PLstqAmH9Qq3ZjX.pdf', 'verified', NULL, 1, '2026-12-20 03:16:13', '2026-12-20 03:15:37', NULL, '2026-12-20 01:06:32', '2026-12-20 03:16:13');

--
-- Indeks untuk tabel yang dibuang
--

--
-- Indeks untuk tabel `announcements`
--
ALTER TABLE `announcements`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `announcements_slug_unique` (`slug`),
  ADD KEY `announcements_created_by_foreign` (`created_by`),
  ADD KEY `announcements_status_index` (`status`),
  ADD KEY `announcements_published_at_index` (`published_at`);

--
-- Indeks untuk tabel `audit_logs`
--
ALTER TABLE `audit_logs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `audit_logs_user_id_foreign` (`user_id`),
  ADD KEY `audit_logs_entity_type_entity_id_index` (`entity_type`,`entity_id`),
  ADD KEY `audit_logs_created_at_index` (`created_at`);

--
-- Indeks untuk tabel `cache`
--
ALTER TABLE `cache`
  ADD PRIMARY KEY (`key`),
  ADD KEY `cache_expiration_index` (`expiration`);

--
-- Indeks untuk tabel `cache_locks`
--
ALTER TABLE `cache_locks`
  ADD PRIMARY KEY (`key`),
  ADD KEY `cache_locks_expiration_index` (`expiration`);

--
-- Indeks untuk tabel `catalog_items`
--
ALTER TABLE `catalog_items`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `catalog_items_sku_unique` (`sku`),
  ADD KEY `catalog_items_created_by_foreign` (`created_by`),
  ADD KEY `catalog_items_category_id_status_index` (`category_id`,`status`),
  ADD KEY `catalog_items_status_index` (`status`);

--
-- Indeks untuk tabel `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `categories_name_unique` (`name`),
  ADD UNIQUE KEY `categories_slug_unique` (`slug`);

--
-- Indeks untuk tabel `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`),
  ADD KEY `failed_jobs_connection_queue_failed_at_index` (`connection`,`queue`,`failed_at`);

--
-- Indeks untuk tabel `jobs`
--
ALTER TABLE `jobs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `jobs_queue_index` (`queue`);

--
-- Indeks untuk tabel `job_batches`
--
ALTER TABLE `job_batches`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indeks untuk tabel `procurement_requests`
--
ALTER TABLE `procurement_requests`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `procurement_requests_request_code_unique` (`request_code`),
  ADD KEY `procurement_requests_reviewed_by_foreign` (`reviewed_by`),
  ADD KEY `procurement_requests_buyer_id_status_index` (`buyer_id`,`status`),
  ADD KEY `procurement_requests_status_index` (`status`);

--
-- Indeks untuk tabel `procurement_request_histories`
--
ALTER TABLE `procurement_request_histories`
  ADD PRIMARY KEY (`id`),
  ADD KEY `procurement_request_histories_procurement_request_id_foreign` (`procurement_request_id`),
  ADD KEY `procurement_request_histories_changed_by_foreign` (`changed_by`);

--
-- Indeks untuk tabel `procurement_request_items`
--
ALTER TABLE `procurement_request_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `procurement_request_items_procurement_request_id_foreign` (`procurement_request_id`),
  ADD KEY `procurement_request_items_catalog_item_id_foreign` (`catalog_item_id`);

--
-- Indeks untuk tabel `tenders`
--
ALTER TABLE `tenders`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `tenders_code_unique` (`code`),
  ADD UNIQUE KEY `tenders_procurement_request_id_unique` (`procurement_request_id`),
  ADD KEY `tenders_category_id_foreign` (`category_id`),
  ADD KEY `tenders_created_by_foreign` (`created_by`),
  ADD KEY `tenders_status_deadline_at_index` (`status`,`deadline_at`),
  ADD KEY `tenders_status_index` (`status`);

--
-- Indeks untuk tabel `tender_bids`
--
ALTER TABLE `tender_bids`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `tender_bids_tender_id_vendor_profile_id_unique` (`tender_id`,`vendor_profile_id`),
  ADD KEY `tender_bids_vendor_profile_id_foreign` (`vendor_profile_id`),
  ADD KEY `tender_bids_submitted_by_foreign` (`submitted_by`),
  ADD KEY `tender_bids_evaluated_by_foreign` (`evaluated_by`),
  ADD KEY `tender_bids_status_index` (`status`);

--
-- Indeks untuk tabel `tender_bid_evaluations`
--
ALTER TABLE `tender_bid_evaluations`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `tender_bid_evaluations_tender_bid_id_criterion_id_unique` (`tender_bid_id`,`criterion_id`),
  ADD KEY `tender_bid_evaluations_criterion_id_foreign` (`criterion_id`),
  ADD KEY `tender_bid_evaluations_evaluator_id_foreign` (`evaluator_id`);

--
-- Indeks untuk tabel `tender_decision_histories`
--
ALTER TABLE `tender_decision_histories`
  ADD PRIMARY KEY (`id`),
  ADD KEY `tender_decision_histories_tender_id_foreign` (`tender_id`),
  ADD KEY `tender_decision_histories_tender_bid_id_foreign` (`tender_bid_id`),
  ADD KEY `tender_decision_histories_actor_id_foreign` (`actor_id`);

--
-- Indeks untuk tabel `tender_documents`
--
ALTER TABLE `tender_documents`
  ADD PRIMARY KEY (`id`),
  ADD KEY `tender_documents_uploaded_by_foreign` (`uploaded_by`),
  ADD KEY `tender_documents_tender_id_is_required_index` (`tender_id`,`is_required`);

--
-- Indeks untuk tabel `tender_evaluation_criteria`
--
ALTER TABLE `tender_evaluation_criteria`
  ADD PRIMARY KEY (`id`),
  ADD KEY `tender_evaluation_criteria_tender_id_sort_order_index` (`tender_id`,`sort_order`);

--
-- Indeks untuk tabel `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`),
  ADD KEY `users_role_index` (`role`);

--
-- Indeks untuk tabel `vendor_profiles`
--
ALTER TABLE `vendor_profiles`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `vendor_profiles_user_id_unique` (`user_id`),
  ADD UNIQUE KEY `vendor_profiles_nib_unique` (`nib`),
  ADD KEY `vendor_profiles_verified_by_foreign` (`verified_by`),
  ADD KEY `vendor_profiles_verification_status_index` (`verification_status`);

--
-- AUTO_INCREMENT untuk tabel yang dibuang
--

--
-- AUTO_INCREMENT untuk tabel `announcements`
--
ALTER TABLE `announcements`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT untuk tabel `audit_logs`
--
ALTER TABLE `audit_logs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=61;

--
-- AUTO_INCREMENT untuk tabel `catalog_items`
--
ALTER TABLE `catalog_items`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT untuk tabel `categories`
--
ALTER TABLE `categories`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT untuk tabel `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- AUTO_INCREMENT untuk tabel `procurement_requests`
--
ALTER TABLE `procurement_requests`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `procurement_request_histories`
--
ALTER TABLE `procurement_request_histories`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `procurement_request_items`
--
ALTER TABLE `procurement_request_items`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `tenders`
--
ALTER TABLE `tenders`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT untuk tabel `tender_bids`
--
ALTER TABLE `tender_bids`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT untuk tabel `tender_bid_evaluations`
--
ALTER TABLE `tender_bid_evaluations`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `tender_decision_histories`
--
ALTER TABLE `tender_decision_histories`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `tender_documents`
--
ALTER TABLE `tender_documents`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT untuk tabel `tender_evaluation_criteria`
--
ALTER TABLE `tender_evaluation_criteria`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT untuk tabel `vendor_profiles`
--
ALTER TABLE `vendor_profiles`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- Ketidakleluasaan untuk tabel pelimpahan (Dumped Tables)
--

--
-- Ketidakleluasaan untuk tabel `announcements`
--
ALTER TABLE `announcements`
  ADD CONSTRAINT `announcements_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Ketidakleluasaan untuk tabel `audit_logs`
--
ALTER TABLE `audit_logs`
  ADD CONSTRAINT `audit_logs_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Ketidakleluasaan untuk tabel `catalog_items`
--
ALTER TABLE `catalog_items`
  ADD CONSTRAINT `catalog_items_category_id_foreign` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `catalog_items_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`);

--
-- Ketidakleluasaan untuk tabel `procurement_requests`
--
ALTER TABLE `procurement_requests`
  ADD CONSTRAINT `procurement_requests_buyer_id_foreign` FOREIGN KEY (`buyer_id`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `procurement_requests_reviewed_by_foreign` FOREIGN KEY (`reviewed_by`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Ketidakleluasaan untuk tabel `procurement_request_histories`
--
ALTER TABLE `procurement_request_histories`
  ADD CONSTRAINT `procurement_request_histories_changed_by_foreign` FOREIGN KEY (`changed_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `procurement_request_histories_procurement_request_id_foreign` FOREIGN KEY (`procurement_request_id`) REFERENCES `procurement_requests` (`id`) ON DELETE CASCADE;

--
-- Ketidakleluasaan untuk tabel `procurement_request_items`
--
ALTER TABLE `procurement_request_items`
  ADD CONSTRAINT `procurement_request_items_catalog_item_id_foreign` FOREIGN KEY (`catalog_item_id`) REFERENCES `catalog_items` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `procurement_request_items_procurement_request_id_foreign` FOREIGN KEY (`procurement_request_id`) REFERENCES `procurement_requests` (`id`) ON DELETE CASCADE;

--
-- Ketidakleluasaan untuk tabel `tenders`
--
ALTER TABLE `tenders`
  ADD CONSTRAINT `tenders_category_id_foreign` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `tenders_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `tenders_procurement_request_id_foreign` FOREIGN KEY (`procurement_request_id`) REFERENCES `procurement_requests` (`id`) ON DELETE SET NULL;

--
-- Ketidakleluasaan untuk tabel `tender_bids`
--
ALTER TABLE `tender_bids`
  ADD CONSTRAINT `tender_bids_evaluated_by_foreign` FOREIGN KEY (`evaluated_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `tender_bids_submitted_by_foreign` FOREIGN KEY (`submitted_by`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `tender_bids_tender_id_foreign` FOREIGN KEY (`tender_id`) REFERENCES `tenders` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `tender_bids_vendor_profile_id_foreign` FOREIGN KEY (`vendor_profile_id`) REFERENCES `vendor_profiles` (`id`) ON DELETE CASCADE;

--
-- Ketidakleluasaan untuk tabel `tender_bid_evaluations`
--
ALTER TABLE `tender_bid_evaluations`
  ADD CONSTRAINT `tender_bid_evaluations_criterion_id_foreign` FOREIGN KEY (`criterion_id`) REFERENCES `tender_evaluation_criteria` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `tender_bid_evaluations_evaluator_id_foreign` FOREIGN KEY (`evaluator_id`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `tender_bid_evaluations_tender_bid_id_foreign` FOREIGN KEY (`tender_bid_id`) REFERENCES `tender_bids` (`id`) ON DELETE CASCADE;

--
-- Ketidakleluasaan untuk tabel `tender_decision_histories`
--
ALTER TABLE `tender_decision_histories`
  ADD CONSTRAINT `tender_decision_histories_actor_id_foreign` FOREIGN KEY (`actor_id`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `tender_decision_histories_tender_bid_id_foreign` FOREIGN KEY (`tender_bid_id`) REFERENCES `tender_bids` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `tender_decision_histories_tender_id_foreign` FOREIGN KEY (`tender_id`) REFERENCES `tenders` (`id`) ON DELETE CASCADE;

--
-- Ketidakleluasaan untuk tabel `tender_documents`
--
ALTER TABLE `tender_documents`
  ADD CONSTRAINT `tender_documents_tender_id_foreign` FOREIGN KEY (`tender_id`) REFERENCES `tenders` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `tender_documents_uploaded_by_foreign` FOREIGN KEY (`uploaded_by`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Ketidakleluasaan untuk tabel `tender_evaluation_criteria`
--
ALTER TABLE `tender_evaluation_criteria`
  ADD CONSTRAINT `tender_evaluation_criteria_tender_id_foreign` FOREIGN KEY (`tender_id`) REFERENCES `tenders` (`id`) ON DELETE CASCADE;

--
-- Ketidakleluasaan untuk tabel `vendor_profiles`
--
ALTER TABLE `vendor_profiles`
  ADD CONSTRAINT `vendor_profiles_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `vendor_profiles_verified_by_foreign` FOREIGN KEY (`verified_by`) REFERENCES `users` (`id`) ON DELETE SET NULL;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
