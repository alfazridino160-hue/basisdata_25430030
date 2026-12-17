-- Data proyek Perpustakaan Cendekia AFR (NIM 25430030)
USE perpus_030;
SET SESSION sql_safe_updates = 0;

-- Kosongkan dari anak ke induk agar skrip bisa diulang
DELETE FROM denda;
DELETE FROM detail_peminjaman;
DELETE FROM peminjaman;
DELETE FROM eksemplar;
DELETE FROM judul_buku;
DELETE FROM anggota;
DELETE FROM petugas;

START TRANSACTION;

INSERT INTO petugas (id_petugas, kode_petugas, nama_petugas) VALUES
  (1, 'P-01', 'Sekar Wulandari'),
  (2, 'P-02', 'Bagas Pranoto'),
  (3, 'P-03', 'Nirmala Hapsari'),
  (4, 'P-04', 'Wisnu Adiprana'),
  (5, 'P-05', 'Kinanti Rahayu');

INSERT INTO anggota (id_anggota, no_anggota, nama_anggota, jenis_anggota, no_hp_anggota, status_aktif) VALUES
  (1, '1001', 'Alya Kirana', 'mahasiswa', '08120000001', 'aktif'),
  (2, '1002', 'Damar Wicaksono', 'mahasiswa', '08120000002', 'aktif'),
  (3, '1003', 'Laras Ayuningtyas', 'mahasiswa', '08120000003', 'aktif'),
  (4, '1004', 'Fikri Ramadhan', 'mahasiswa', '08120000004', 'aktif'),
  (5, '1005', 'Tiara Maheswari', 'dosen', '08120000005', 'aktif'),
  (6, '1006', 'Galih Saputro', 'mahasiswa', '08120000006', 'aktif'),
  (7, '1007', 'Mega Puspitasari', 'mahasiswa', '08120000007', 'aktif'),
  (8, '1008', 'Raka Aditama', 'mahasiswa', '08120000008', 'aktif'),
  (9, '1009', 'Hesti Kusumawati', 'dosen', '08120000009', 'aktif'),
  (10, '1010', 'Yoga Firmansyah', 'mahasiswa', '08120000010', 'aktif'),
  (11, '1011', 'Ratri Anindita', 'mahasiswa', '08120000011', 'nonaktif'),
  (12, '1012', 'Surya Nugraha', 'mahasiswa', '08120000012', 'nonaktif');

INSERT INTO judul_buku (id_judul, kode_judul, judul_buku, pengarang, penerbit, kategori_buku) VALUES
  (1, 'JD-0101', 'Senja di Lereng Lawu', 'R. Prameswari', 'Pustaka Cendekia', 'fiksi'),
  (2, 'JD-0102', 'Peta yang Hilang', 'A. Danuarta', 'Lumbung Aksara', 'fiksi'),
  (3, 'JD-0103', 'Hujan Bulan Kesembilan', 'S. Kinanti', 'Pustaka Cendekia', 'fiksi'),
  (4, 'JD-0104', 'Lentera Kampung Nelayan', 'B. Hartanto', 'Lumbung Aksara', 'fiksi'),
  (5, 'JD-0105', 'Surat dari Stasiun Tua', 'L. Maharani', 'Pustaka Cendekia', 'fiksi'),
  (6, 'JD-0106', 'Dasar Merancang Data', 'R. Prameswari', 'Lumbung Aksara', 'nonfiksi'),
  (7, 'JD-0107', 'Berkebun di Lahan Sempit', 'A. Danuarta', 'Pustaka Cendekia', 'nonfiksi'),
  (8, 'JD-0108', 'Catatan Arsip Desa', 'S. Kinanti', 'Lumbung Aksara', 'nonfiksi'),
  (9, 'JD-0109', 'Logika untuk Pemula', 'B. Hartanto', 'Pustaka Cendekia', 'nonfiksi'),
  (10, 'JD-0110', 'Mengelola Koperasi Kecil', 'L. Maharani', 'Lumbung Aksara', 'nonfiksi');

