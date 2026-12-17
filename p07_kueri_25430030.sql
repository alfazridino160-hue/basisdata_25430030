-- p07_kueri_25430030.sql | Proyek Perpustakaan Cendekia AFR
USE perpus_030;

-- Belum bisa dijawab satu tabel (dikerjakan Modul 9-12):
-- KI-02 judul terpopuler, KI-04 total denda per bulan, KI-05 anggota teraktif

-- 1. KI-01: Peminjaman apa saja yang terjadi selama November 2026?
-- Harapan: 13 baris, mulai PJ-2611-0017
SELECT no_slip_peminjaman, tanggal_pinjam
FROM peminjaman
WHERE tanggal_pinjam BETWEEN '2026-11-01' AND '2026-11-30'
ORDER BY tanggal_pinjam;

-- 2. KI-03: Slip mana yang batas kembalinya lewat di awal Desember (dihitung per 17-12-2026)?
-- Harapan: 6 baris; belum membedakan sudah kembali atau belum
SELECT no_slip_peminjaman, tanggal_harus_kembali,
       DATEDIFF('2026-12-17', tanggal_harus_kembali) AS hari_lewat
FROM peminjaman
WHERE tanggal_harus_kembali >= '2026-12-01' AND tanggal_harus_kembali < '2026-12-17'
ORDER BY tanggal_harus_kembali;

-- 3. KI-03: Rincian mana yang bukunya belum dikembalikan?
-- Harapan: 10 baris
SELECT id_peminjaman, id_eksemplar
FROM detail_peminjaman
WHERE tanggal_kembali IS NULL
ORDER BY id_peminjaman;

-- 4. KI-03: Eksemplar mana yang sedang dipinjam?
-- Harapan: 10 baris, mulai JD-0101-01
SELECT no_eksemplar, status_eksemplar
FROM eksemplar
WHERE status_eksemplar = 'dipinjam'
ORDER BY no_eksemplar;

-- 5. KI-02 (pendukung): Judul mana yang mengandung "an"?
-- Harapan: 6 baris
SELECT CONCAT(kode_judul, ' - ', UPPER(judul_buku)) AS label
FROM judul_buku
WHERE judul_buku LIKE '%an%'
ORDER BY kode_judul;

-- 6. KI-05 (pendukung): Bagaimana keterangan hak pinjam tiap anggota?
-- Harapan: 12 baris; 10 boleh meminjam, 2 tidak
SELECT nama_anggota, jenis_anggota,
       CASE status_aktif WHEN 'aktif' THEN 'Boleh meminjam'
            ELSE 'Tidak boleh meminjam' END AS keterangan
FROM anggota
ORDER BY nama_anggota;

-- 7. KI-05 (pendukung): Siapa anggota berjenis dosen?
-- Harapan: 2 baris: Hesti Kusumawati, Tiara Maheswari
SELECT no_anggota, nama_anggota
FROM anggota
WHERE jenis_anggota IN ('dosen')
ORDER BY nama_anggota;

-- 8. KI-04 (pendukung): Denda mana yang belum lunas?
-- Harapan: 3 baris: DN-0005, DN-0010, DN-0011
SELECT no_kuitansi_denda, status_bayar_denda
FROM denda
WHERE status_bayar_denda IN ('belum')
ORDER BY no_kuitansi_denda;

-- 9. KI-02 (pendukung): Kategori koleksi apa saja yang ada?
-- Harapan: 2 baris: fiksi, nonfiksi
SELECT DISTINCT kategori_buku
FROM judul_buku
ORDER BY kategori_buku;

-- 10. KI-01: Lima peminjaman terbaru?
-- Harapan: 5 baris: PJ-2612-0040 sampai PJ-2612-0036
SELECT no_slip_peminjaman,
       DATE_FORMAT(tanggal_pinjam, '%d-%m-%Y') AS tanggal
FROM peminjaman
ORDER BY tanggal_pinjam DESC, no_slip_peminjaman DESC
LIMIT 5;
