-- Toros Enerji ve Saha Hizmetleri A.Ş.
-- Kurumsal Araç Filo ve Sefer Yönetim Sistemi
-- Fiziksel Veritabanı Şeması (SQLite / ANSI SQL uyumlu)

PRAGMA foreign_keys = ON;

DROP TABLE IF EXISTS BAKIM_KAYDI;
DROP TABLE IF EXISTS SEFER_KAYDI;
DROP TABLE IF EXISTS ARAC_TALEBI;
DROP TABLE IF EXISTS ARAC;
DROP TABLE IF EXISTS PERSONEL;

CREATE TABLE PERSONEL (
    personel_id     INTEGER PRIMARY KEY,
    sicil_no        TEXT    NOT NULL UNIQUE,
    ad_soyad        TEXT    NOT NULL,
    departman       TEXT    NOT NULL CHECK (departman IN ('Saha Operasyon', 'Bakım Onarım', 'Kalite Kontrol', 'İdari İşler', 'Filo Yönetimi', 'Yönetim')),
    ehliyet_sinifi  TEXT    NOT NULL CHECK (ehliyet_sinifi IN ('Yok', 'B', 'BE', 'C', 'CE')),
    rol             TEXT    NOT NULL CHECK (rol IN ('Personel', 'Filo Sorumlusu', 'Yönetici')),
    eposta          TEXT    NOT NULL UNIQUE,
    aktif_mi        INTEGER NOT NULL DEFAULT 1 CHECK (aktif_mi IN (0, 1))
);

CREATE TABLE ARAC (
    arac_id           INTEGER PRIMARY KEY,
    plaka             TEXT    NOT NULL UNIQUE,
    marka_model       TEXT    NOT NULL,
    yakit_tipi        TEXT    NOT NULL CHECK (yakit_tipi IN ('Dizel', 'Benzin', 'Hibrit', 'Elektrik')),
    guncel_km         INTEGER NOT NULL CHECK (guncel_km >= 0),
    sonraki_bakim_km  INTEGER NOT NULL CHECK (sonraki_bakim_km > 0),
    durum             TEXT    NOT NULL DEFAULT 'Musait' CHECK (durum IN ('Musait', 'Gorevde', 'Bakimda')),
    son_bakim_tarihi  TEXT    NOT NULL
);

CREATE TABLE ARAC_TALEBI (
    talep_id          INTEGER PRIMARY KEY,
    personel_id       INTEGER NOT NULL REFERENCES PERSONEL(personel_id),
    onaylayan_id      INTEGER REFERENCES PERSONEL(personel_id),
    gidilecek_yer     TEXT    NOT NULL,
    amac              TEXT    NOT NULL,
    baslangic_tarihi  TEXT    NOT NULL,
    bitis_tarihi      TEXT    NOT NULL,
    talep_durumu      TEXT    NOT NULL DEFAULT 'Beklemede' CHECK (talep_durumu IN ('Beklemede', 'Onaylandi', 'Reddedildi', 'Tamamlandi')),
    red_gerekcesi     TEXT,
    olusturma_zamani  TEXT    NOT NULL,
    CHECK (bitis_tarihi >= baslangic_tarihi)
);

CREATE TABLE SEFER_KAYDI (
    sefer_id      INTEGER PRIMARY KEY,
    talep_id      INTEGER NOT NULL UNIQUE REFERENCES ARAC_TALEBI(talep_id),
    arac_id       INTEGER NOT NULL REFERENCES ARAC(arac_id),
    cikis_km      INTEGER NOT NULL CHECK (cikis_km >= 0),
    donus_km      INTEGER,
    yakit_tutar   NUMERIC NOT NULL DEFAULT 0 CHECK (yakit_tutar >= 0),
    cikis_zamani  TEXT    NOT NULL,
    donus_zamani  TEXT,
    CHECK (donus_km IS NULL OR donus_km >= cikis_km)
);

CREATE TABLE BAKIM_KAYDI (
    bakim_id      INTEGER PRIMARY KEY,
    arac_id       INTEGER NOT NULL REFERENCES ARAC(arac_id),
    bakim_turu    TEXT    NOT NULL CHECK (bakim_turu IN ('Periyodik Bakım', 'Arıza Onarım', 'Lastik Değişimi', 'Muayene')),
    bakim_tarihi  TEXT    NOT NULL,
    maliyet       NUMERIC NOT NULL CHECK (maliyet >= 0),
    aciklama      TEXT    NOT NULL
);
