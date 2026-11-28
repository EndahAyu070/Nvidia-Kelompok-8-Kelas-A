-- 03_query.sql - Kelompok 8 Tim NVIDIA
-- Query aplikasi untuk Sistem E-Katalog dan Lelang Pengadaan
use db_ekatalog_etender;

-- 1. Pertanyaan bisnis: Produk katalog apa saja yang sedang tayang beserta nama perusahaan vendor dan kategorinya?
-- Halaman/fitur: Halaman Utama E-Katalog Publik
-- Teknik: JOIN 3 tabel (produk_katalog -> vendor -> kategori)
-- Jumlah baris: 4
select p.kode_produk, p.nama_produk, p.harga_tayang, p.stok, v.nama_perusahaan, k.nama_kategori
from produk_katalog p
join vendor v on p.id_vendor = v.id_vendor
join kategori k on p.id_kategori = k.id_kategori
where p.status_tayang = 'tayang'
order by p.nama_produk asc;

-- 2. Pertanyaan bisnis: Vendor mana saja yang terdaftar tetapi belum pernah mengikuti paket tender sama sekali?
-- Halaman/fitur: Dashboard Admin UKPBJ (Monitoring Partisipasi Vendor)
-- Teknik: LEFT JOIN dengan IS NULL
-- Jumlah baris: 1
select v.id_vendor, v.nama_perusahaan, v.status_verifikasi
from vendor v
left join peserta_tender pt on v.id_vendor = pt.id_vendor
where pt.id_peserta is null;

-- 3. Pertanyaan bisnis: Paket tender mana saja yang diikuti oleh lebih dari 1 vendor peserta?
-- Halaman/fitur: Dashboard Pejabat Pengadaan (Rekap Persaingan Tender)
-- Teknik: JOIN + GROUP BY dengan HAVING
-- Jumlah baris: 4
select t.kode_tender, t.nama_paket, count(pt.id_peserta) as jumlah_peserta
from paket_tender t
join peserta_tender pt on t.id_tender = pt.id_tender
group by t.id_tender, t.kode_tender, t.nama_paket
having count(pt.id_peserta) > 1
order by jumlah_peserta desc;

-- 4. Pertanyaan bisnis: Produk katalog mana saja yang harganya di atas rata-rata harga seluruh produk katalog?
-- Halaman/fitur: Halaman Analisis Harga E-Katalog
-- Teknik: Subquery skalar (AVG)
-- Jumlah baris: 2
select kode_produk, nama_produk, harga_tayang
from produk_katalog
where harga_tayang > (select avg(harga_tayang) from produk_katalog)
order by harga_tayang desc;

-- 5. Pertanyaan bisnis: Siapa saja vendor yang ditetapkan sebagai pemenang tender beserta nama paket dan nilai penawarannya?
-- Halaman/fitur: Halaman Pengumuman Pemenang Tender (Uji jalur ERD: evaluasi_penawaran -> penawaran -> peserta_tender -> vendor & paket_tender)
-- Teknik: JOIN multi-tabel (5 tabel)
-- Jumlah baris: 2
select t.kode_tender, t.nama_paket, v.nama_perusahaan, pn.nilai_penawaran, ep.skor_teknis, ep.skor_harga
from evaluasi_penawaran ep
join penawaran pn on ep.id_penawaran = pn.id_penawaran
join peserta_tender pt on pn.id_peserta = pt.id_peserta
join vendor v on pt.id_vendor = v.id_vendor
join paket_tender t on pt.id_tender = t.id_tender
where ep.status_rekomendasi = 'pemenang';

-- 6. Pertanyaan bisnis: Perusahaan vendor mana saja yang memiliki produk berstatus tayang di kategori Perangkat Keras IT?
-- Halaman/fitur: Filter Pencarian Vendor Berdasarkan Kategori
-- Teknik: Subquery dengan IN
-- Jumlah baris: 1
select nama_perusahaan, npwp, alamat
from vendor
where id_vendor in (
    select pk.id_vendor
    from produk_katalog pk
    join kategori k on pk.id_kategori = k.id_kategori
    where k.nama_kategori = 'Perangkat Keras IT'
      and pk.status_tayang = 'tayang'
);
