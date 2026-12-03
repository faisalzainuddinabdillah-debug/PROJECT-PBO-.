-- SmartPark — seed dari data/*.csv (dibuat oleh tools/build-database.mjs)

INSERT INTO slot (kode, zona, jenis, status) VALUES ('A-01', 'A', 'MOTOR', 'KOSONG');
INSERT INTO slot (kode, zona, jenis, status) VALUES ('A-02', 'A', 'MOTOR', 'KOSONG');
INSERT INTO slot (kode, zona, jenis, status) VALUES ('A-03', 'A', 'MOTOR', 'KOSONG');
INSERT INTO slot (kode, zona, jenis, status) VALUES ('A-04', 'A', 'MOTOR', 'KOSONG');
INSERT INTO slot (kode, zona, jenis, status) VALUES ('A-05', 'A', 'MOTOR', 'KOSONG');
INSERT INTO slot (kode, zona, jenis, status) VALUES ('A-06', 'A', 'MOTOR', 'KOSONG');
INSERT INTO slot (kode, zona, jenis, status) VALUES ('A-07', 'A', 'MOTOR', 'KOSONG');
INSERT INTO slot (kode, zona, jenis, status) VALUES ('A-08', 'A', 'MOTOR', 'KOSONG');
INSERT INTO slot (kode, zona, jenis, status) VALUES ('A-09', 'A', 'MOTOR', 'KOSONG');
INSERT INTO slot (kode, zona, jenis, status) VALUES ('A-10', 'A', 'MOTOR', 'KOSONG');
INSERT INTO slot (kode, zona, jenis, status) VALUES ('A-11', 'A', 'MOTOR', 'KOSONG');
INSERT INTO slot (kode, zona, jenis, status) VALUES ('A-12', 'A', 'MOTOR', 'KOSONG');
INSERT INTO slot (kode, zona, jenis, status) VALUES ('A-13', 'A', 'MOTOR', 'KOSONG');
INSERT INTO slot (kode, zona, jenis, status) VALUES ('A-14', 'A', 'MOTOR', 'KOSONG');
INSERT INTO slot (kode, zona, jenis, status) VALUES ('A-15', 'A', 'MOTOR', 'KOSONG');
INSERT INTO slot (kode, zona, jenis, status) VALUES ('A-16', 'A', 'MOTOR', 'KOSONG');
INSERT INTO slot (kode, zona, jenis, status) VALUES ('A-17', 'A', 'MOTOR', 'KOSONG');
INSERT INTO slot (kode, zona, jenis, status) VALUES ('A-18', 'A', 'MOTOR', 'KOSONG');
INSERT INTO slot (kode, zona, jenis, status) VALUES ('A-19', 'A', 'MOTOR', 'KOSONG');
INSERT INTO slot (kode, zona, jenis, status) VALUES ('A-20', 'A', 'MOTOR', 'KOSONG');
INSERT INTO slot (kode, zona, jenis, status) VALUES ('B-01', 'B', 'MOBIL', 'KOSONG');
INSERT INTO slot (kode, zona, jenis, status) VALUES ('B-02', 'B', 'MOBIL', 'KOSONG');
INSERT INTO slot (kode, zona, jenis, status) VALUES ('B-03', 'B', 'MOBIL', 'KOSONG');
INSERT INTO slot (kode, zona, jenis, status) VALUES ('B-04', 'B', 'MOBIL', 'KOSONG');
INSERT INTO slot (kode, zona, jenis, status) VALUES ('B-05', 'B', 'MOBIL', 'KOSONG');
INSERT INTO slot (kode, zona, jenis, status) VALUES ('B-06', 'B', 'MOBIL', 'KOSONG');
INSERT INTO slot (kode, zona, jenis, status) VALUES ('B-07', 'B', 'MOBIL', 'KOSONG');
INSERT INTO slot (kode, zona, jenis, status) VALUES ('B-08', 'B', 'MOBIL', 'KOSONG');
INSERT INTO slot (kode, zona, jenis, status) VALUES ('B-09', 'B', 'MOBIL', 'KOSONG');
INSERT INTO slot (kode, zona, jenis, status) VALUES ('B-10', 'B', 'MOBIL', 'KOSONG');
INSERT INTO slot (kode, zona, jenis, status) VALUES ('B-11', 'B', 'MOBIL', 'KOSONG');
INSERT INTO slot (kode, zona, jenis, status) VALUES ('B-12', 'B', 'MOBIL', 'KOSONG');
INSERT INTO slot (kode, zona, jenis, status) VALUES ('B-13', 'B', 'MOBIL', 'KOSONG');
INSERT INTO slot (kode, zona, jenis, status) VALUES ('B-14', 'B', 'MOBIL', 'KOSONG');
INSERT INTO slot (kode, zona, jenis, status) VALUES ('B-15', 'B', 'MOBIL', 'KOSONG');

INSERT INTO pengguna (username, password_hash, nama, role) VALUES ('admin', '240be518fabd2724ddb6f04eeb1da5967448d7e831c08c8fa822809f74c720a9', 'Administrator', 'ADMIN');
INSERT INTO pengguna (username, password_hash, nama, role) VALUES ('kia', '2dad904f71aa0dcf6ea1addaa084a5865ffe448e4d3f900668e1cc7e7b6153d7', 'Kia Maulana Dwi Putra', 'PETUGAS');
INSERT INTO pengguna (username, password_hash, nama, role) VALUES ('faishal', '2dad904f71aa0dcf6ea1addaa084a5865ffe448e4d3f900668e1cc7e7b6153d7', 'Faishal Jaenudin Abdilah', 'PETUGAS');
INSERT INTO pengguna (username, password_hash, nama, role) VALUES ('andre', '2dad904f71aa0dcf6ea1addaa084a5865ffe448e4d3f900668e1cc7e7b6153d7', 'Andre Manika', 'PETUGAS');

INSERT INTO tiket (id, plat, plat_kunci, jenis, pemilik, kode_slot, waktu_masuk, waktu_keluar, tarif, status, metode) VALUES ('T-20261130-0001', 'B1234XY', 'B1234XY', 'MOTOR', 'Budi Santoso', 'A-01', '2026-11-30T12:44:35.436863200', '2026-11-30T13:30:26.845', 2000, 'SELESAI', 'QRIS');
INSERT INTO tiket (id, plat, plat_kunci, jenis, pemilik, kode_slot, waktu_masuk, waktu_keluar, tarif, status, metode) VALUES ('T-20261130-0002', 'D5678AB', 'D5678AB', 'MOTOR', 'Sari Dewi', 'A-02', '2026-11-30T12:44:35.440633900', '2026-11-30T13:54:12.558931900', 5000, 'SELESAI', 'QRIS');
INSERT INTO tiket (id, plat, plat_kunci, jenis, pemilik, kode_slot, waktu_masuk, waktu_keluar, tarif, status, metode) VALUES ('T-20261130-0003', 'Z9012CD', 'Z9012CD', 'MOTOR', 'Rian Hidayat', 'A-03', '2026-11-30T12:44:35.443162500', NULL, 0, 'AKTIF', '-');
INSERT INTO tiket (id, plat, plat_kunci, jenis, pemilik, kode_slot, waktu_masuk, waktu_keluar, tarif, status, metode) VALUES ('T-20261130-0004', 'B9999ZZ', 'B9999ZZ', 'MOBIL', 'Zaki Pratama', 'B-01', '2026-11-30T12:44:35.444766600', NULL, 0, 'AKTIF', '-');
INSERT INTO tiket (id, plat, plat_kunci, jenis, pemilik, kode_slot, waktu_masuk, waktu_keluar, tarif, status, metode) VALUES ('T-20261130-0005', 'D1111AA', 'D1111AA', 'MOBIL', 'Nadia Putri', 'B-02', '2026-11-30T12:44:35.446519300', NULL, 0, 'AKTIF', '-');
INSERT INTO tiket (id, plat, plat_kunci, jenis, pemilik, kode_slot, waktu_masuk, waktu_keluar, tarif, status, metode) VALUES ('T-20261130-0006', 'B7777QQ', 'B7777QQ', 'MOBIL', 'Hendra Wijaya', 'B-03', '2026-11-30T12:44:35.448917100', '2026-11-30T14:44:35.450562300', 12000, 'SELESAI', 'TUNAI');

INSERT INTO pembayaran (id, tiket_id, metode, tagihan, jumlah_bayar, kembalian, waktu) VALUES ('P-T-20261130-0001', 'T-20261130-0001', 'QRIS', 2000, 2000, 0, '2026-11-30T13:30:26.845');
INSERT INTO pembayaran (id, tiket_id, metode, tagihan, jumlah_bayar, kembalian, waktu) VALUES ('P-T-20261130-0002', 'T-20261130-0002', 'QRIS', 5000, 5000, 0, '2026-11-30T13:54:12.558931900');
INSERT INTO pembayaran (id, tiket_id, metode, tagihan, jumlah_bayar, kembalian, waktu) VALUES ('P-T-20261130-0006', 'T-20261130-0006', 'TUNAI', 12000, 12000, 0, '2026-11-30T14:44:35.450562300');

INSERT INTO tarif (jenis, dari_jam, tarif) VALUES ('MOTOR', 1, 2000);
INSERT INTO tarif (jenis, dari_jam, tarif) VALUES ('MOTOR', 2, 3000);
INSERT INTO tarif (jenis, dari_jam, tarif) VALUES ('MOTOR', 3, 4000);
INSERT INTO tarif (jenis, dari_jam, tarif) VALUES ('MOBIL', 1, 5000);
INSERT INTO tarif (jenis, dari_jam, tarif) VALUES ('MOBIL', 2, 7000);
INSERT INTO tarif (jenis, dari_jam, tarif) VALUES ('MOBIL', 3, 9000);

