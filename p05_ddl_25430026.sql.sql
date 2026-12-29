-- CREATE DATABASE klinik_026;
-- USE klinik_026;

SET FOREIGN_KEY_CHECKS = 0;

-- 1. Tabel Master Pasien
CREATE TABLE pasien (
    id_pasien INT NOT NULL AUTO_INCREMENT,
    no_rm_pasien CHAR(8) NOT NULL,
    nik_pasien CHAR(16) NOT NULL,
    nama_pasien VARCHAR(100) NOT NULL,
    tgl_lahir_pasien DATE NOT NULL,
    jenis_kelamin_pasien ENUM('L', 'P') NOT NULL,
    no_hp_pasien VARCHAR(15) NULL,
    alamat_pasien VARCHAR(200) NULL,
    PRIMARY KEY (id_pasien),
    CONSTRAINT uq_pasien_norm UNIQUE (no_rm_pasien),
    CONSTRAINT uq_pasien_nik UNIQUE (nik_pasien)
) ENGINE=InnoDB;

-- 2. Tabel Master Dokter
CREATE TABLE dokter (
    id_dokter SMALLINT NOT NULL AUTO_INCREMENT,
    kode_dokter CHAR(4) NOT NULL,
    nama_dokter VARCHAR(100) NOT NULL,
    spesialisasi_dokter VARCHAR(50) NOT NULL DEFAULT 'Umum',
    no_sip_dokter VARCHAR(30) NOT NULL,
    PRIMARY KEY (id_dokter),
    CONSTRAINT uq_dokter_kode UNIQUE (kode_dokter),
    CONSTRAINT uq_dokter_sip UNIQUE (no_sip_dokter)
) ENGINE=InnoDB;

-- 3. Tabel Master Tindakan
CREATE TABLE tindakan (
    id_tindakan INT NOT NULL AUTO_INCREMENT,
    kode_tindakan VARCHAR(10) NOT NULL,
    nama_tindakan VARCHAR(100) NOT NULL,
    tarif_tindakan DECIMAL(12,2) NOT NULL,
    PRIMARY KEY (id_tindakan),
    CONSTRAINT uq_tindakan_kode UNIQUE (kode_tindakan),
    CONSTRAINT ck_tindakan_tarif CHECK (tarif_tindakan >= 0)
) ENGINE=InnoDB;

-- 4. Tabel Master Obat
CREATE TABLE obat (
    id_obat INT NOT NULL AUTO_INCREMENT,
    kode_obat VARCHAR(10) NOT NULL,
    nama_obat VARCHAR(100) NOT NULL,
    harga_jual_obat DECIMAL(12,2) NOT NULL,
    stok_obat INT NOT NULL DEFAULT 0,
    stok_min_obat INT NOT NULL DEFAULT 10,
    PRIMARY KEY (id_obat),
    CONSTRAINT uq_obat_kode UNIQUE (kode_obat),
    CONSTRAINT ck_obat_stok CHECK (stok_obat >= 0),
    CONSTRAINT ck_obat_harga CHECK (harga_jual_obat >= 0)
) ENGINE=InnoDB;

-- 5. Tabel Transaksi Kunjungan
CREATE TABLE kunjungan (
    id_kunjungan INT NOT NULL AUTO_INCREMENT,
    no_registrasi_kunjungan CHAR(12) NOT NULL,
    tgl_kunjungan DATETIME NOT NULL,
    id_pasien INT NOT NULL,
    id_dokter SMALLINT NOT NULL,
    keluhan_kunjungan TEXT NOT NULL,
    diagnosa_kunjungan TEXT NULL,
    status_kunjungan ENUM('antri', 'diperiksa', 'selesai', 'batal') NOT NULL DEFAULT 'antri',
    bayar_kunjungan DECIMAL(12,2) NOT NULL DEFAULT 0.00,
    PRIMARY KEY (id_kunjungan),
    CONSTRAINT uq_kunjungan_noreg UNIQUE (no_registrasi_kunjungan),
    CONSTRAINT fk_kunjungan_pasien FOREIGN KEY (id_pasien) REFERENCES pasien (id_pasien),
    CONSTRAINT fk_kunjungan_dokter FOREIGN KEY (id_dokter) REFERENCES dokter (id_dokter)
) ENGINE=InnoDB;

-- 6. Tabel Detail Tindakan Kunjungan
CREATE TABLE tindakan_kunjungan (
    id_kunjungan INT NOT NULL,
    id_tindakan INT NOT NULL,
    tarif_satuan_tindakan_kunjungan DECIMAL(12,2) NOT NULL,
    PRIMARY KEY (id_kunjungan, id_tindakan),
    CONSTRAINT fk_tkunj_kunjungan FOREIGN KEY (id_kunjungan) REFERENCES kunjungan (id_kunjungan) ON DELETE CASCADE,
    CONSTRAINT fk_tkunj_tindakan FOREIGN KEY (id_tindakan) REFERENCES tindakan (id_tindakan),
    CONSTRAINT ck_tkunj_tarif CHECK (tarif_satuan_tindakan_kunjungan >= 0)
) ENGINE=InnoDB;

-- 7. Tabel Header Resep
CREATE TABLE resep (
    id_resep INT NOT NULL AUTO_INCREMENT,
    id_kunjungan INT NOT NULL,
    tgl_resep DATETIME NOT NULL,
    PRIMARY KEY (id_resep),
    CONSTRAINT uq_resep_kunjungan UNIQUE (id_kunjungan),
    CONSTRAINT fk_resep_kunjungan FOREIGN KEY (id_kunjungan) REFERENCES kunjungan (id_kunjungan) ON DELETE CASCADE
) ENGINE=InnoDB;

-- 8. Tabel Detail Resep
CREATE TABLE resep_detail (
    id_resep INT NOT NULL,
    id_obat INT NOT NULL,
    qty_resep_detail SMALLINT NOT NULL,
    harga_satuan_resep_detail DECIMAL(12,2) NOT NULL,
    aturan_pakai_resep_detail VARCHAR(100) NOT NULL,
    PRIMARY KEY (id_resep, id_obat),
    CONSTRAINT fk_rdetail_resep FOREIGN KEY (id_resep) REFERENCES resep (id_resep) ON DELETE CASCADE,
    CONSTRAINT fk_rdetail_obat FOREIGN KEY (id_obat) REFERENCES obat (id_obat),
    CONSTRAINT ck_rdetail_qty CHECK (qty_resep_detail > 0)
) ENGINE=InnoDB;

SET FOREIGN_KEY_CHECKS = 1;
