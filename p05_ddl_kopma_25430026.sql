-- =========================================================
-- MODUL 5: IMPLEMENTASI DDL DAN SKEMA RELASIONAL KOPMA
-- =========================================================

-- 1. PILIH DATABASE
USE kopma_026;

-- 2. DROP TABEL DENGAN URUTAN TERBALIK (Agar bersih dari awal)
DROP TABLE IF EXISTS detail_penjualan;
DROP TABLE IF EXISTS penjualan;
DROP TABLE IF EXISTS barang;
DROP TABLE IF EXISTS anggota;
DROP TABLE IF EXISTS petugas;

-- 3. PEMBUATAN TABEL INDUK (PARENT TABLES)
CREATE TABLE petugas (
    kode_petugas VARCHAR(10) NOT NULL,
    nama_petugas VARCHAR(100) NOT NULL,
    PRIMARY KEY (kode_petugas)
) ENGINE=InnoDB;

CREATE TABLE anggota (
    no_anggota VARCHAR(15) NOT NULL,
    nama_anggota VARCHAR(100) NOT NULL,
    PRIMARY KEY (no_anggota)
) ENGINE=InnoDB;

CREATE TABLE barang (
    kode_barang VARCHAR(15) NOT NULL,
    nama_barang VARCHAR(100) NOT NULL,
    kategori_barang VARCHAR(50) NOT NULL,
    harga_jual_barang INT NOT NULL CHECK (harga_jual_barang >= 0),
    stok_barang INT NOT NULL DEFAULT 0 CHECK (stok_barang >= 0),
    stok_min_barang INT NOT NULL DEFAULT 0 CHECK (stok_min_barang >= 0),
    PRIMARY KEY (kode_barang)
) ENGINE=InnoDB;

-- 4. PEMBUATAN TABEL TRANSAKSI (CHILD TABLES WITH FOREIGN KEY)
CREATE TABLE penjualan (
    no_nota_penjualan VARCHAR(20) NOT NULL,
    tgl_penjualan DATETIME NOT NULL,
    kode_petugas VARCHAR(10) NOT NULL,
    no_anggota VARCHAR(15) NULL,
    bayar_penjualan INT NOT NULL CHECK (bayar_penjualan >= 0),
    PRIMARY KEY (no_nota_penjualan),
    CONSTRAINT fk_penjualan_petugas 
        FOREIGN KEY (kode_petugas) REFERENCES petugas (kode_petugas)
        ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT fk_penjualan_anggota 
        FOREIGN KEY (no_anggota) REFERENCES anggota (no_anggota)
        ON UPDATE CASCADE ON DELETE SET NULL
) ENGINE=InnoDB;

CREATE TABLE detail_penjualan (
    no_nota_penjualan VARCHAR(20) NOT NULL,
    kode_barang VARCHAR(15) NOT NULL,
    qty_detail_penjualan INT NOT NULL CHECK (qty_detail_penjualan > 0),
    harga_satuan_detail_penjualan INT NOT NULL CHECK (harga_satuan_detail_penjualan >= 0),
    PRIMARY KEY (no_nota_penjualan, kode_barang),
    CONSTRAINT fk_detail_penjualan_nota 
        FOREIGN KEY (no_nota_penjualan) REFERENCES penjualan (no_nota_penjualan)
        ON UPDATE CASCADE ON DELETE CASCADE,
    CONSTRAINT fk_detail_penjualan_barang 
        FOREIGN KEY (kode_barang) REFERENCES barang (kode_barang)
        ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB;

-- 5. PENGISIAN DATA SAMPLE UNTUK UJI D3
INSERT INTO petugas (kode_petugas, nama_petugas) VALUES 
('PTG-001', 'Ahmad'),
('PTG-002', 'Siti');

INSERT INTO barang (kode_barang, nama_barang, kategori_barang, harga_jual_barang, stok_barang) VALUES 
('ATK-001', 'Buku Tulis', 'ATK', 5000, 10),
('ATK-002', 'Pensil 2B', 'ATK', 2000, 20);