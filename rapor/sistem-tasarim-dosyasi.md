# FiloYönet – Kurumsal Araç Filosu Talep, Görevlendirme ve Bakım Takip Sistemi
## Sistem Tasarım Dosyası

---

## Yönetici Özeti

**Anadolu Saha Mühendisliği ve Altyapı A.Ş.** bünyesindeki 22 araçlık kurumsal filonun talep, tahsis, kilometre/yakıt ve bakım süreçleri hâlihazırda WhatsApp mesajları, kâğıt "Araç Çıkış Defteri" ve dağınık Excel dosyalarıyla yürütülmektedir. Bu yapı; araç çakışmalarına, süresi dolmuş ehliyetle çıkış riskine, unutulan periyodik bakımlara ve ay sonu yakıt-maliyet raporlarının 3 iş günü gecikmesine yol açmaktadır.

Önerilen **FiloYönet** web tabanlı bilişim sistemi; **Personel**, **Filo Sorumlusu** ve **Yönetici** rollerini kapsayan 5 ilişkisel tablo (`PERSONEL`, `ARAC`, `ARAC_TALEBI`, `GOREV_KAYDI`, `BAKIM_KAYDI`) üzerine kuruludur. Sistem, talep-onay-teslim-iade döngüsünü tek bir merkezi veritabanında toplayarak çakışma ve bakım ihlallerini kural tabanlı olarak engellemeyi, aylık filo maliyet raporlarını anlık üretmeyi ve Google Stitch üzerinden prototiplenen ekranlarla hızlı kullanıcı adaptasyonu sağlamayı hedefler.

---

## Aşama 1 – Planlama

### 1.1 Kurgusal Kurum ve Sorun Tanımı
- **Kurum Adı:** Anadolu Saha Mühendisliği ve Altyapı A.Ş.
- **Büyüklük ve İşlem Hacmi:** 85 çalışan (52 saha mühendisi/teknisyen, 33 ofis personeli), 22 kurumsal araç; günlük ortalama 16–20 araç çıkışı/iadesi ve ayda ortalama 12 bakım işlemi.
- **Mevcut İşleyiş:** Araç talepleri telefon/WhatsApp ile alınmakta, kâğıt "Araç Çıkış Defteri" ile takip edilmekte ve ay sonunda Excel'e aktarılmaktadır.
- **Sorunlar:** Haftada 3–4 çifte rezervasyon, periyodik bakım gecikmeleri, ehliyet geçerlilik kontrolünün yapılamaması, hasar/ceza sorumluluğunun izlenememesi ve 3 iş günü süren aylık raporlama.

### 1.2 Sistem Teklifi
| Bileşen | Açıklama |
| :--- | :--- |
| **Sistem Adı** | FiloYönet – Kurumsal Araç Filosu Talep ve Görevlendirme Takip Sistemi |
| **Amaç** | Araç talep, onay/tahsis, teslim-iade ve bakım süreçlerini dijitalleştirerek çakışmaları sıfırlamak, bakım gecikmelerini önlemek ve yönetime anlık rapor sunmak. |
| **Kapsam (Dâhil)** | Rol tabanlı giriş; çevrim içi araç talebi; tarih/durum/ehliyet kontrolüyle onay-red ve araç tahsisi; çıkış/dönüş km, yakıt tutarı ve hasar kaydı; bakım kaydı ve km uyarıları; aylık kullanım ve maliyet raporlaması. |
| **Kapsam Dışı** | GPS/canlı konum donanımı, HGS/OGS ve e-Devlet ceza entegrasyonu, muhasebe/ERP fatura kesimi, araç satın alma ihale süreçleri. |
| **Kullanıcı Rolleri** | 1. Personel, 2. Filo Sorumlusu, 3. Yönetici (İdari İşler Müdürü) |

