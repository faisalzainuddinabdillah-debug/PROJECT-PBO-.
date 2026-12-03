# ERD — Database SmartPark

Artefak UAS. Sumber kebenaran runtime aplikasi tetap file CSV; diagram ini menggambarkan isi `database/smartpark.db`.

```mermaid
erDiagram
    SLOT ||--o{ TIKET : "kode_slot"
    TIKET ||--o| PEMBAYARAN : "tiket_id"

    SLOT {
        TEXT kode PK
        TEXT zona
        TEXT jenis "MOTOR / MOBIL"
        TEXT status "KOSONG / TERISI"
    }

    PENGGUNA {
        TEXT username PK
        TEXT password_hash
        TEXT nama
        TEXT role "ADMIN / PETUGAS"
    }

    TIKET {
        TEXT id PK "T-YYYYMMDD-0001"
        TEXT plat
        TEXT plat_kunci "tanpa spasi, untuk antrean aktif unik"
        TEXT jenis
        TEXT pemilik
        TEXT kode_slot FK
        TEXT waktu_masuk "ISO-8601"
        TEXT waktu_keluar "ISO-8601, nullable"
        INTEGER tarif
        TEXT status "AKTIF / SELESAI"
        TEXT metode "- / TUNAI / QRIS / DEBIT"
    }

    PEMBAYARAN {
        TEXT id PK "P-<id tiket>"
        TEXT tiket_id FK
        TEXT metode
        INTEGER tagihan
        INTEGER jumlah_bayar
        INTEGER kembalian
        TEXT waktu "ISO-8601"
    }

    TARIF {
        TEXT jenis PK
        INTEGER dari_jam PK "3 = jam ke-3 dst"
        INTEGER tarif
    }
```

## Catatan

- `TIKET.status = AKTIF` hanya boleh satu per `plat_kunci` (partial unique index).
- `TIKET` AKTIF harus `waktu_keluar IS NULL`; SELESAI wajib punya `waktu_keluar`.
- `PEMBAYARAN` TUNAI wajib `jumlah_bayar >= tagihan`; `kembalian = jumlah_bayar - tagihan`.
- `PENGGUNA` dan `TARIF` tidak punya relasi langsung ke tabel transaksi; keduanya adalah data master.
