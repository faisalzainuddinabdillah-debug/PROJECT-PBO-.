-- SmartPark — skema database artefak UAS
-- Sumber kebenaran runtime aplikasi tetap file CSV; DB ini adalah snapshot.

PRAGMA foreign_keys = ON;

CREATE TABLE slot (
    kode   TEXT PRIMARY KEY,
    zona   TEXT NOT NULL,
    jenis  TEXT NOT NULL CHECK (jenis IN ('MOTOR', 'MOBIL')),
    status TEXT NOT NULL DEFAULT 'KOSONG' CHECK (status IN ('KOSONG', 'TERISI'))
);

CREATE TABLE pengguna (
    username      TEXT PRIMARY KEY,
    password_hash TEXT NOT NULL,
    nama          TEXT NOT NULL,
    role          TEXT NOT NULL CHECK (role IN ('ADMIN', 'PETUGAS'))
);

CREATE TABLE tiket (
    id           TEXT PRIMARY KEY,
    plat         TEXT NOT NULL,
    plat_kunci   TEXT NOT NULL,
    jenis        TEXT NOT NULL CHECK (jenis IN ('MOTOR', 'MOBIL')),
    pemilik      TEXT NOT NULL,
    kode_slot    TEXT NOT NULL REFERENCES slot(kode),
    waktu_masuk  TEXT NOT NULL,
    waktu_keluar TEXT,
    tarif        INTEGER NOT NULL DEFAULT 0,
    status       TEXT NOT NULL CHECK (status IN ('AKTIF', 'SELESAI')),
    metode       TEXT NOT NULL DEFAULT '-' CHECK (metode IN ('-', 'TUNAI', 'QRIS', 'DEBIT')),
    CHECK ((status = 'AKTIF' AND waktu_keluar IS NULL)
        OR (status = 'SELESAI' AND waktu_keluar IS NOT NULL))
);

CREATE UNIQUE INDEX idx_tiket_aktif_plat ON tiket(plat_kunci) WHERE status = 'AKTIF';
CREATE UNIQUE INDEX idx_tiket_aktif_slot ON tiket(kode_slot) WHERE status = 'AKTIF';

CREATE TABLE pembayaran (
    id           TEXT PRIMARY KEY,
    tiket_id     TEXT NOT NULL UNIQUE REFERENCES tiket(id),
    metode       TEXT NOT NULL CHECK (metode IN ('TUNAI', 'QRIS', 'DEBIT')),
    tagihan      INTEGER NOT NULL,
    jumlah_bayar INTEGER NOT NULL,
    kembalian    INTEGER NOT NULL,
    waktu        TEXT NOT NULL,
    CHECK ((metode <> 'TUNAI' OR jumlah_bayar >= tagihan)
        AND kembalian = jumlah_bayar - tagihan)
);

CREATE TABLE tarif (
    jenis    TEXT NOT NULL,
    dari_jam INTEGER NOT NULL,
    tarif    INTEGER NOT NULL,
    PRIMARY KEY (jenis, dari_jam)
);
