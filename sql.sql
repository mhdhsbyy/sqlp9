
CREATE TABLE dosen (
    id_dosen SERIAL PRIMARY KEY,
    nama VARCHAR(100) NOT NULL,
    nip VARCHAR(20) UNIQUE NOT NULL,
    jurusan VARCHAR(100)
);

CREATE TABLE akun_dosen (
    id_akun SERIAL PRIMARY KEY,
    id_dosen INT UNIQUE,  -- UNIQUE = satu dosen hanya punya satu akun
    username VARCHAR(50) UNIQUE NOT NULL,
    password VARCHAR(100) NOT NULL,
    FOREIGN KEY (id_dosen) REFERENCES dosen(id_dosen) ON DELETE CASCADE
);

CREATE TABLE mahasiswa (
    id_mahasiswa SERIAL PRIMARY KEY,
    nama VARCHAR(100) NOT NULL,
    nim VARCHAR(20) UNIQUE NOT NULL,
    angkatan INT CHECK (angkatan >= 2000)
);

CREATE TABLE mata_kuliah (
    id_mk SERIAL PRIMARY KEY,
    nama_mk VARCHAR(100) NOT NULL,
    sks INT CHECK (sks > 0),
    id_dosen INT,
    FOREIGN KEY (id_dosen) REFERENCES dosen(id_dosen) ON DELETE SET NULL
);

CREATE TABLE krs (
    id_mahasiswa INT,
    id_mk INT,
    semester INT CHECK (semester > 0),
    nilai CHAR(2),
    PRIMARY KEY (id_mahasiswa, id_mk),
    FOREIGN KEY (id_mahasiswa) REFERENCES mahasiswa(id_mahasiswa) ON DELETE CASCADE,
    FOREIGN KEY (id_mk) REFERENCES mata_kuliah(id_mk) ON DELETE CASCADE
);

-- Dosen
INSERT INTO dosen (nama, nip, jurusan) VALUES
('Budi Santoso', '19801201', 'Informatika'),
('Lina Marlina', '19821202', 'Sistem Informasi'),
('Ahmad Yusuf', '19850303', 'Teknik Komputer');

-- Akun Dosen (One to One)
INSERT INTO akun_dosen (id_dosen, username, password) VALUES
(1, 'budi', '12345'),
(2, 'lina', '12345'),
(3, 'ahmad', '12345');

-- Mahasiswa
INSERT INTO mahasiswa (nama, nim, angkatan) VALUES
('Siti Rahma', '5520123001', 2021),
('Andi Saputra', '5520123002', 2021),
('Putri Amelia', '5520123003', 2022),
('Rudi Hartono', '5520123004', 2022);

-- Mata Kuliah (One to Many dengan Dosen)
INSERT INTO mata_kuliah (nama_mk, sks, id_dosen) VALUES
('Basis Data', 3, 1),
('Pemrograman Web', 3, 1),
('Sistem Operasi', 3, 2),
('Jaringan Komputer', 3, 3);

-- KRS (Many to Many antara Mahasiswa & Mata Kuliah)
INSERT INTO krs (id_mahasiswa, id_mk, semester, nilai) VALUES
(1, 1, 3, 'A'),
(1, 2, 3, 'B'),
(2, 1, 3, 'B'),
(2, 3, 3, 'A'),
(3, 2, 2, 'A'),
(4, 4, 2, 'B');

