-- p06_data_kopma_25430030.sql
-- Data sampel Kopma (Modul 6). Jalankan SETELAH p05_ddl_kopma_25430030.sql,
-- pada basis data yang baru dibuat ulang (AUTO_INCREMENT mulai dari 1).
-- Urutan pengisian: induk dahulu, anak kemudian.

USE kopma_030;

-- 1. Data induk

INSERT INTO petugas (kode_petugas, nama_petugas, peran_petugas) VALUES
  ('K01', 'Dimas', 'kasir'),
  ('K02', 'Sari', 'kasir'),
  ('K03', 'Rina', 'kasir'),
  ('G01', 'Joko', 'gudang'),
  ('P01', 'Ketua Kopma', 'ketua');

INSERT INTO barang (kode_barang, nama_barang, kategori_barang,
                    harga_jual_barang, stok_barang, stok_min_barang) VALUES
  ('ATK-001', 'Pulpen Gel 0.5',   'ATK',     4000, 120, 20),
  ('ATK-002', 'Buku Tulis 58',    'ATK',     6500,  80, 20),
  ('MNM-001', 'Air Mineral 600',  'minuman', 4000,  48, 24),
  ('MKN-001', 'Roti Cokelat',     'makanan', 5000,   6, 10);

INSERT INTO anggota (no_anggota, nim_anggota, nama_anggota, prodi_anggota,
                     no_hp_anggota, status_anggota, tgl_daftar_anggota) VALUES
  ('A-0457', '2301010457', 'Budi Santoso',  'Informatika',      '081234560457', 'aktif',    '2025-03-10'),
  ('A-0458', '2301010458', 'Citra Lestari', 'Sistem Informasi', '081234560458', 'aktif',    '2025-08-21'),
  ('A-0102', '2201010102', 'Eko Prasetyo',  'Informatika',      NULL,           'nonaktif', '2024-02-14'),
  ('A-0103', '2201010103', 'Fajar Nugroho', 'Sistem Informasi', '081234560103', 'nonaktif', '2024-06-05');

INSERT INTO pemasok (nama_pemasok, telepon_pemasok, alamat_pemasok) VALUES
  ('CV Maju Alat Tulis', '0711-555010', 'Jl. Merdeka No. 10'),
  ('UD Sumber Pangan',   '0711-555020', 'Jl. Sudirman No. 5');

-- 2. Nota contoh dari Modul 2: PJ-2609-0142 (id_penjualan = 1)
--    Anggota A-0457 (id_anggota = 1), kasir Rina (id_petugas = 3)

INSERT INTO penjualan (no_nota_penjualan, tgl_penjualan, id_petugas, id_anggota, bayar_penjualan)
VALUES ('PJ-2609-0142', '2026-09-24 10:15:00', 3, 1, 30000);

-- Harga satuan disalin dari harga jual barang saat transaksi (AB-04),
-- memakai kode alami agar tidak menebak nilai id.
INSERT INTO detail_penjualan (id_penjualan, id_barang, qty_detail_penjualan, harga_satuan_detail_penjualan)
SELECT 1, id_barang, 3, harga_jual_barang FROM barang WHERE kode_barang = 'ATK-001';

INSERT INTO detail_penjualan (id_penjualan, id_barang, qty_detail_penjualan, harga_satuan_detail_penjualan)
SELECT 1, id_barang, 2, harga_jual_barang FROM barang WHERE kode_barang = 'ATK-002';

INSERT INTO detail_penjualan (id_penjualan, id_barang, qty_detail_penjualan, harga_satuan_detail_penjualan)
SELECT 1, id_barang, 1, harga_jual_barang FROM barang WHERE kode_barang = 'MNM-001';

-- Kurangi stok sesuai qty (syarat memakai kolom kunci)
UPDATE barang SET stok_barang = stok_barang - 3 WHERE kode_barang = 'ATK-001';
UPDATE barang SET stok_barang = stok_barang - 2 WHERE kode_barang = 'ATK-002';
UPDATE barang SET stok_barang = stok_barang - 1 WHERE kode_barang = 'MNM-001';

-- 3. Nota uji kedua (id_penjualan = 2): akan dihapus pada langkah D.3 untuk
--    membuktikan ON DELETE CASCADE. Stok sengaja tidak dikurangi.
INSERT INTO penjualan (no_nota_penjualan, tgl_penjualan, id_petugas, id_anggota, bayar_penjualan)
VALUES ('PJ-2609-0143', '2026-09-24 11:00:00', 1, NULL, 5000);

INSERT INTO detail_penjualan (id_penjualan, id_barang, qty_detail_penjualan, harga_satuan_detail_penjualan)
SELECT 2, id_barang, 1, harga_jual_barang FROM barang WHERE kode_barang = 'MKN-001';

-- 4. Pemeriksaan hasil
SELECT 'petugas' AS tabel, COUNT(*) AS jumlah_baris FROM petugas
UNION ALL SELECT 'barang', COUNT(*) FROM barang
UNION ALL SELECT 'anggota', COUNT(*) FROM anggota
UNION ALL SELECT 'pemasok', COUNT(*) FROM pemasok
UNION ALL SELECT 'penjualan', COUNT(*) FROM penjualan
UNION ALL SELECT 'detail_penjualan', COUNT(*) FROM detail_penjualan;

SELECT kode_barang, nama_barang, stok_barang FROM barang;
