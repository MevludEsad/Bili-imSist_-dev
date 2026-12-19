-- Kurumsal Araç Filo ve Sefer Yönetim Sistemi
-- Örnek Veri Betiği (Her tabloda en az 5 kayıt)

PRAGMA foreign_keys = ON;

INSERT INTO PERSONEL (personel_id, sicil_no, ad_soyad, departman, ehliyet_sinifi, rol, eposta, aktif_mi) VALUES
(1, 'TE-101', 'Murat Kaya',    'Filo Yönetimi',  'BE',  'Filo Sorumlusu', 'murat.kaya@torosenerji.com.tr',    1),
(2, 'TE-102', 'Selin Demir',   'Saha Operasyon', 'B',   'Personel',       'selin.demir@torosenerji.com.tr',   1),
(3, 'TE-103', 'Ahmet Yılmaz',  'Bakım Onarım',   'C',   'Personel',       'ahmet.yilmaz@torosenerji.com.tr',  1),
(4, 'TE-104', 'Elif Şahin',    'Kalite Kontrol', 'B',   'Personel',       'elif.sahin@torosenerji.com.tr',    1),
(5, 'TE-105', 'Caner Aydın',   'Yönetim',        'B',   'Yönetici',       'caner.aydin@torosenerji.com.tr',   1),
(6, 'TE-106', 'Burak Öztürk',  'İdari İşler',    'Yok', 'Personel',       'burak.ozturk@torosenerji.com.tr',  1);

INSERT INTO ARAC (arac_id, plaka, marka_model, yakit_tipi, guncel_km, sonraki_bakim_km, durum, son_bakim_tarihi) VALUES
(1, '01 TE 101', 'Ford Transit Courier',  'Dizel',    84200,  90000, 'Musait',  '2026-09-15'),
(2, '01 TE 102', 'Renault Megane Sedan',  'Dizel',    61500,  70000, 'Gorevde', '2026-10-02'),
(3, '01 TE 103', 'Toyota Hilux 4x4',      'Dizel',   119600, 120000, 'Musait',  '2026-08-20'),
(4, '01 TE 104', 'Fiat Doblo Cargo',      'Dizel',   135400, 135000, 'Bakimda', '2026-12-10'),
(5, '01 TE 105', 'Toyota Corolla Hybrid', 'Hibrit',   38900,  45000, 'Musait',  '2026-11-05'),
(6, '01 TE 106', 'Ford Ranger Pick-up',   'Dizel',    92100, 105000, 'Musait',  '2026-10-25');

INSERT INTO ARAC_TALEBI (talep_id, personel_id, onaylayan_id, gidilecek_yer, amac, baslangic_tarihi, bitis_tarihi, talep_durumu, red_gerekcesi, olusturma_zamani) VALUES
(1, 2, 1, 'Ceyhan Trafo Merkezi',      'Yıllık trafo termal kamera kontrolü', '2026-12-02', '2026-12-02', 'Tamamlandi', NULL, '2026-12-01 09:15:00'),
(2, 3, 1, 'Kozan Dağıtım İstasyonu',   'Acil pano arıza müdahalesi',          '2026-12-05', '2026-12-06', 'Tamamlandi', NULL, '2026-12-04 16:40:00'),
(3, 4, 1, 'Mersin OSB Saha Ofisi',     'İSG ve kalite saha denetimi',         '2026-12-10', '2026-12-10', 'Tamamlandi', NULL, '2026-12-09 11:20:00'),
(4, 2, 1, 'Tarsus Enerji Nakil Hattı', 'Hat bakım öncesi keşif',              '2026-12-14', '2026-12-15', 'Tamamlandi', NULL, '2026-12-13 14:05:00'),
(5, 6, 1, 'Yüreğir Depo',              'Evrak ve malzeme teslimatı',          '2026-12-16', '2026-12-16', 'Reddedildi', 'Personelin geçerli sürücü ehliyeti (B/BE/C) bulunmamaktadır.', '2026-12-15 10:00:00'),
(6, 4, 1, 'İskenderun Şantiye',        'Saha kalite kabul testi',             '2026-12-18', '2026-12-19', 'Onaylandi',  NULL, '2026-12-17 15:30:00'),
(7, 2, NULL, 'Pozantı Rüzgar Santrali','Periyodik saha ölçümü',               '2026-12-22', '2026-12-23', 'Beklemede',  NULL, '2026-12-18 11:45:00');

INSERT INTO SEFER_KAYDI (sefer_id, talep_id, arac_id, cikis_km, donus_km, yakit_tutar, cikis_zamani, donus_zamani) VALUES
(1, 1, 1,  83980,  84120,  620.00, '2026-12-02 08:15:00', '2026-12-02 17:30:00'),
(2, 2, 3, 119250, 119510, 1180.50, '2026-12-05 07:45:00', '2026-12-06 18:10:00'),
(3, 3, 5,  38720,  38890,  490.00, '2026-12-10 09:00:00', '2026-12-10 16:45:00'),
(4, 4, 6,  91890,  92100,  950.00, '2026-12-14 08:30:00', '2026-12-15 17:00:00'),
(5, 6, 2,  61500,   NULL,    0.00, '2026-12-18 08:00:00', NULL);

INSERT INTO BAKIM_KAYDI (bakim_id, arac_id, bakim_turu, bakim_tarihi, maliyet, aciklama) VALUES
(1, 1, 'Periyodik Bakım', '2026-09-15',  4250.00, '80.000 km yağ, filtre ve fren balatası bakımı'),
(2, 2, 'Lastik Değişimi', '2026-10-02',  9600.00, '4 adet kış lastiği değişimi ve balans ayarı'),
(3, 3, 'Periyodik Bakım', '2026-08-20',  6800.00, '110.000 km periyodik bakım ve ön takım kontrolü'),
(4, 4, 'Arıza Onarım',    '2026-12-10', 14500.00, 'Enjektör temizliği ve 135.000 km ağır bakım'),
(5, 5, 'Muayene',         '2026-11-05',  1850.00, 'TÜVTÜRK periyodik araç muayenesi ve egzoz ölçümü');
