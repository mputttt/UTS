CREATE DATABASE db_praktikum_web;
USE db_praktikum_web;

-- ======================
-- TABEL KATEGORI
-- ======================
CREATE TABLE kategori (
    id_kategori INT AUTO_INCREMENT PRIMARY KEY,
    nama_kategori VARCHAR(100) NOT NULL
);

-- ======================
-- TABEL SUPPLIER
-- ======================
CREATE TABLE supplier (
    id_supplier INT AUTO_INCREMENT PRIMARY KEY,
    nama_supplier VARCHAR(100) NOT NULL,
    alamat TEXT,
    no_telp VARCHAR(15)
);

-- ======================
-- TABEL PRODUK
-- ======================
CREATE TABLE produk (
    id_produk INT AUTO_INCREMENT PRIMARY KEY,
    nama_produk VARCHAR(100) NOT NULL,
    id_kategori INT,
    id_supplier INT,
    harga DECIMAL(10,2),
    stok INT,
    FOREIGN KEY (id_kategori) REFERENCES kategori(id_kategori),
    FOREIGN KEY (id_supplier) REFERENCES supplier(id_supplier)
);

-- ======================
-- TABEL TRANSAKSI
-- ======================
CREATE TABLE transaksi (
    id_transaksi INT AUTO_INCREMENT PRIMARY KEY,
    tanggal DATE,
    total DECIMAL(12,2)
);

-- ======================
-- DETAIL TRANSAKSI
-- ======================
CREATE TABLE detail_transaksi (
    id_detail INT AUTO_INCREMENT PRIMARY KEY,
    id_transaksi INT,
    id_produk INT,
    qty INT,
    harga DECIMAL(10,2),
    subtotal DECIMAL(12,2),
    FOREIGN KEY (id_transaksi) REFERENCES transaksi(id_transaksi),
    FOREIGN KEY (id_produk) REFERENCES produk(id_produk)
);

-- ======================
-- DATA SAMPLE
-- ======================
INSERT INTO kategori VALUES
(1,'sepatu'),
(2,'baju'),
(3,'celana');

INSERT INTO supplier VALUES
(1,'PT avi','Bandung','08123456129'),
(2,'CV Mukma','Jakarta','0823213467890');

INSERT INTO produk VALUES
(1,'running',1,1,25000,250),
(2,'baju lari',2,2,200000,200),
(3,'olahraga ',3,1,100000,100);