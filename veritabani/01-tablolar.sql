PRAGMA foreign_keys = ON;

CREATE TABLE personel (
    personel_id         INTEGER PRIMARY KEY,
    ad_soyad            VARCHAR(80)  NOT NULL,
    departman           VARCHAR(50)  NOT NULL,
    ehliyet_no          VARCHAR(20)  NOT NULL UNIQUE,
    ehliyet_gecerlilik  DATE         NOT NULL,
    telefon             VARCHAR(15)  NOT NULL,
    eposta              VARCHAR(100) NOT NULL UNIQUE,
    rol                 VARCHAR(20)  NOT NULL
        CHECK (rol IN ('Personel', 'FiloSorumlusu', 'Yonetici'))
);

CREATE TABLE arac (
    arac_id      INTEGER PRIMARY KEY,
    plaka        VARCHAR(15) NOT NULL UNIQUE,
    marka_model  VARCHAR(60) NOT NULL,
    model_yili   INTEGER     NOT NULL CHECK (model_yili >= 2015),
    yakit_tipi   VARCHAR(15) NOT NULL
        CHECK (yakit_tipi IN ('Dizel', 'Benzin', 'Hibrit', 'Elektrik')),
    guncel_km    INTEGER     NOT NULL CHECK (guncel_km >= 0),
    durum        VARCHAR(15) NOT NULL
        CHECK (durum IN ('Musait', 'Gorevde', 'Bakimda'))
);

CREATE TABLE arac_talebi (
    talep_id      INTEGER PRIMARY KEY,
    personel_id   INTEGER      NOT NULL REFERENCES personel(personel_id),
    arac_id       INTEGER               REFERENCES arac(arac_id),
    onaylayan_id  INTEGER               REFERENCES personel(personel_id),
    cikis_tarihi  DATE         NOT NULL,
    donus_tarihi  DATE         NOT NULL,
    gidilecek_yer VARCHAR(100) NOT NULL,
    sehir_disi    CHAR(1)      NOT NULL CHECK (sehir_disi IN ('E', 'H')),
    amac          VARCHAR(250) NOT NULL,
    durum         VARCHAR(15)  NOT NULL
        CHECK (durum IN ('Beklemede', 'Onaylandi', 'Reddedildi', 'Tamamlandi', 'Iptal')),
    red_nedeni    VARCHAR(200),
    talep_zamani  TIMESTAMP    NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CHECK (donus_tarihi >= cikis_tarihi)
);

CREATE TABLE gorev_kaydi (
    gorev_id      INTEGER PRIMARY KEY,
    talep_id      INTEGER        NOT NULL UNIQUE REFERENCES arac_talebi(talep_id),
    cikis_km      INTEGER        NOT NULL CHECK (cikis_km >= 0),
    donus_km      INTEGER,
    yakit_tutar   DECIMAL(10,2)  NOT NULL DEFAULT 0 CHECK (yakit_tutar >= 0),
    teslim_zamani TIMESTAMP      NOT NULL,
    iade_zamani   TIMESTAMP,
    hasar_notu    VARCHAR(250),
    CHECK (donus_km IS NULL OR donus_km >= cikis_km)
);

CREATE TABLE bakim_kaydi (
    bakim_id         INTEGER PRIMARY KEY,
    arac_id          INTEGER       NOT NULL REFERENCES arac(arac_id),
    bakim_tarihi     DATE          NOT NULL,
    bakim_turu       VARCHAR(30)   NOT NULL
        CHECK (bakim_turu IN ('Periyodik', 'Ariza', 'Lastik', 'Muayene')),
    aciklama         VARCHAR(250)  NOT NULL,
    maliyet          DECIMAL(10,2) NOT NULL CHECK (maliyet >= 0),
    sonraki_bakim_km INTEGER       NOT NULL CHECK (sonraki_bakim_km > 0)
);
