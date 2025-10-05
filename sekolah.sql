-- =========================================
-- Reset tabel jika sudah ada
-- =========================================
DROP TABLE IF EXISTS nilai CASCADE;
DROP TABLE IF EXISTS siswa CASCADE;

-- =========================================
-- Buat tabel siswa
-- =========================================
CREATE TABLE siswa (
    id SERIAL PRIMARY KEY,
    nama VARCHAR(100) NOT NULL,
    umur INT,
    jurusan VARCHAR(50)
);

-- =========================================
-- Buat tabel nilai
-- =========================================
CREATE TABLE nilai (
    id SERIAL PRIMARY KEY,
    id_siswa INT NOT NULL,
    mata_pelajaran VARCHAR(100),
    nilai INT,
    CONSTRAINT fk_siswa FOREIGN KEY (id_siswa) REFERENCES siswa(id) ON DELETE CASCADE
);

-- =========================================
-- Isi data siswa (5 siswa)
-- =========================================
INSERT INTO siswa (nama, umur, jurusan) VALUES
('Andi', 16, 'IPA'),
('Budi', 17, 'IPS'),
('Citra', 16, 'IPA'),
('Dewi', 17, 'IPS'),
('Eko', 16, 'IPA');

-- =========================================
-- Isi data nilai
-- =========================================
INSERT INTO nilai (id_siswa, mata_pelajaran, nilai) VALUES
(1, 'Matematika', 85),
(2, 'Bahasa Inggris', 90),
(3, 'Fisika', 88),
(4, 'Ekonomi', 80),
(5, 'Kimia', 95);

-- =========================================
-- Query Data (SELECT)
-- =========================================

-- 1. Tampilkan semua siswa
SELECT * FROM siswa;

-- 2. Tampilkan siswa jurusan IPA
SELECT nama FROM siswa WHERE jurusan = 'IPA';

-- 3. Tampilkan rata-rata nilai tiap siswa
SELECT s.nama, AVG(n.nilai) AS rata_nilai
FROM siswa s
JOIN nilai n ON s.id = n.id_siswa
GROUP BY s.nama;

-- =========================================
-- Update & Delete
-- =========================================

-- Update jurusan Budi menjadi IPA
UPDATE siswa SET jurusan = 'IPA' WHERE nama = 'Budi';

-- Lihat hasil update
SELECT * FROM siswa;

-- Hapus nilai milik Citra
DELETE FROM nilai WHERE id_siswa = 3;

-- Lihat hasil delete
SELECT * FROM nilai;
