-- =========================================================
-- MODUL 7: SELECT DAN FUNGSI SKALAR - TUGAS MANDIRI (KLINIK)
-- Database: klinik_026
-- NIM: 25430026
-- Nama: Kaylani Eka Putri Damayanti
-- =========================================================

USE klinik_026;

-- ---------------------------------------------------------
-- 1. KI-01: Daftar seluruh obat yang perlu dipantau stoknya
-- Pertanyaan: Obat apa saja yang stoknya saat ini kurang dari 30 unit?
-- Harapan: Menampilkan kode, nama, stok, dan harga jual obat dengan stok < 30, urut dari stok paling sedikit.
-- ---------------------------------------------------------
SELECT kode_obat, nama_obat, stok_obat, harga_jual_obat
FROM obat
WHERE stok_obat < 30
ORDER BY stok_obat ASC;

-- ---------------------------------------------------------
-- 2. KI-02 (IN): Daftar dokter berdasarkan spesialisasi tertentu
-- Pertanyaan: Siapa saja dokter umum atau dokter gigi yang bertugas di klinik?
-- Harapan: Menampilkan data dokter yang spesialisasinya ada di dalam daftar ('Umum', 'Gigi').
-- ---------------------------------------------------------
SELECT id_dokter, nama_dokter, spesialisasi_dokter
FROM dokter
WHERE spesialisasi_dokter IN ('Umum', 'Gigi')
ORDER BY spesialisasi_dokter, nama_dokter;

-- ---------------------------------------------------------
-- 3. KI-03 (BETWEEN): Data obat pada rentang harga tertentu
-- Pertanyaan: Obat apa saja yang harga jualnya berada di kisaran Rp5.000 sampai Rp15.000?
-- Harapan: Menampilkan obat dengan harga jual antara 5000 hingga 15000.
-- ---------------------------------------------------------
SELECT kode_obat, nama_obat, harga_jual_obat, stok_obat
FROM obat
WHERE harga_jual_obat BETWEEN 5000 AND 15000
ORDER BY harga_jual_obat ASC;

-- ---------------------------------------------------------
-- 4. KI-04 (LIKE): Pencarian pasien berdasarkan pola nama
-- Pertanyaan: Siapa saja pasien yang namanya mengandung huruf 'a'?
-- Harapan: Menampilkan daftar pasien yang namanya memiliki huruf 'a'.
-- ---------------------------------------------------------
SELECT id_pasien, nama_pasien, no_hp_pasien
FROM pasien
WHERE nama_pasien LIKE '%a%'
ORDER BY nama_pasien ASC;

-- ---------------------------------------------------------
-- 5. KI-05 (IS NULL): Pasien tanpa nomor HP
-- Pertanyaan: Pasien mana saja yang belum mencantumkan nomor HP?
-- Harapan: Menampilkan baris pasien dengan kolom no_hp_pasien bernilai NULL.
-- ---------------------------------------------------------
SELECT id_pasien, nama_pasien, no_hp_pasien
FROM pasien
WHERE no_hp_pasien IS NULL;

-- ---------------------------------------------------------
-- 6. KI-06 (IS NULL): Kunjungan yang belum memiliki diagnosa
-- Pertanyaan: Kunjungan mana saja yang kolom diagnosanya masih kosong (NULL)?
-- Harapan: Menampilkan data kunjungan dengan diagnosa_kunjungan bernilai NULL.
-- ---------------------------------------------------------
SELECT id_kunjungan, id_pasien, id_dokter, tgl_kunjungan, diagnosa_kunjungan
FROM kunjungan
WHERE diagnosa_kunjungan IS NULL;

-- ---------------------------------------------------------
-- 7. KI-07 (CASE): Klasifikasi ketersediaan stok obat
-- Pertanyaan: Bagaimana status ketersediaan setiap obat (Menipis / Cukup / Banyak)?
-- Harapan: Menampilkan setiap obat beserta label status berdasarkan stok_obat.
-- ---------------------------------------------------------
SELECT kode_obat, nama_obat, stok_obat,
       CASE
           WHEN stok_obat < 20 THEN 'Menipis'
           WHEN stok_obat BETWEEN 20 AND 40 THEN 'Cukup'
           ELSE 'Banyak'
       END AS status_stok
FROM obat
ORDER BY stok_obat ASC;

-- ---------------------------------------------------------
-- 8. KI-08 (Fungsi Tanggal - DATE_FORMAT & DATEDIFF): Riwayat waktu kunjungan
-- Pertanyaan: Kapan saja tanggal kunjungan pasien dalam format Indonesia (dd-mm-YYYY) dan sudah berapa hari berlalu?
-- Harapan: Menampilkan id_kunjungan, tanggal terformat, dan selisih hari hingga hari ini (CURDATE()).
-- ---------------------------------------------------------
SELECT id_kunjungan, id_pasien,
       DATE_FORMAT(tgl_kunjungan, '%d-%m-%Y') AS tgl_kunjungan_indo,
       DATEDIFF(CURDATE(), DATE(tgl_kunjungan)) AS hari_berlalu
FROM kunjungan
ORDER BY tgl_kunjungan DESC;

-- ---------------------------------------------------------
-- 9. KI-09 (Fungsi String - UPPER & CONCAT): Format tampilan katalog obat
-- Pertanyaan: Bagaimana tampilan katalog obat dengan nama huruf kapital dan label harga Rupiah?
-- Harapan: Menampilkan kode_obat, nama_obat huruf besar, dan harga_jual_obat berformat Rp.
-- ---------------------------------------------------------
SELECT kode_obat,
       UPPER(nama_obat) AS nama_obat_kapital,
       CONCAT('Rp', FORMAT(harga_jual_obat, 0, 'id_ID')) AS harga_rupiah
FROM obat
ORDER BY kode_obat ASC;

-- ---------------------------------------------------------
-- 10. KI-10 (Fungsi String - IFNULL & CONCAT): Ringkasan kontak pasien
-- Pertanyaan: Bagaimana daftar kontak seluruh pasien dengan pengganti '-' jika nomor HP kosong?
-- Harapan: Menampilkan nama pasien digabung ID dan nomor HP (atau '-' bila NULL).
-- ---------------------------------------------------------
SELECT CONCAT(nama_pasien, ' (ID: ', id_pasien, ')') AS profil_pasien,
       IFNULL(no_hp_pasien, '-') AS kontak_hp
FROM pasien
ORDER BY id_pasien ASC;

-- ---------------------------------------------------------
-- CATATAN KI YANG BELUM DAPAT DIJAWAB DENGAN SATU TABEL:
-- - KI-11: Total biaya tindakan dan obat per kunjungan (membutuhkan JOIN antar tabel dan agregasi SUM, dibahas di Modul 9–10).
-- - KI-12: Dokter dengan jumlah pasien/kunjungan terbanyak per bulan (membutuhkan JOIN dan GROUP BY, dibahas di Modul 9–10).
-- ---------------------------------------------------------