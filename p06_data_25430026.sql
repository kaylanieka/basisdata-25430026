-- =========================================================
-- MODUL 6: MENGISI, MENGUBAH, DAN MENGUJI DATA (DML) - KLINIK
-- Database: klinik_026
-- NIM: 25430026
-- =========================================================

-- USE klinik_026;

-- Bersihkan data lama terlebih dahulu (urutan anak ke induk)
DELETE FROM resep_detail;
DELETE FROM resep;
DELETE FROM tindakan_kunjungan;
DELETE FROM kunjungan;
DELETE FROM obat;
DELETE FROM tindakan;
DELETE FROM dokter;
DELETE FROM pasien;

-- Reset AUTO_INCREMENT agar ID dimulai dari 1
ALTER TABLE pasien AUTO_INCREMENT = 1;
ALTER TABLE dokter AUTO_INCREMENT = 1;
ALTER TABLE tindakan AUTO_INCREMENT = 1;
ALTER TABLE obat AUTO_INCREMENT = 1;
ALTER TABLE kunjungan AUTO_INCREMENT = 1;
ALTER TABLE resep AUTO_INCREMENT = 1;

-- ---------------------------------------------------------
-- D.1: MENGISI DATA INDUK (MASTER TABLES)
-- ---------------------------------------------------------

INSERT INTO pasien (no_rm_pasien, nik_pasien, nama_pasien, tgl_lahir_pasien, jenis_kelamin_pasien, no_hp_pasien, alamat_pasien) VALUES
('RM-00001', '1872010101900001', 'Budi Santoso',      '1990-01-01', 'L', '081234567890', 'Jl. Sudirman No. 10, Metro'),
('RM-00002', '1872011505950002', 'Siti Aminah',       '1995-05-15', 'P', '081298765432', 'Jl. Ahmad Yani No. 22, Metro'),
('RM-00003', '1872012011000003', 'Andi Wijaya',       '2000-11-20', 'L', NULL,           'Jl. Diponegoro No. 5, Metro'),
('RM-00004', '1872010803880004', 'Dewi Lestari',      '1988-03-08', 'P', '085211223344', 'Jl. Pattimura No. 14, Metro');

INSERT INTO dokter (kode_dokter, nama_dokter, spesialisasi_dokter, no_sip_dokter) VALUES
('D001', 'dr. Hendra Pratama', 'Umum', 'SIP/001/2026/DINKES'),
('D002', 'dr. Rina Kusuma',    'Gigi', 'SIP/002/2026/DINKES'),
('D003', 'dr. Fajar Nugroho',  'Anak', 'SIP/003/2026/DINKES');

INSERT INTO tindakan (kode_tindakan, nama_tindakan, tarif_tindakan) VALUES
('TND-01', 'Pemeriksaan Umum',     50000.00),
('TND-02', 'Pembersihan Karang Gigi', 150000.00),
('TND-03', 'Cek Tekanan Darah',    15000.00),
('TND-04', 'Nebulizer',            75000.00);

INSERT INTO obat (kode_obat, nama_obat, harga_jual_obat, stok_obat, stok_min_obat) VALUES
('OBT-001', 'Paracetamol 500mg', 5000.00,  50, 10),
('OBT-002', 'Amoxicillin 500mg', 12000.00, 30, 10),
('OBT-003', 'Vitamin C 500mg',   8000.00,  40, 10),
('OBT-004', 'OBH Combi 100ml',   18000.00, 15, 5);

-- ---------------------------------------------------------
-- D.2: MENCATAT TRANSAKSI KUNJUNGAN, TINDAKAN & RESEP
-- ---------------------------------------------------------

INSERT INTO kunjungan (no_registrasi_kunjungan, tgl_kunjungan, id_pasien, id_dokter, keluhan_kunjungan, diagnosa_kunjungan, status_kunjungan, bayar_kunjungan) VALUES
('REG-2026-001', '2026-12-20 09:00:00', 1, 1, 'Demam dan sakit kepala 2 hari', 'Febris ringan',      'selesai', 100000.00),
('REG-2026-002', '2026-12-20 10:30:00', 2, 2, 'Gusi berdarah saat sikat gigi', 'Gingivitis',         'selesai', 200000.00),
('REG-2026-003', '2026-12-21 13:15:00', 3, 1, 'Batuk berdahak dan pilek',      'ISPA ringan',        'selesai', 65000.00),
('REG-2026-004', '2026-12-22 08:45:00', 4, 3, 'Kontrol demam anak',            NULL,                 'antri',   0.00);

INSERT INTO tindakan_kunjungan (id_kunjungan, id_tindakan, tarif_satuan_tindakan_kunjungan) VALUES
(1, 1, 50000.00),
(1, 3, 15000.00),
(2, 2, 150000.00),
(3, 1, 50000.00);

INSERT INTO resep (id_kunjungan, tgl_resep) VALUES
(1, '2026-12-20 09:20:00'),
(2, '2026-12-20 10:55:00'),
(3, '2026-12-21 13:35:00');

INSERT INTO resep_detail (id_resep, id_obat, qty_resep_detail, harga_satuan_resep_detail, aturan_pakai_resep_detail) VALUES
(1, 1, 2, 5000.00,  '3x1 sesudah makan'),
(1, 3, 1, 8000.00,  '1x1 sesudah makan'),
(2, 2, 2, 12000.00, '3x1 habiskan'),
(3, 1, 1, 5000.00,  '3x1 bila demam'),
(3, 4, 1, 18000.00, '3x1 sendok takar');

-- ---------------------------------------------------------
-- D.3: MENGURANGI STOK OBAT SESUAI RESEP
-- ---------------------------------------------------------

-- Paracetamol (OBT-001): keluar 2 (resep 1) + 1 (resep 3) = 3
UPDATE obat SET stok_obat = stok_obat - 3 WHERE kode_obat = 'OBT-001';
-- Amoxicillin (OBT-002): keluar 2 (resep 2)
UPDATE obat SET stok_obat = stok_obat - 2 WHERE kode_obat = 'OBT-002';
-- Vitamin C (OBT-003): keluar 1 (resep 1)
UPDATE obat SET stok_obat = stok_obat - 1 WHERE kode_obat = 'OBT-003';
-- OBH Combi (OBT-004): keluar 1 (resep 3)
UPDATE obat SET stok_obat = stok_obat - 1 WHERE kode_obat = 'OBT-004';