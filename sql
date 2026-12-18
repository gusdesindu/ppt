-- =========================================
-- 1. MEMBUAT DATABASE
-- =========================================
CREATE DATABASE IF NOT EXISTS wisata_nusantara;
USE wisata_nusantara;

-- =========================================
-- 2. MEMBUAT TABEL
-- =========================================

CREATE TABLE pelanggan (
    id_pelanggan INT PRIMARY KEY,
    nama VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    no_hp VARCHAR(15),
    tanggal_daftar DATE
);

CREATE TABLE paket_wisata (
    id_paket INT PRIMARY KEY,
    nama_paket VARCHAR(100) NOT NULL,
    destinasi VARCHAR(100),
    harga DECIMAL(10,2),
    durasi_hari INT
);

CREATE TABLE pemandu (
    id_pemandu INT PRIMARY KEY,
    nama_pemandu VARCHAR(100) NOT NULL,
    no_lisensi VARCHAR(30) UNIQUE,
    no_hp VARCHAR(15)
);

CREATE TABLE reservasi (
    id_reservasi INT PRIMARY KEY,
    id_pelanggan INT,
    id_paket INT,
    tanggal_reservasi DATE,
    jumlah_peserta INT,
    FOREIGN KEY (id_pelanggan)
        REFERENCES pelanggan(id_pelanggan),
    FOREIGN KEY (id_paket)
        REFERENCES paket_wisata(id_paket)
);

-- =========================================
-- 3. ALTER TABLE
-- =========================================

ALTER TABLE pelanggan
ADD COLUMN alamat VARCHAR(150);

ALTER TABLE paket_wisata
MODIFY COLUMN harga DECIMAL(10,2);

ALTER TABLE pemandu
DROP COLUMN no_hp;

-- =========================================
-- 4. INSERT DATA
-- =========================================

INSERT INTO pelanggan
(id_pelanggan, nama, email, no_hp, tanggal_daftar)
VALUES
(1, 'Ni Made Ayu', 'ayu@example.com', '081234567890', '2026-01-10'),
(2, 'I Kadek Surya', 'surya@example.com', '081234567891', '2026-01-15'),
(3, 'Putu Ratih', 'ratih@example.com', '081234567892', '2026-01-20');

INSERT INTO paket_wisata
(id_paket, nama_paket, destinasi, harga, durasi_hari)
VALUES
(1, 'Pesona Ubud', 'Ubud, Bali', 1500000, 2),
(2, 'Eksotisme Nusa Penida', 'Nusa Penida, Bali', 2000000, 3),
(3, 'Jelajah Kintamani', 'Kintamani, Bali', 1200000, 1);

INSERT INTO pemandu
(id_pemandu, nama_pemandu, no_lisensi)
VALUES
(1, 'I Wayan Adi', 'PW001'),
(2, 'I Made Putra', 'PW002');

INSERT INTO reservasi
(id_reservasi, id_pelanggan, id_paket, tanggal_reservasi, jumlah_peserta)
VALUES
(1, 1, 1, '2026-02-01', 2),
(2, 2, 2, '2026-02-03', 4),
(3, 3, 1, '2026-02-05', 3);

-- =========================================
-- 5. UPDATE DATA
-- =========================================

UPDATE paket_wisata
SET harga = 1750000
WHERE id_paket = 1;

UPDATE pelanggan
SET no_hp = '081298765432'
WHERE id_pelanggan = 1;

UPDATE reservasi
SET jumlah_peserta = 5
WHERE id_reservasi = 1;

-- =========================================
-- 6. DELETE DATA
-- =========================================

DELETE FROM pemandu
WHERE id_pemandu = 2;

DELETE FROM reservasi
WHERE id_reservasi = 3;

-- =========================================
-- 7. MENAMPILKAN STRUKTUR TABEL
-- =========================================

DESCRIBE pelanggan;
DESCRIBE paket_wisata;
DESCRIBE pemandu;
DESCRIBE reservasi;

-- =========================================
-- 8. MENAMPILKAN SELURUH DATA
-- =========================================

SELECT * FROM pelanggan;
SELECT * FROM paket_wisata;
SELECT * FROM pemandu;
SELECT * FROM reservasi;
