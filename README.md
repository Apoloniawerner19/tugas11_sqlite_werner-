# Tugas Pertemuan 11 — Perancangan Skema Basis Data SQLite
**Topik:** Analisis Spasial Pariwisata & Parameter Cuaca Provinsi Nusa Tenggara Timur (NTT)

- **Nama:** Apolonia Werner
- **NIM:** 2501010151
- **Mata Kuliah:** Akuisisi dan Manajemen Data (BIFP-243)
- **Dosen:** Dr. I Gede Totok Suryawan, S.Kom., M.T.

---

## 1. Sumber Dataset (Hasil UTS `uts_DAM_werner`)
1. `data/html_scraping_clean.csv` — Data master 22 Kabupaten/Kota Provinsi NTT (kode wilayah Kemendagri).
2. `data/csv_bersih.csv` — Data titik lokasi destinasi wisata & ekonomi kreatif NTT (OpenStreetMap).
3. `data/json_api_bersih.csv` — Data parameter cuaca harian 22 Kabupaten/Kota NTT (Open-Meteo API).

## 2. Struktur Folder & Berkas
- `data/` — Dataset CSV bersih hasil UTS (berkas `.db` tidak diunggah ke repositori publik sesuai ketentuan modul).
- `docs/` — Diagram Entity Relationship (`erd.png`) dan tabel bukti pengujian constraint (`hasil_uji_constraint.csv`).
- `notebooks/` — Notebook utama (`Pertemuan11_SQLite_2501010151.ipynb`) berisi proses pemuatan data, uji constraint, 5 query analitik (`JOIN`, `GROUP BY`, *window functions*), serta bukti normalisasi 1NF–3NF.
- `src/` — Skrip DDL SQLite lengkap (`skema_saya.sql`) dengan Primary Key, Foreign Key, 7 aturan `CHECK`, dan 3 `INDEX` beserta alasan pemilihannya.

## 3. Ringkasan Normalisasi (1NF, 2NF, 3NF)
- **1NF (First Normal Form):** Seluruh atribut bernilai atomik (satu nilai tunggal per sel) dan tidak memiliki kelompok kolom berulang.
- **2NF (Second Normal Form):** Setiap tabel menggunakan *Primary Key* tunggal (`id_wilayah`, `id_destinasi`, `id_cuaca`) sehingga seluruh atribut non-kunci bergantung penuh pada kunci utamanya.
- **3NF (Third Normal Form):** Ketergantungan transitif (`id_destinasi -> nama_kabupaten -> kode_kemendagri`) dihilangkan dengan memisahkan entitas `wilayah_ntt` sebagai tabel induk tersendiri.
