-- =========================================================================
-- TUGAS PERTEMUAN 11: PERANCANGAN SKEMA PENYIMPANAN SQLITE
-- Nama  : Apolonia Werner
-- NIM   : 2501010151
-- Topik : Analisis Spasial Pariwisata & Parameter Cuaca Provinsi NTT
-- =========================================================================

PRAGMA foreign_keys = ON;

DROP TABLE IF EXISTS cuaca_harian;
DROP TABLE IF EXISTS destinasi_wisata;
DROP TABLE IF EXISTS wilayah_ntt;

-- 1. Tabel Induk: wilayah_ntt (22 Kabupaten/Kota Provinsi NTT - Kode Kemendagri)
CREATE TABLE wilayah_ntt (
    id_wilayah      INTEGER PRIMARY KEY AUTOINCREMENT,
    kode_kemendagri TEXT    NOT NULL,
    nama_kabupaten  TEXT    NOT NULL,
    CONSTRAINT uq_kode_kemendagri UNIQUE (kode_kemendagri),
    CONSTRAINT uq_nama_kabupaten  UNIQUE (nama_kabupaten),
    -- CHECK 1: Kode wilayah Provinsi NTT wajib diawali kode provinsi '53'
    CONSTRAINT ck_kode_ntt CHECK (kode_kemendagri LIKE '53%')
);

-- 2. Tabel Anak 1: destinasi_wisata (Data Spasial OpenStreetMap NTT)
CREATE TABLE destinasi_wisata (
    id_destinasi INTEGER PRIMARY KEY AUTOINCREMENT,
    id_wilayah   INTEGER NOT NULL,
    nama_tempat  TEXT    NOT NULL,
    kategori     TEXT    NOT NULL,
    latitude     REAL    NOT NULL,
    longitude    REAL    NOT NULL,
    CONSTRAINT fk_destinasi_wilayah FOREIGN KEY (id_wilayah)
        REFERENCES wilayah_ntt (id_wilayah) ON DELETE RESTRICT,
    -- CHECK 2: Validasi kategori pariwisata & ekonomi kreatif
    CONSTRAINT ck_destinasi_kategori CHECK (kategori IN ('Pariwisata', 'Ekonomi Kreatif', 'Alam', 'Budaya', 'Kuliner', 'Lainnya')),
    -- CHECK 3: Validasi tipe numerik dan rentang lintang (-90 s.d. 90)
    CONSTRAINT ck_destinasi_lat CHECK (typeof(latitude) IN ('real', 'integer') AND latitude BETWEEN -90 AND 90),
    -- CHECK 4: Validasi tipe numerik dan rentang bujur (-180 s.d. 180)
    CONSTRAINT ck_destinasi_lon CHECK (typeof(longitude) IN ('real', 'integer') AND longitude BETWEEN -180 AND 180)
);

-- 3. Tabel Anak 2: cuaca_harian (Data Cuaca Harian Open-Meteo API NTT)
CREATE TABLE cuaca_harian (
    id_cuaca    INTEGER PRIMARY KEY AUTOINCREMENT,
    id_wilayah  INTEGER NOT NULL,
    tanggal     TEXT    NOT NULL,
    suhu_maks   REAL    NOT NULL,
    suhu_min    REAL    NOT NULL,
    curah_hujan REAL    NOT NULL DEFAULT 0.0,
    CONSTRAINT fk_cuaca_wilayah FOREIGN KEY (id_wilayah)
        REFERENCES wilayah_ntt (id_wilayah) ON DELETE CASCADE,
    -- CHECK 5: Format tanggal wajib standar ISO 'YYYY-MM-DD'
    CONSTRAINT ck_cuaca_tanggal CHECK (tanggal GLOB '[0-9][0-9][0-9][0-9]-[0-9][0-9]-[0-9][0-9]'),
    -- CHECK 6: Suhu maksimal tidak boleh lebih kecil dari suhu minimal
    CONSTRAINT ck_cuaca_suhu CHECK (suhu_maks >= suhu_min),
    -- CHECK 7: Curah hujan tidak boleh bernilai negatif
    CONSTRAINT ck_cuaca_hujan CHECK (curah_hujan >= 0)
);

-- =========================================================================
-- MINIMAL 3 INDEX BESERTA ALASAN PEMILIHANNYA:
-- 1. Mempercepat JOIN antara tabel destinasi_wisata dan wilayah_ntt
CREATE INDEX idx_destinasi_wilayah ON destinasi_wisata (id_wilayah);

-- 2. Mempercepat filter (WHERE) dan agregasi (GROUP BY) berdasarkan kategori wisata
CREATE INDEX idx_destinasi_kategori ON destinasi_wisata (kategori);

-- 3. Mempercepat JOIN ke wilayah_ntt serta pengurutan tren harian pada data cuaca
CREATE INDEX idx_cuaca_wilayah_tanggal ON cuaca_harian (id_wilayah, tanggal);
