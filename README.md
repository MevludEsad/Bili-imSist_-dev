# Kurumsal Araç Filo ve Sefer Yönetim Sistemi (Toros Enerji A.Ş.)

- **Ders:** Bilişim Sistemleri ve Teknolojileri Bölümü – Sistem Analizi ve Tasarımı Dönem Sonu Ödevi
- **Kurgusal Kurum:** Toros Enerji ve Saha Hizmetleri A.Ş. (Adana merkezli enerji saha bakım şirketi; 140 çalışan, 28 saha aracı)
- **Hazırlayan:** *(Mevlüd Esad BAYRAKLI / 2501022015)*
- **Teslim Tarihi:** 19.12.2026

## Sistemin Kısa Tanımı
Bu proje; saha operasyonlarında kullanılan kurumsal araçların talep, onay, çıkış-dönüş kilometre ve yakıt takibi ile periyodik bakım süreçlerini kâğıt fiş, WhatsApp ve dağınık Excel çizelgelerinden çıkarıp bütünleşik bir veritabanı ve web arayüzüne taşıyan **Kurumsal Araç Filo ve Sefer Yönetim Sistemi**nin sistem analizi, tasarımı, Mermaid diyagramları, Google Stitch ekran istemleri ve SQLite veritabanı uygulamasını içerir.

## Klasör Yapısı
```text
Bili-imSist_-dev/
├── README.md
├── rapor/
│   ├── sistem-tasarim-dosyasi.md      # Ana Sistem Tasarım Dosyası (Çizelge 7.1 yapısı)
│   └── sistem-tasarim-dosyasi.html    # Tarayıcıda Mermaid diyagramlarıyla PDF'e yazdırılabilir sürüm
├── diyagramlar/
│   ├── 01-gantt.mmd                   # Proje takvimi (Mermaid Gantt)
│   ├── 02-ifad.mmd                    # İş Fonksiyonları Ayrıştırma Diyagramı (3 düzey)
│   ├── 03-vad-baglam.mmd              # Veri Akış Diyagramı – Bağlam (0. düzey)
│   ├── 04-vad-duzey1.mmd              # Veri Akış Diyagramı – 1. düzey
│   ├── 05-er-diyagrami.mmd            # Varlık İlişki Diyagramı (5 varlık, crow's foot)
│   ├── 06-akis-cizelgesi.mmd          # Talep onay ve araç atama algoritması
│   └── 07-ekran-hiyerarsi.mmd         # Ekran Hiyerarşi Diyagramı (E-01 .. E-06)
├── ekranlar/
│   ├── README.md                      # Stitch PNG kayıt yönergesi
│   └── stitch-istemleri.md            # https://stitch.google.com/ için kopyala-yapıştır ekran istemleri
└── veritabani/
    ├── 01-tablolar.sql                # SQLite / ANSI SQL CREATE TABLE betiği
    ├── 02-ornek-veri.sql              # Her tabloda en az 5 tutarlı örnek kayıt
    └── 03-sorgular.sql                # JOIN, GROUP BY, R-01 raporu ve karar dalı sorguları
```

## Kullanım Adımları
1. **Diyagramları Görüntüleme:** `diyagramlar/*.mmd` dosyalarını [mermaid.live](https://mermaid.live/) üzerinde açıp PNG/SVG olarak dışa aktarabilir veya `rapor/sistem-tasarim-dosyasi.html` dosyasını tarayıcıda açarak tüm diyagramları canlı izleyebilirsiniz.
2. **UI Tasarımı (Google Stitch):** `ekranlar/stitch-istemleri.md` dosyasındaki `E-01` .. `E-06` istemlerini sırayla [stitch.google.com](https://stitch.google.com/) üzerine yapıştırıp ekranları üretin ve PNG çıktılarını `ekranlar/` klasörüne kaydedin.
3. **PDF Teslimi:** `rapor/sistem-tasarim-dosyasi.html` dosyasını tarayıcıda açıp `Ctrl+P` → **PDF olarak kaydet** seçeneğiyle A4 formatında `rapor/sistem-tasarim-dosyasi.pdf` çıktısını alabilirsiniz.
