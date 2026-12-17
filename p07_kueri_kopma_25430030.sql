-- p07_kueri_kopma_25430030.sql | Modul 7
-- Data: DDL Modul 5 + data Modul 6 yang baru dimuat ulang
USE kopma_030;

-- D.1 KI-03: barang yang perlu dipesan ulang
-- Harapan: hanya MKN-001, kurang 4
SELECT kode_barang, nama_barang, stok_barang, stok_min_barang,
       stok_min_barang - stok_barang AS kurang
FROM barang
WHERE stok_barang < stok_min_barang
ORDER BY kurang DESC;

-- D.1 Barang ATK atau minuman. Harapan: ATK-001, ATK-002, MNM-001
SELECT kode_barang, nama_barang, kategori_barang
FROM barang
WHERE kategori_barang IN ('ATK', 'minuman')
ORDER BY kode_barang;

-- D.1 Nota pada 1-30 September 2026. Harapan: memuat PJ-2609-0142
SELECT no_nota_penjualan, tgl_penjualan, bayar_penjualan
FROM penjualan
WHERE tgl_penjualan BETWEEN '2026-09-01 00:00:00' AND '2026-09-30 23:59:59'
ORDER BY tgl_penjualan;

-- D.1 Anggota tanpa nomor HP
SELECT no_anggota, nama_anggota FROM anggota WHERE no_hp_anggota IS NULL;

-- D.2 Label anggota yang namanya mengandung huruf a
SELECT CONCAT(nama_anggota, ' (', no_anggota, ')') AS anggota,
       DATE_FORMAT(tgl_daftar_anggota, '%d-%m-%Y') AS tgl_daftar,
       IFNULL(no_hp_anggota, '-') AS hp,
       CASE status_anggota WHEN 'aktif' THEN 'Diskon 5%'
            ELSE 'Tanpa diskon' END AS keterangan
FROM anggota
WHERE nama_anggota LIKE '%a%'
ORDER BY tgl_daftar_anggota DESC
LIMIT 5;

-- D.3 Lama keanggotaan: baru (< 180 hari) atau lama
SELECT nama_anggota,
       DATEDIFF(CURDATE(), tgl_daftar_anggota) AS lama_hari,
       IF(DATEDIFF(CURDATE(), tgl_daftar_anggota) < 180, 'baru', 'lama') AS kategori
FROM anggota
ORDER BY lama_hari;

-- D.3 Subtotal nota PJ-2609-0142 (id_penjualan = 1)
-- Harapan: 3 baris: 12000, 13000, 4000 (jumlah manual 29000)
SELECT id_barang, qty_detail_penjualan, harga_satuan_detail_penjualan,
       qty_detail_penjualan * harga_satuan_detail_penjualan AS subtotal
FROM detail_penjualan
WHERE id_penjualan = 1;

-- E1 Nama huruf kapital dan harga berformat Rupiah
SELECT UPPER(nama_barang) AS nama,
       CONCAT('Rp', FORMAT(harga_jual_barang, 0, 'id_ID')) AS harga
FROM barang;

-- E2 SALAH secara semantik: maksudnya ATK/minuman yang stoknya < 50,
-- tetapi AND dikerjakan lebih dulu. Harapan: 3 baris
SELECT kode_barang, kategori_barang, stok_barang FROM barang
WHERE kategori_barang = 'ATK' OR kategori_barang = 'minuman' AND stok_barang < 50;

-- E2 Perbaikan. Harapan: hanya MNM-001
SELECT kode_barang, kategori_barang, stok_barang FROM barang
WHERE (kategori_barang = 'ATK' OR kategori_barang = 'minuman') AND stok_barang < 50;