INSERT INTO eksemplar (id_eksemplar, id_judul, no_eksemplar, kondisi_eksemplar, status_eksemplar) VALUES
  (1, 1, 'JD-0101-01', 'baik', 'dipinjam'),
  (2, 1, 'JD-0101-02', 'baik', 'tersedia'),
  (3, 1, 'JD-0101-03', 'baik', 'dipinjam'),
  (4, 2, 'JD-0102-01', 'baik', 'dipinjam'),
  (5, 2, 'JD-0102-02', 'baik', 'dipinjam'),
  (6, 2, 'JD-0102-03', 'baik', 'dipinjam'),
  (7, 3, 'JD-0103-01', 'baik', 'dipinjam'),
  (8, 3, 'JD-0103-02', 'baik', 'tersedia'),
  (9, 3, 'JD-0103-03', 'baik', 'dipinjam'),
  (10, 4, 'JD-0104-01', 'baik', 'tersedia'),
  (11, 4, 'JD-0104-02', 'baik', 'tersedia'),
  (12, 4, 'JD-0104-03', 'baik', 'tersedia'),
  (13, 5, 'JD-0105-01', 'baik', 'dipinjam'),
  (14, 5, 'JD-0105-02', 'baik', 'dipinjam'),
  (15, 5, 'JD-0105-03', 'baik', 'tersedia'),
  (16, 6, 'JD-0106-01', 'baik', 'tersedia'),
  (17, 6, 'JD-0106-02', 'baik', 'tersedia'),
  (18, 6, 'JD-0106-03', 'baik', 'tersedia'),
  (19, 7, 'JD-0107-01', 'baik', 'tersedia'),
  (20, 7, 'JD-0107-02', 'baik', 'tersedia'),
  (21, 7, 'JD-0107-03', 'baik', 'tersedia'),
  (22, 8, 'JD-0108-01', 'baik', 'tersedia'),
  (23, 8, 'JD-0108-02', 'baik', 'tersedia'),
  (24, 8, 'JD-0108-03', 'baik', 'tersedia'),
  (25, 9, 'JD-0109-01', 'baik', 'tersedia'),
  (26, 9, 'JD-0109-02', 'baik', 'tersedia'),
  (27, 9, 'JD-0109-03', 'baik', 'dipinjam'),
  (28, 10, 'JD-0110-01', 'baik', 'tersedia'),
  (29, 10, 'JD-0110-02', 'baik', 'tersedia'),
  (30, 10, 'JD-0110-03', 'baik', 'tersedia');

INSERT INTO peminjaman (id_peminjaman, no_slip_peminjaman, tanggal_pinjam, tanggal_harus_kembali, id_anggota, id_petugas) VALUES
  (1, 'PJ-2610-0001', '2026-10-01', '2026-10-08', 9, 2),
  (2, 'PJ-2610-0002', '2026-10-08', '2026-10-15', 5, 3),
  (3, 'PJ-2610-0003', '2026-10-09', '2026-10-16', 3, 1),
  (4, 'PJ-2610-0004', '2026-10-12', '2026-10-19', 3, 2),
  (5, 'PJ-2610-0005', '2026-10-13', '2026-10-20', 8, 3),
  (6, 'PJ-2610-0006', '2026-10-13', '2026-10-20', 9, 3),
  (7, 'PJ-2610-0007', '2026-10-14', '2026-10-21', 6, 1),
  (8, 'PJ-2610-0008', '2026-10-19', '2026-10-26', 10, 1),
  (9, 'PJ-2610-0009', '2026-10-20', '2026-10-27', 2, 3),
  (10, 'PJ-2610-0010', '2026-10-20', '2026-10-27', 3, 3),
  (11, 'PJ-2610-0011', '2026-10-23', '2026-10-30', 1, 3),
  (12, 'PJ-2610-0012', '2026-10-26', '2026-11-02', 9, 3),
  (13, 'PJ-2610-0013', '2026-10-26', '2026-11-02', 4, 3),
  (14, 'PJ-2610-0014', '2026-10-26', '2026-11-02', 8, 3),
  (15, 'PJ-2610-0015', '2026-10-27', '2026-11-03', 8, 3),
  (16, 'PJ-2610-0016', '2026-10-30', '2026-11-06', 1, 3),
  (17, 'PJ-2611-0017', '2026-11-01', '2026-11-08', 4, 3),
  (18, 'PJ-2611-0018', '2026-11-01', '2026-11-08', 7, 1),
  (19, 'PJ-2611-0019', '2026-11-02', '2026-11-09', 6, 2),
  (20, 'PJ-2611-0020', '2026-11-05', '2026-11-12', 10, 2),
  (21, 'PJ-2611-0021', '2026-11-11', '2026-11-18', 4, 1),
  (22, 'PJ-2611-0022', '2026-11-13', '2026-11-20', 3, 3),
  (23, 'PJ-2611-0023', '2026-11-15', '2026-11-22', 1, 1),
  (24, 'PJ-2611-0024', '2026-11-17', '2026-11-24', 2, 3),
  (25, 'PJ-2611-0025', '2026-11-18', '2026-11-25', 3, 3),
  (26, 'PJ-2611-0026', '2026-11-19', '2026-11-26', 2, 3),
  (27, 'PJ-2611-0027', '2026-11-24', '2026-12-01', 6, 2),
  (28, 'PJ-2611-0028', '2026-11-26', '2026-12-03', 10, 2),
  (29, 'PJ-2611-0029', '2026-11-28', '2026-12-05', 1, 2),
  (30, 'PJ-2612-0030', '2026-12-02', '2026-12-09', 7, 3),
  (31, 'PJ-2612-0031', '2026-12-07', '2026-12-14', 10, 2),
  (32, 'PJ-2612-0032', '2026-12-09', '2026-12-16', 1, 2),
  (33, 'PJ-2612-0033', '2026-12-10', '2026-12-17', 1, 2),
  (34, 'PJ-2612-0034', '2026-12-11', '2026-12-18', 6, 1),
  (35, 'PJ-2612-0035', '2026-12-11', '2026-12-18', 5, 1),
  (36, 'PJ-2612-0036', '2026-12-12', '2026-12-19', 9, 3),
  (37, 'PJ-2612-0037', '2026-12-14', '2026-12-21', 2, 1),
  (38, 'PJ-2612-0038', '2026-12-15', '2026-12-22', 9, 2),
  (39, 'PJ-2612-0039', '2026-12-15', '2026-12-22', 3, 1),
  (40, 'PJ-2612-0040', '2026-12-15', '2026-12-22', 3, 1);