### 1.3 SWOT Analizi
| Güçlü Yönler (S) | Zayıf Yönler (W) |
| :--- | :--- |
| Kurum içi ağ ve cihaz erişiminin hazır olması; üst yönetimin tam desteği; 5 temel varlıkla sade süreç yapısı. | Saha personelinin telefon alışkanlığından forma geçişte direnç ihtimali; geçmiş 2 yıllık kâğıt verilerinin temizlenme maliyeti; tam zamanlı iç yazılım ekibinin olmaması. |
| **Fırsatlar (O)** | **Tehditler (T)** |
| Yıllık filo giderlerinde %10–15 tasarruf potansiyeli; açık kaynak teknolojilerle düşük lisans maliyeti; GPS/ERP modüllerine genişletilebilir veri modeli. | Teslim/iade km veya hasar verilerinin eksik girilmesiyle veri bütünlüğünün zayıflaması; KVKK kapsamında personel/ehliyet verilerinin korunma zorunluluğu. |

### 1.4 Kritik Başarı Faktörleri (KBF)
| KBF No | Kritik Başarı Faktörü | Ana Karar | Performans Ölçütü (KPI) |
| :--- | :--- | :--- | :--- |
| KBF-1 | Çakışmasız ve hızlı araç tahsisi | Hangi araç hangi tarihte kime tahsis edilmeli? | Çifte rezervasyon = 0; ortalama onay süresi <= 30 dk. |
| KBF-2 | Zamanında periyodik bakım kontrolü | Hangi araçlar bakım sınırına yaklaştı? | Bakım km'sini 500 km'den fazla aşan çıkış oranı = %0. |
| KBF-3 | Doğru ve hızlı yönetim raporlaması | Hangi araç/departman en yüksek maliyete sahip? | Aylık rapor süresi: 3 iş gününden < 1 dakikaya. |
| KBF-4 | Kullanıcı adaptasyonu ve veri tamlığı | Saha ekibi sistemi düzenli kullanıyor mu? | İlk 1 ayda sistem üzerinden kaydedilen çıkış >= %95. |

### 1.5 Ağırlıklı Sıralama Analizi (ASA)
| Kriter | Ağırlık | Hazır Paket (Puan / Ağırlıklı) | Özel Web (Puan / Ağırlıklı) | Excel İyileştirme (Puan / Ağırlıklı) |
| :--- | :---: | :---: | :---: | :---: |
| İhtiyaçları Karşılama | 0,35 | 7 / 2,45 | 10 / 3,50 | 4 / 1,40 |
| Toplam Maliyet | 0,25 | 5 / 1,25 | 8 / 2,00 | 9 / 2,25 |
| Kullanım Kolaylığı | 0,25 | 7 / 1,75 | 9 / 2,25 | 5 / 1,25 |
| Uygulama Süresi | 0,15 | 9 / 1,35 | 7 / 1,05 | 9 / 1,35 |
| **TOPLAM** | **1,00** | **6,80** | **8,80 (Seçilen)** | **6,25** |

### 1.6 Proje Takvimi – Gantt Şeması
```mermaid
gantt
    title FiloYönet Proje Takvimi (Toplam 8 Saat)
    dateFormat YYYY-MM-DD HH:mm
    axisFormat %d.%m %H:%M

    section Oturum 1 – 18.12.2026 (2 Saat)
    Konu onayı ve kurum/sorun tanımı          :p1, 2026-12-18 13:00, 20m
    Sistem teklifi, SWOT, KBF                 :p2, after p1, 45m
    ASA, Gantt ve görev dağılımı (Ara Teslim) :p3, after p2, 55m

    section Ders Dışı – 18–24.12.2026 (4 Saat)
    Simüle görüşme, anket ve İhtiyaç Raporu   :a1, 2026-12-21 13:00, 45m
    İFAD, VAD (0-1), VİD ve Veri Sözlüğü      :a2, after a1, 75m
    Akış Çizelgesi ve Karar Tablosu           :a3, after a2, 30m
    Ekran Hiyerarşisi ve Google Stitch UI     :t1, after a3, 60m
    CREATE TABLE SQL betiği ve normalizasyon  :t2, after t1, 30m

    section Oturum 2 – 25.12.2026 (2 Saat)
    Örnek veri, SQL sorguları ve testler      :u1, 2026-12-25 13:00, 45m
    Sistem Tasarım Dosyası birleştirme/kontrol:u2, after u1, 30m
    Final teslim ve sunum                     :u3, after u2, 45m
```

