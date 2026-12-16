USE kopma_030;

-- =========================================================
-- E1: arsipkan anggota nonaktif yang mendaftar sebelum 2025
-- =========================================================

-- 1a. Siapkan kasus: Fajar (id 4) masih memiliki penjualan, sehingga TIDAK boleh ikut terhapus
INSERT INTO penjualan (no_nota_penjualan, tgl_penjualan, id_petugas, id_anggota, bayar_penjualan)
VALUES ('PJ-2609-0090', '2026-09-20 14:00:00', 2, 4, 4000);

INSERT INTO detail_penjualan (id_penjualan, id_barang, qty_detail_penjualan, harga_satuan_detail_penjualan)
SELECT p.id_penjualan, b.id_barang, 1, b.harga_jual_barang
FROM penjualan p, barang b
WHERE p.no_nota_penjualan = 'PJ-2609-0090' AND b.kode_barang = 'ATK-001';

-- 1b. Buat tabel arsip dengan struktur sama (kunci tamu tidak ikut tersalin)
DROP TABLE IF EXISTS anggota_arsip;
CREATE TABLE anggota_arsip LIKE anggota;

-- 1c. Salin anggota nonaktif sebelum 2025 yang TIDAK memiliki penjualan.
--     IS NOT NULL pada subkueri wajib: NOT IN dengan nilai NULL menghasilkan nol baris.
INSERT INTO anggota_arsip
SELECT * FROM anggota
WHERE status_anggota = 'nonaktif'
  AND tgl_daftar_anggota < '2025-01-01'
  AND id_anggota NOT IN (SELECT id_anggota FROM penjualan WHERE id_anggota IS NOT NULL);

-- 1d. Periksa isi arsip (harus hanya Eko)
SELECT id_anggota, no_anggota, nama_anggota, status_anggota, tgl_daftar_anggota FROM anggota_arsip;

-- 1e. Hapus dari tabel asal hanya yang sudah diarsipkan (kirim dalam satu kali kirim)
SET SESSION sql_safe_updates = 1;
DELETE FROM anggota
WHERE id_anggota IN (SELECT id_anggota FROM anggota_arsip);

-- 1f. Bukti: Fajar tetap ada di anggota, Eko hanya ada di arsip
SELECT id_anggota, no_anggota, nama_anggota, status_anggota FROM anggota;
SELECT COUNT(*) AS jumlah_arsip FROM anggota_arsip;

-- =========================================================
-- E2: naikkan harga makanan 5%, dibulatkan ke ratusan terdekat
-- =========================================================

-- 2a. Sebelum
SELECT kode_barang, nama_barang, harga_jual_barang FROM barang WHERE kategori_barang = 'makanan';

-- 2b. Perubahan (kirim dalam satu kali kirim bersama mode aman)
SET SESSION sql_safe_updates = 1;
UPDATE barang
SET harga_jual_barang = ROUND(harga_jual_barang * 1.05, -2)
WHERE kategori_barang = 'makanan' AND id_barang > 0;

-- 2c. Sesudah (roti 5000 menjadi 5300)
SELECT kode_barang, nama_barang, harga_jual_barang FROM barang WHERE kategori_barang = 'makanan';

-- 2d. Nota lama tetap memakai harga saat transaksi (AB-04)
SELECT id_penjualan, id_barang, harga_satuan_detail_penjualan FROM detail_penjualan;
