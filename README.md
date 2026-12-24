# Tugas Pertemuan 11 — Perancangan Skema Basis Data SQLite
**Topik:** Analisis Spasial Pariwisata & Parameter Cuaca Provinsi Nusa Tenggara Timur (NTT)

- **Nama:** Apolonia Werner
- **NIM:** 2501010151
- **Mata Kuliah:** Akuisisi dan Manajemen Data (BIFP-243)
- **Dosen:** Dr. I Gede Totok Suryawan, S.Kom., M.T.

---

## Struktur Folder

```text
tugas11_sqlite_werner-/
├── data/
│   ├── html_scraping_clean.csv            # master 22 Kabupaten/Kota NTT (Kemendagri)
│   ├── csv_bersih.csv                     # data titik destinasi wisata & ekraf NTT (OSM)
│   └── json_api_bersih.csv                # data cuaca harian 22 Kab/Kota NTT (Open-Meteo)
├── docs/
│   ├── erd.png                            # diagram Entity Relationship (3 entitas, 3NF)
│   └── hasil_uji_constraint.csv           # bukti pengujian 5 skenario data tidak valid
├── notebooks/
│   └── Pertemuan11_SQLite_2501010151.ipynb # pemuatan data, uji constraint, 5 query analitik
├── src/
│   └── skema_saya.sql                     # skrip DDL SQLite (PK, FK, 7 CHECK, 3 INDEX)
└── README.md                              # dokumentasi proyek & argumentasi normalisasi
```

---

## Ringkasan Normalisasi (1NF, 2NF, 3NF)
- **1NF (First Normal Form):** Seluruh atribut bernilai atomik (satu nilai tunggal per sel) dan tidak memiliki kelompok kolom berulang.
- **2NF (Second Normal Form):** Setiap tabel menggunakan *Primary Key* tunggal (`id_wilayah`, `id_destinasi`, `id_cuaca`) sehingga seluruh atribut non-kunci bergantung penuh pada kunci utamanya.
- **3NF (Third Normal Form):** Ketergantungan transitif (`id_destinasi -> nama_kabupaten -> kode_kemendagri`) dihilangkan dengan memisahkan entitas `wilayah_ntt` sebagai tabel induk tersendiri.