INSERT INTO detail_peminjaman (id_peminjaman, id_eksemplar, tanggal_kembali) VALUES
  (1, 23, '2026-10-05'),
  (1, 14, '2026-10-08'),
  (1, 12, '2026-10-10'),
  (2, 22, '2026-10-13'),
  (3, 9, '2026-10-14'),
  (3, 19, '2026-10-18'),
  (4, 18, '2026-10-21'),
  (4, 5, '2026-10-18'),
  (5, 16, '2026-10-20'),
  (5, 21, '2026-10-16'),
  (6, 25, '2026-10-16'),
  (7, 2, '2026-10-18'),
  (7, 11, '2026-10-19'),
  (8, 9, '2026-10-29'),
  (9, 1, '2026-10-23'),
  (9, 28, '2026-10-25'),
  (10, 27, '2026-10-24'),
  (11, 18, '2026-10-30'),
  (12, 27, '2026-11-04'),
  (13, 6, '2026-10-31'),
  (13, 13, '2026-10-30'),
  (13, 15, '2026-11-02'),
  (14, 16, '2026-11-02'),
  (15, 8, '2026-11-03'),
  (15, 2, '2026-11-03'),
  (16, 25, '2026-11-09'),
  (16, 28, '2026-11-02'),
  (16, 5, '2026-11-04'),
  (17, 30, '2026-11-06'),
  (17, 21, '2026-11-11'),
  (17, 29, '2026-11-08'),
  (18, 13, '2026-11-07'),
  (18, 14, '2026-11-05'),
  (19, 24, '2026-11-12'),
  (19, 20, '2026-11-11'),
  (20, 18, '2026-11-12'),
  (20, 12, '2026-11-10'),
  (21, 3, '2026-11-21'),
  (21, 12, '2026-11-18'),
  (22, 17, '2026-11-19'),
  (22, 20, '2026-11-20'),
  (23, 8, '2026-11-22'),
  (23, 22, '2026-11-22'),
  (24, 5, '2026-11-24'),
  (25, 9, '2026-11-25'),
  (26, 18, '2026-11-29'),
  (27, 17, '2026-11-27'),
  (27, 4, '2026-11-27'),
  (28, 27, '2026-12-03'),
  (28, 23, '2026-12-01'),
  (29, 5, '2026-12-01'),
  (30, 8, '2026-12-06'),
  (30, 29, '2026-12-05'),
  (31, 9, NULL),
  (31, 4, '2026-12-12'),
  (32, 5, NULL),
  (33, 27, NULL),
  (34, 21, '2026-12-14'),
  (34, 23, '2026-12-14'),
  (35, 6, NULL),
  (35, 22, '2026-12-14'),
  (36, 13, NULL),
  (36, 8, '2026-12-15'),
  (37, 3, NULL),
  (38, 4, NULL),
  (39, 1, NULL),
  (39, 14, NULL),
  (40, 7, NULL);

INSERT INTO denda (id_denda, id_peminjaman, id_eksemplar, no_kuitansi_denda, status_bayar_denda) VALUES
  (1, 1, 12, 'DN-0001', 'lunas'),
  (2, 3, 19, 'DN-0002', 'lunas'),
  (3, 4, 18, 'DN-0003', 'lunas'),
  (4, 8, 9, 'DN-0004', 'lunas'),
  (5, 12, 27, 'DN-0005', 'belum'),
  (6, 16, 25, 'DN-0006', 'lunas'),
  (7, 17, 21, 'DN-0007', 'lunas'),
  (8, 19, 24, 'DN-0008', 'lunas'),
  (9, 19, 20, 'DN-0009', 'lunas'),
  (10, 21, 3, 'DN-0010', 'belum'),
  (11, 26, 18, 'DN-0011', 'belum');

COMMIT;

-- Jumlah baris tiap tabel
SELECT 'petugas' AS tabel, COUNT(*) AS jumlah FROM petugas
UNION ALL
SELECT 'anggota' AS tabel, COUNT(*) AS jumlah FROM anggota
UNION ALL
SELECT 'judul_buku' AS tabel, COUNT(*) AS jumlah FROM judul_buku
UNION ALL
SELECT 'eksemplar' AS tabel, COUNT(*) AS jumlah FROM eksemplar
UNION ALL
SELECT 'peminjaman' AS tabel, COUNT(*) AS jumlah FROM peminjaman
UNION ALL
SELECT 'detail_peminjaman' AS tabel, COUNT(*) AS jumlah FROM detail_peminjaman
UNION ALL
SELECT 'denda' AS tabel, COUNT(*) AS jumlah FROM denda;