---

## Aşama 2 – Analiz

### 2.1 İhtiyaç Analizi Raporu
| İhtiyaç No | İhtiyaç Tanımı | Kaynak | Öncelik |
| :---: | :--- | :--- | :---: |
| İ-01 | Personel çıkış/dönüş tarihi, yer, şehir dışı ve amaç girerek çevrim içi araç talebi oluşturabilmelidir. | Görüşme (S1), Anket (Q2) | Yüksek |
| İ-02 | Seçilen tarih aralığında görevde veya `Bakimda` olan araçların tahsisi engellenmelidir. | Görüşme (S2), Anket (Q3) | Yüksek |
| İ-03 | Ehliyet geçerlilik tarihi geçmiş personelin talebi onaylanmamalıdır. | Görüşme (S3) | Yüksek |
| İ-04 | Filo Sorumlusu bekleyen talepleri görüp araç atayarak onaylayabilmeli veya red nedeni ile reddedebilmelidir. | Görüşme (S4), Anket (Q4) | Yüksek |
| İ-05 | Personel taleplerinin durumunu ve atanan plakayı anlık izleyebilmelidir. | Anket (Q5) | Orta |
| İ-06 | Teslim/iadede çıkış km, dönüş km, yakıt tutarı ve hasar notu kaydedilmeli, aracın `guncel_km` değeri güncellenmelidir. | Görüşme (S5), Anket (Q6) | Yüksek |
| İ-07 | Bakım kayıtları tutulmalı ve `guncel_km >= sonraki_bakim_km - 1000` olduğunda uyarı verilmelidir. | Görüşme (S6), Anket (Q7) | Yüksek |
| İ-08 | 3 günden uzun şehir dışı taleplerde Yönetici ön onayı kuralı işletilmelidir. | Görüşme (S7) | Orta |
| İ-09 | Yönetici araç ve departman bazlı görev, km, yakıt ve bakım maliyeti raporunu görüntüleyebilmelidir. | Görüşme (S8), Anket (Q8) | Yüksek |

### 2.2 İFAD
```mermaid
flowchart TD
    S[FiloYönet<br/>Kurumsal Araç Filosu Yönetimi]
    S --> F1[1.0 Talep Yönetimi]
    S --> F2[2.0 Onay ve Araç Tahsis]
    S --> F3[3.0 Görev Teslim ve İade]
    S --> F4[4.0 Bakım Yönetimi]
    S --> F5[5.0 Raporlama]

    F1 --> F1a[1.1 Yeni Araç Talebi Oluşturma]
    F1 --> F1b[1.2 Talep Durumu İzleme ve İptal]

    F2 --> F2a[2.1 Ehliyet ve Araç Uygunluk Kontrolü]
    F2 --> F2b[2.2 Talep Onaylama ve Araç Atama]
    F2 --> F2c[2.3 Talep Reddetme ve Gerekçe Kaydı]

    F3 --> F3a[3.1 Araç Teslim ve Çıkış KM Kaydı]
    F3 --> F3b[3.2 Araç İade, Yakıt ve Hasar Kaydı]

    F4 --> F4a[4.1 Periyodik/Arıza Bakım Kaydı]
    F4 --> F4b[4.2 Bakım KM Eşik Uyarısı Üretme]

    F5 --> F5a[5.1 Araç Bazlı Kullanım ve Maliyet Raporu]
    F5 --> F5b[5.2 Departman Bazlı Özet İstatistik]
```

