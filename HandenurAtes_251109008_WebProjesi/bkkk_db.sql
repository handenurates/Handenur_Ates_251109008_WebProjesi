-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Anamakine: 127.0.0.1
-- Üretim Zamanı: 29 May 2026, 12:39:28
-- Sunucu sürümü: 10.4.32-MariaDB
-- PHP Sürümü: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";




CREATE TABLE `251109008_kitaplar` (
  `id` int(11) NOT NULL,
  `kitap_adi` varchar(255) DEFAULT NULL,
  `yazar` varchar(255) DEFAULT NULL,
  `yayin_tarihi` int(11) DEFAULT NULL,
  `sayfa_sayisi` int(11) DEFAULT NULL,
  `fiyat` varchar(50) DEFAULT NULL,
  `link` varchar(500) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;


INSERT INTO `251109008_kitaplar` ( `kitap_adi`, `yazar`, `yayin_tarihi`, `sayfa_sayisi`, `fiyat`, `link`) VALUES
( 'Yüksek Şatodaki Adam', 'Philip K. Dick', 1962, 312, '165₺', 'https://www.dr.com.tr/kitap/yuksek-satodaki-adam-bilimkurgu-klasikleri/philip-k-dick/edebiyat/roman/bilim-kurgu/urunno=0002180222001'),
( 'Karanlık Madde', 'Blake Crouch', 2016, 352, '239₺', 'https://www.dr.com.tr/kitap/karanlik-madde/blake-crouch/edebiyat/roman/bilim-kurgu/urunno=0002225264001'),
( 'Dune', 'Frank Herbert', 1965, 712, '374₺', 'https://www.dr.com.tr/kitap/dune/edebiyat/roman/bilim-kurgu/urunno=0000000662978'),
( 'Kıyamet Kitabı', 'Connie Willis', 1992, 624, '412₺', 'https://www.dr.com.tr/kitap/kiyamet-kitabi-bilimkurgu-klasikleri/connie-willis/edebiyat/roman/bilim-kurgu/urunno=0002209839001'),
( 'Fahrenheit 451', 'Ray Bradbury', 1953, 208, '137₺', 'https://www.dr.com.tr/kitap/fahrenheit-451/ray-bradbury/edebiyat/roman/bilim-kurgu/urunno=0001750151001'),
( 'Ben, Robot', 'Isaac Asimov', 1950, 288, '154₺', 'https://www.dr.com.tr/kitap/ben-robot/edebiyat/roman/bilim-kurgu/urunno=0000000720264'),
( 'Solaris', 'Stanislaw Lem', 1961, 240, '230₺', 'https://www.dr.com.tr/kitap/solaris-sl10-roman/stanislaw-lem/edebiyat/roman/bilim-kurgu/urunno=0002016500001'),
( 'Yıldız Gemisi Askerleri', 'Robert A. Heinlein', 1959, 312, '180₺', 'https://www.dr.com.tr/kitap/yildiz-gemisi-askerleri/edebiyat/roman/bilim-kurgu/urunno=0000000692600'),
( 'Karanlığın Sol Eli', 'Ursula K. Le Guin', 1969, 320, '265₺', 'https://www.dr.com.tr/kitap/karanligin-sol-eli/edebiyat/roman/bilim-kurgu/urunno=0000000065354'),
( 'Neuromancer', 'William Gibson', 1984, 304, '350₺', 'https://www.dr.com.tr/kitap/neuromancer-bilimkurgu-klasikleri/william-gibson/edebiyat/roman/bilim-kurgu/urunno=0002033817001');

-- --------------------------------------------------------


CREATE TABLE `251109008_kullanicilar` (
  `id` int(11) NOT NULL,
  `isim` varchar(100) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `sifre` varchar(255) DEFAULT NULL,
  `rol` varchar(20) DEFAULT 'user'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;



INSERT INTO `251109008_kullanicilar` ( `isim`, `email`, `sifre`) VALUES
( 'Handenur Ateş', 'handenurates21@gmail.com', '1234haha'),
( 'Pınar Zuhal Ateş', 'pinarates@bkkk.com', '121222'),
( 'Ahmet Yılmaz', 'ahmet.y@email.com', 'sifre123'),
( 'Ayşe Demir', 'ayse.d@email.com', 'sifre456'),
( 'Mehmet Kaya', 'mehmet.k@email.com', 'sifre789'),
( 'Zeynep Çelik', 'zeynep.c@email.com', 'sifre000');

CREATE TABLE `251109008_mesajlar` (
  `id` int(11) NOT NULL,
  `isim` varchar(100) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `konu` varchar(50) DEFAULT NULL,
  `mesaj` text DEFAULT NULL,
  `cinsiyet` varchar(10) DEFAULT NULL,
  `kullanici_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;


ALTER TABLE `251109008_kitaplar`
  ADD PRIMARY KEY (`id`);

--
-- Tablo için indeksler `251109008_kullanicilar`
--
ALTER TABLE `251109008_kullanicilar`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Tablo için indeksler `251109008_mesajlar`
--
ALTER TABLE `251109008_mesajlar`
  ADD PRIMARY KEY (`id`);


COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
