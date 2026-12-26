-- =========================================================
-- MODUL 7: SELECT DAN FUNGSI SKALAR - KOPMA
-- Database: kopma_026
-- NIM: 25430026
-- =========================================================

USE kopma_026;

-- ---------------------------------------------------------
-- D.1: PROYEKSI DAN PENYARINGAN
-- ---------------------------------------------------------

-- KI-03: Barang yang stoknya di bawah batas minimum (perlu dipesan ulang)
-- Harapan: Muncul barang dengan stok_barang < stok_min_barang, diurutkan dari kekurangan terbesar
SELECT kode_barang, nama_barang, stok_barang, stok_min_barang,
       stok_min_barang - stok_barang AS kurang
FROM barang
WHERE stok_barang < stok_min_barang
ORDER BY kurang DESC;

-- Kueri penyaringan 1 (IN): Barang kategori ATK atau minuman
-- Harapan: Hanya menampilkan barang dengan kategori 'ATK' atau 'minuman'
SELECT kode_barang, nama_barang, kategori_barang, harga_jual_barang
FROM barang
WHERE kategori_barang IN ('ATK', 'minuman')
ORDER BY kategori_barang, nama_barang;

-- Kueri penyaringan 2 (BETWEEN): Nota penjualan pada rentang tanggal Desember 2026
-- Harapan: Menampilkan transaksi penjualan selama bulan Desember 2026
SELECT no_nota_penjualan, tgl_penjualan, kode_petugas, no_anggota, bayar_penjualan
FROM penjualan
WHERE tgl_penjualan BETWEEN '2026-12-01 00:00:00' AND '2026-12-31 23:59:59'
ORDER BY tgl_penjualan ASC;