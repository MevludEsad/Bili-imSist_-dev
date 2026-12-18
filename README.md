# FiloYönet – Kurumsal Araç Filosu Talep, Görevlendirme ve Bakım Takip Sistemi

Bu depo, **Bilişimde Sistem Analizi ve Tasarımı** dersi kapsamında hazırlanan **FiloYönet** sistem analizi, tasarımı, diyagramları, ekran istemleri ve veritabanı betiklerini içerir.

## Proje Özeti
- **Kurum (Kurgusal):** Anadolu Saha Mühendisliği ve Altyapı A.Ş.
- **Kapsam:** 5 ilişkisel varlık (`PERSONEL`, `ARAC`, `ARAC_TALEBI`, `GOREV_KAYDI`, `BAKIM_KAYDI`) ve 3 kullanıcı rolü (`Personel`, `FiloSorumlusu`, `Yonetici`).
- **Amaç:** Kurumsal araç talep, onay/tahsis, teslim-iade (km/yakıt/hasar) ve periyodik bakım süreçlerini dijitalleştirerek araç çakışmalarını sıfırlamak, bakım gecikmelerini önlemek ve yönetime anlık kullanım/maliyet raporu sunmak.

## Klasör Yapısı
```text
.
├── README.md
├── rapor/
│   └── sistem-tasarim-dosyasi.md
├── diyagramlar/
│   ├── 01-gantt.mmd
│   ├── 02-ifad.mmd
│   ├── 03-vad-baglam.mmd
│   ├── 04-vad-duzey1.mmd
│   ├── 05-er-diyagrami.mmd
│   ├── 06-akis-cizelgesi.mmd
│   └── 07-ekran-hiyerarsisi.mmd
├── ekranlar/
│   └── STITCH-ISTEMLERI.md
└── veritabani/
    ├── 01-tablolar.sql
    ├── 02-ornek-veri.sql
    └── 03-sorgular.sql
```

## Veritabanını Yerelde Çalıştırma (SQLite)
```bash
sqlite3 filoyonet.db < veritabani/01-tablolar.sql
sqlite3 filoyonet.db < veritabani/02-ornek-veri.sql
sqlite3 -header -column filoyonet.db < veritabani/03-sorgular.sql
```

## Not
Google Stitch (`https://stitch.withgoogle.com`) üzerinden `ekranlar/STITCH-ISTEMLERI.md` dosyasındaki istemlerle üretilen ekran görüntülerini `ekranlar/` klasörüne `.png` olarak ekleyip raporu PDF'e dönüştürdükten sonra final teslimini tamamlayabilirsiniz.