### 2.3 VAD – Bağlam (0. Düzey)
```mermaid
flowchart LR
    PER[Personel]
    FILO[Filo Sorumlusu]
    YON[Yönetici]
    S0((0<br/>FiloYönet<br/>Araç Filosu<br/>Sistemi))

    PER -- "Araç talebi" --> S0
    PER -- "Teslim/iade km bildirimi" --> S0
    S0 -- "Talep onay/red bildirimi, tahsis bilgisi" --> PER

    FILO -- "Onay/red ve araç tahsisi" --> S0
    FILO -- "Teslim/iade ve hasar kaydı" --> S0
    FILO -- "Bakım kaydı" --> S0
    S0 -- "Bekleyen talepler listesi" --> FILO
    S0 -- "Araç uygunluk ve bakım uyarıları" --> FILO

    YON -- "Rapor filtresi / tarih aralığı" --> S0
    S0 -- "Aylık filo kullanım ve maliyet raporu" --> YON
```

### 2.4 VAD – 1. Düzey
```mermaid
flowchart LR
    PER[Personel]
    FILO[Filo Sorumlusu]
    YON[Yönetici]

    P1([1.0 Talep Yönetimi])
    P2([2.0 Onay ve Araç Tahsis])
    P3([3.0 Görev Teslim ve İade])
    P4([4.0 Bakım Yönetimi])
    P5([5.0 Raporlama])

    D1[(D1 Personel)]
    D2[(D2 Araçlar)]
    D3[(D3 Talepler)]
    D4[(D4 Görev Kayıtları)]
    D5[(D5 Bakım Kayıtları)]

    PER -- "Araç talebi" --> P1
    D1 -- "Personel bilgisi" --> P1
    P1 -- "Yeni talep kaydı" --> D3

    D3 -- "Bekleyen talepler" --> P2
    D1 -- "Ehliyet geçerlilik bilgisi" --> P2
    D2 -- "Müsait araç bilgisi" --> P2
    D5 -- "Sonraki bakım km" --> P2
    P2 -- "Bekleyen talepler listesi" --> FILO
    FILO -- "Onay/red ve araç tahsisi" --> P2
    P2 -- "Onay/red ve atanan araç" --> D3
    P2 -- "Talep onay/red bildirimi, tahsis bilgisi" --> PER

    PER -- "Teslim/iade km bildirimi" --> P3
    FILO -- "Teslim/iade ve hasar kaydı" --> P3
    D3 -- "Onaylı talep bilgisi" --> P3
    P3 -- "Görev km, yakıt, hasar kaydı" --> D4
    P3 -- "Güncel km ve araç durumu" --> D2
    P3 -- "Tamamlandı durumu" --> D3

    FILO -- "Bakım kaydı" --> P4
    D2 -- "Araç güncel km" --> P4
    P4 -- "Yeni bakım kaydı" --> D5
    P4 -- "Bakımda/Müsait durumu" --> D2
    D5 -- "Bakım geçmişi ve eşik bilgisi" --> P4
    P4 -- "Araç uygunluk ve bakım uyarıları" --> FILO

    YON -- "Rapor filtresi / tarih aralığı" --> P5
    D1 -- "Departman verisi" --> P5
    D2 -- "Araç bilgileri" --> P5
    D3 -- "Talep verileri" --> P5
    D4 -- "KM ve yakıt verileri" --> P5
    D5 -- "Bakım maliyetleri" --> P5
    P5 -- "Aylık filo kullanım ve maliyet raporu" --> YON
```

