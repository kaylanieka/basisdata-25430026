-- =========================================================
-- MODUL 6: MENGISI, MENGUBAH, DAN MENGUJI DATA (DML) - KOPMA
-- =========================================================

USE kopma_026;

-- Bersihkan data lama terlebih dahulu (urutan anak ke induk)
DELETE FROM detail_penjualan;
DELETE FROM penjualan;
DELETE FROM barang;
DELETE FROM anggota;
DELETE FROM petugas;

-- ---------------------------------------------------------
-- D.1: MENGISI DATA INDUK (PARENT TABLES)
-- ---------------------------------------------------------

INSERT INTO petugas (kode_petugas, nama_petugas) VALUES
('PTG-001', 'Ahmad'),
('PTG-002', 'Siti'),
('PTG-003', 'Rina'),
('PTG-004', 'Joko'),
('PTG-005', 'Dimas');

INSERT INTO anggota (no_anggota, nama_anggota) VALUES
('A-0457', 'Budi Santoso'),
('A-0458', 'Citra Ayuningtyas'),
('A-0459', 'Deni Pratama');

INSERT INTO barang (kode_barang, nama_barang, kategori_barang, harga_jual_barang, stok_barang, stok_min_barang) VALUES
('ATK-001', 'Buku Tulis',      'ATK',     5000, 10, 5),
('ATK-002', 'Pensil 2B',       'ATK',     2000, 20, 10),
('ATK-003', 'Pulpen Gel 0.5',  'ATK',     4000, 50, 15),
('MNM-001', 'Air Mineral 600', 'minuman', 4000, 48, 24),
('MKN-001', 'Roti Cokelat',    'makanan', 5000, 6,  10);

-- ---------------------------------------------------------
-- D.2: MENCATAT TRANSAKSI PENJUALAN (CHILD TABLES)
-- ---------------------------------------------------------

INSERT INTO penjualan (no_nota_penjualan, tgl_penjualan, kode_petugas, no_anggota, bayar_penjualan) VALUES
('PJ-202612-001', '2026-12-20 09:15:00', 'PTG-001', 'A-0457', 20000),
('PJ-202612-002', '2026-12-20 10:30:00', 'PTG-002', 'A-0458', 15000),
('PJ-202612-003', '2026-12-21 14:05:00', 'PTG-001', NULL,     10000);

INSERT INTO detail_penjualan (no_nota_penjualan, kode_barang, qty_detail_penjualan, harga_satuan_detail_penjualan) VALUES
('PJ-202612-001', 'ATK-001', 2, 5000),
('PJ-202612-001', 'ATK-002', 3, 2000),
('PJ-202612-002', 'ATK-003', 2, 4000),
('PJ-202612-002', 'MNM-001', 1, 4000),
('PJ-202612-003', 'MKN-001', 2, 5000);

-- ---------------------------------------------------------
-- D.3: MENGURANGI STOK BARANG SESUAI TRANSAKSI
-- ---------------------------------------------------------

UPDATE barang SET stok_barang = stok_barang - 2 WHERE kode_barang = 'ATK-001';
UPDATE barang SET stok_barang = stok_barang - 3 WHERE kode_barang = 'ATK-002';
UPDATE barang SET stok_barang = stok_barang - 2 WHERE kode_barang = 'ATK-003';
UPDATE barang SET stok_barang = stok_barang - 1 WHERE kode_barang = 'MNM-001';
UPDATE barang SET stok_barang = stok_barang - 2 WHERE kode_barang = 'MKN-001';