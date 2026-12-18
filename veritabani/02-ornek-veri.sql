INSERT INTO personel VALUES
(1, 'Ahmet Yılmaz',   'Saha Mühendisliği', 'EHL-340112', '2029-08-15', '05321112233', 'ahmet.yilmaz@anadolusaha.com.tr', 'Personel'),
(2, 'Zeynep Demir',   'Proje Yönetimi',    'EHL-340245', '2028-04-20', '05332223344', 'zeynep.demir@anadolusaha.com.tr', 'Personel'),
(3, 'Emre Şahin',     'Saha Mühendisliği', 'EHL-340389', '2026-06-01', '05343334455', 'emre.sahin@anadolusaha.com.tr',   'Personel'),
(4, 'Selin Arslan',   'Bakım Operasyon',   'EHL-340412', '2030-11-10', '05354445566', 'selin.arslan@anadolusaha.com.tr', 'Personel'),
(5, 'Murat Kaya',     'İdari İşler',       'EHL-340501', '2031-03-05', '05365556677', 'murat.kaya@anadolusaha.com.tr',   'FiloSorumlusu'),
(6, 'Hakan Öztürk',   'İdari İşler',       'EHL-340609', '2032-01-18', '05376667788', 'hakan.ozturk@anadolusaha.com.tr', 'Yonetici');

INSERT INTO arac VALUES
(1, '34 FNY 101', 'Ford Tourneo Courier', 2023, 'Dizel',    44300, 'Musait'),
(2, '34 FNY 102', 'Renault Megane',       2024, 'Hibrit',   28500, 'Musait'),
(3, '34 FNY 103', 'Fiat Doblo Cargo',     2022, 'Dizel',    61200, 'Gorevde'),
(4, '34 FNY 104', 'Toyota Corolla',       2024, 'Hibrit',   19400, 'Musait'),
(5, '34 FNY 105', 'Ford Transit Custom',  2021, 'Dizel',    90400, 'Bakimda');

INSERT INTO arac_talebi VALUES
(1, 1, 1, 5, '2026-12-01', '2026-12-02', 'Gebze OSB',       'H', 'Trafo istasyonu saha keşfi',          'Tamamlandi', NULL, '2026-11-30 14:10:00'),
(2, 2, 2, 5, '2026-12-03', '2026-12-04', 'Bursa Nilüfer',   'E', 'Müşteri proje kabul toplantısı',      'Tamamlandi', NULL, '2026-12-02 09:30:00'),
(3, 4, 4, 5, '2026-12-05', '2026-12-06', 'Tekirdağ Çorlu',  'E', 'Fiber hat ölçüm kontrolü',            'Tamamlandi', NULL, '2026-12-04 16:00:00'),
(4, 1, 1, 6, '2026-12-08', '2026-12-12', 'Ankara Ostim',    'E', '5 günlük altyapı denetim görevi',     'Tamamlandi', NULL, '2026-12-06 11:20:00'),
(5, 4, 3, 5, '2026-12-18', '2026-12-19', 'Tuzla Tersane',   'H', 'Acil arıza ekipman sevkiyatı',        'Onaylandi',  NULL, '2026-12-17 15:45:00'),
(6, 3, NULL, 5, '2026-12-10', '2026-12-11', 'Sakarya',      'E', 'Saha ölçüm desteği',                  'Reddedildi', 'Ehliyet geçerlilik süresi dolmuş', '2026-12-09 10:00:00'),
(7, 2, NULL, NULL, '2026-12-22', '2026-12-26', 'İzmir',     'E', 'Bölge şantiye yıllık denetimi',       'Beklemede',  NULL, '2026-12-18 10:15:00');

INSERT INTO gorev_kaydi VALUES
(1, 1, 43100, 43260,  780.00, '2026-12-01 08:15:00', '2026-12-02 17:40:00', NULL),
(2, 2, 28120, 28500, 1450.50, '2026-12-03 07:30:00', '2026-12-04 18:10:00', NULL),
(3, 3, 19120, 19400, 1120.00, '2026-12-05 08:00:00', '2026-12-06 16:50:00', 'Sağ arka jantta hafif çizik'),
(4, 4, 43260, 44300, 4250.00, '2026-12-08 06:45:00', '2026-12-12 19:20:00', NULL),
(5, 5, 61200, NULL,     0.00, '2026-12-18 08:30:00', NULL,                  NULL);

INSERT INTO bakim_kaydi VALUES
(1, 1, '2026-09-10', 'Periyodik', '30.000 km yağ ve filtre bakımı',      6500.00, 45000),
(2, 2, '2026-10-15', 'Periyodik', '20.000 km hibrit periyodik bakım',    7200.00, 35000),
(3, 3, '2026-11-05', 'Lastik',    '4 adet kış lastiği değişimi',        14800.00, 75000),
(4, 4, '2026-08-20', 'Periyodik', '15.000 km rutin servis kontrolü',     5900.00, 30000),
(5, 5, '2026-12-16', 'Ariza',     'Fren balatası ve debriyaj seti',     22400.00, 105000);