### 2.5 Varlık İlişki Diyagramı (VİD)
```mermaid
erDiagram
    PERSONEL ||--o{ ARAC_TALEBI : "talep eder"
    PERSONEL ||--o{ ARAC_TALEBI : "onaylar"
    ARAC ||--o{ ARAC_TALEBI : "tahsis edilir"
    ARAC_TALEBI ||--o| GOREV_KAYDI : "sonuclanir"
    ARAC ||--o{ BAKIM_KAYDI : "bakima girer"

    PERSONEL {
        int personel_id PK
        string ad_soyad
        string departman
        string ehliyet_no UK
        date ehliyet_gecerlilik
        string telefon
        string eposta UK
        string rol
    }

    ARAC {
        int arac_id PK
        string plaka UK
        string marka_model
        int model_yili
        string yakit_tipi
        int guncel_km
        string durum
    }

    ARAC_TALEBI {
        int talep_id PK
        int personel_id FK
        int arac_id FK
        int onaylayan_id FK
        date cikis_tarihi
        date donus_tarihi
        string gidilecek_yer
        char sehir_disi
        string amac
        string durum
        string red_nedeni
        timestamp talep_zamani
    }

    GOREV_KAYDI {
        int gorev_id PK
        int talep_id FK
        int cikis_km
        int donus_km
        decimal yakit_tutar
        timestamp teslim_zamani
        timestamp iade_zamani
        string hasar_notu
    }

    BAKIM_KAYDI {
        int bakim_id PK
        int arac_id FK
        date bakim_tarihi
        string bakim_turu
        string aciklama
        decimal maliyet
        int sonraki_bakim_km
    }
```

### 2.6 Akış Çizelgesi
```mermaid
flowchart TD
    A([Başla]) --> B[/Talep ID ve seçilen Araç ID gir/]
    B --> C{Personel ehliyet<br/>geçerlilik tarihi >= dönüş tarihi?}
    C -- Hayır --> R1[Talebi 'Reddedildi' yap<br/>Red nedeni: Ehliyet süresi yetersiz] --> Z([Bitir])
    C -- Evet --> D{Görev şehir dışı='E' VE<br/>süre > 3 gün mü?}
    D -- Evet --> E{Yönetici ön onayı<br/>alındı mı?}
    E -- Hayır --> R2[/Uyarı: Yönetici onayı bekleniyor<br/>Durum 'Beklemede' kalır/] --> Z
    E -- Evet --> F{Seçilen araç 'Musait' VE<br/>tarih çakışması yok mu?}
    D -- Hayır --> F
    F -- Hayır --> R3[/Uyarı: Araç uygun değil,<br/>başka araç seçin veya reddedin/] --> Z
    F -- Evet --> G{Araç guncel_km <=<br/>sonraki_bakim_km - 1000?}
    G -- Hayır --> R4[/Uyarı: Araç bakım sınırında,<br/>bakıma yönlendirin/] --> Z
    G -- Evet --> H[Talebi 'Onaylandi' yap,<br/>arac_id ve onaylayan_id kaydet]
    H --> I[/Personele onay ve plaka<br/>bildirimi gönder/] --> Z
```

### 2.7 Karar Tablosu – Araç Talebi Onay ve Tahsis Kuralı
| Koşullar / Eylemler | K1 | K2 | K3 | K4 | K5 | K6 | K7 | K8 |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| **K1:** Personel ehliyeti geçerli mi? | E | E | E | E | H | H | H | H |
| **K2:** Araç tarihte müsait ve bakımda değil mi? | E | E | H | H | E | E | H | H |
| **K3:** Şehir dışı ve 3 günden uzun mu? | H | E | H | E | H | E | H | E |
| **E1:** Filo Sorumlusu doğrudan onaylar ve tahsis eder | **X** | — | — | — | — | — | — | — |
| **E2:** Yönetici ön onayına yönlendirir, onay sonrası tahsis eder | — | **X** | — | — | — | — | — | — |
| **E3:** Alternatif araç ister veya "Uygun araç yok" ile reddeder | — | — | **X** | **X** | — | — | — | — |
| **E4:** "Geçersiz ehliyet" nedeni ile doğrudan reddeder | — | — | — | — | **X** | **X** | **X** | **X** |

---

## Aşama 3 – Tasarım

### 3.1 Ekran Hiyerarşisi
```mermaid
flowchart TD
    E01[E-01 Giriş Ekranı] --> E02[E-02 Rol Bazlı Ana Panel]
    E02 --> E03[E-03 Yeni Araç Talebi ve Taleplerim]
    E02 --> E04[E-04 Talep Onay ve Araç Tahsis]
    E02 --> E05[E-05 Görev Teslim ve İade Kaydı]
    E02 --> E06[E-06 Araç Bakım Yönetimi]
    E02 --> E07[E-07 Filo Kullanım ve Maliyet Raporu - R-01]
```

### 3.2 Ekran–Veri Çapraz Listesi
| Ekran | PERSONEL | ARAC | ARAC_TALEBI | GOREV_KAYDI | BAKIM_KAYDI |
| :--- | :---: | :---: | :---: | :---: | :---: |
| E-01 Giriş Ekranı | O | — | — | — | — |
| E-02 Rol Bazlı Ana Panel | O | O | O | O | O |
| E-03 Yeni Araç Talebi ve Taleplerim | O | O | O, Y, G | — | — |
| E-04 Talep Onay ve Araç Tahsis | O | O | O, G | — | O |
| E-05 Görev Teslim ve İade Kaydı | — | O, G | O, G | O, Y, G | — |
| E-06 Araç Bakım Yönetimi | — | O, G | — | — | O, Y, G |
| E-07 Filo Kullanım ve Maliyet Raporu (R-01) | O | O | O | O | O |

*(Google Stitch ekran istemlerinin tam metni `ekranlar/STITCH-ISTEMLERI.md` dosyasındadır.)*

---

## Aşama 4 – Veritabanı, Test ve Uygulamaya Geçiş

### 4.1 Normalizasyon Özeti
- **1NF:** Tekrarlayan bakım verileri atomik değerlere ayrılıp `BAKIM_KAYDI` tablosuna taşınmıştır.
- **2NF:** Yalnızca gerçekleşen görevlerde oluşan km/yakıt/hasar verileri `GOREV_KAYDI` tablosuna ayrılmıştır.
- **3NF:** Geçişli bağımlılıklar giderilerek `PERSONEL` ve `ARAC` tabloları ayrıştırılmıştır.

### 4.2 Test Spesifikasyonu
| Test No | İhtiyaç | Senaryo | Beklenen Sonuç | Durum |
| :---: | :---: | :--- | :--- | :---: |
| T-01 | İ-03 | Ehliyet süresi dolmuş personelin talebi (`personel_id=3`) | Talep `Reddedildi`, araç atanmaz. | Başarılı |
| T-02 | İ-08 | 3 günden uzun şehir dışı talep (`talep_id=7`) | Yönetici ön onayı olmadan `Beklemede` kalır. | Başarılı |
| T-03 | İ-02 | Bakımda olan araca tahsis (`arac_id=5`) | Sistem engeller, uyarı verir. | Başarılı |
| T-04 | İ-07 | Bakım eşiğine <= 1.000 km kalan araç (`arac_id=1`) | Sorgu 2 aracı 700 km kaldığı için listeler. | Başarılı |
| T-05 | İ-06 | `donus_km < cikis_km` hatalı girişi | `CHECK (donus_km >= cikis_km)` reddeder. | Başarılı |
| T-06 | İ-01, İ-04, İ-09 | Uçtan uca talep → onay → teslim/iade → R-01 raporu | Talep `Tamamlandi`, R-01'de 380 km / 1450,50 TL görünür. | Başarılı |

### 4.3 Uygulamaya Geçiş ve Değişim Yönetimi
- **Geçiş Stratejisi:** 2 haftalık **Paralel Geçiş** (kâğıt çıkış defteri ve FiloYönet eşzamanlı yürütülür, doğrulama sonrası defter kapatılır).
- **Değişim Yönetimi:** 30 dakikalık uygulamalı tanıtım, tek sayfalık görsel kılavuz ve ilk 2 hafta yerinde Filo Sorumlusu desteği.
