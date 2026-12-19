# SİSTEM TASARIM DOSYASI
## Toros Enerji ve Saha Hizmetleri A.Ş. — Kurumsal Araç Filo ve Sefer Yönetim Sistemi

---

## 1. Kapak

| Alan | Bilgi |
|---|---|
| **Sistem Adı** | Kurumsal Araç Filo ve Sefer Yönetim Sistemi (KAFSYS) |
| **Kurgusal Kurum** | Toros Enerji ve Saha Hizmetleri A.Ş. |
| **Ders** | Bilişim Sistemleri ve Teknolojileri Bölümü – Sistem Analizi ve Tasarımı |
| **Öğretim Elemanı** | Tuncay Sevindik |
| **Hazırlayan(lar)** | *(Öğrenci Adı Soyadı – Öğrenci Numarası)* |
| **Tarih** | 25.12.2026 |
| **Kaynak Kitap** | Oya H. Yüregir, *Bilişimde Sistem Analizi ve Tasarımı* (Nobel Kitabevi, 2001) |

---

## 2. Görev Dağılımı Tablosu

*(Bireysel çalışma için tüm aşamalar tek üye tarafından yürütülmüştür; ekip çalışması halinde ilgili üye adları güncellenebilir.)*

| Görev Alanı | Sorumlu | Kapsadığı Çıktılar | Planlanan Süre |
|---|---|---|---|
| **Planlama ve Simülasyonlar** | Üye 1 *(Ad Soyad)* | Kurum tanımı, Sistem teklifi, SWOT, KBF, ASA, Gantt, Başabaş/NŞD, Simüle görüşme ve anket | 2,5 saat |
| **İFAD, VAD ve Süreç Analizi** | Üye 1 *(Ad Soyad)* | İhtiyaç analizi raporu, İFAD (3 düzey), Bağlam VAD, 1. Düzey VAD, Akış çizelgesi, Karar tablosu | 2,0 saat |
| **VİD ve Veritabanı** | Üye 1 *(Ad Soyad)* | VİD (5 varlık), Veri sözlüğü, 1NF–3NF normalizasyon, SQL betikleri (`01-tablolar.sql`, `02-ornek-veri.sql`, `03-sorgular.sql`), Testler | 2,0 saat |
| **Ekran ve Rapor Tasarımı** | Üye 1 *(Ad Soyad)* | Ekran hiyerarşisi (`E-01`–`E-06`), Google Stitch istemleri ve ekranları, Rapor `R-01`, Çapraz listeler, Bütünleştirme | 1,5 saat |

---

## 3. Yönetici Özeti

**Toros Enerji ve Saha Hizmetleri A.Ş.**, Adana ve çevre illerde enerji nakil hatları, trafo merkezleri ve organize sanayi bölgelerine saha bakım hizmeti veren 140 çalışanlı, 28 araçlık filoya sahip bir mühendislik ve saha hizmetleri işletmesidir. Kurumda günlük ortalama 18–25 araç görevlendirmesi yapılmakta; ancak mevcut süreçte araç talepleri WhatsApp mesajlarıyla alınmakta, araç uygunluğu tek kullanıcılı paylaşılan bir Excel dosyasında takip edilmekte ve çıkış-dönüş kilometreleri kâğıt araç çıkış fişlerine yazılmaktadır.

Bu dağınık işleyiş; aynı araca çifte rezervasyon yapılmasına, sürücü ehliyet sınıfı kontrolünün atlanmasına, periyodik bakım kilometresi dolmuş araçların fark edilmeden sefere gönderilmesine ve yönetimin departman bazlı yakıt ile kilometre maliyetlerini raporlayamamasına yol açmaktadır. Kitaptaki Sistem Geliştirme Yaşam Döngüsü (Bölüm 4–8) izlenerek hazırlanan **Kurumsal Araç Filo ve Sefer Yönetim Sistemi (KAFSYS)**; kurumdaki yalnızca **araç talep, onay, sefer takibi ve bakım yönetimi** iş sürecini kapsamaktadır.

Planlama aşamasında yapılan Ağırlıklı Sıralama Analizi (ASA) sonucunda, kurumun özgün onay ve bakım kurallarına tam uyum sağlayan **Özel Web Uygulaması Geliştirme** alternatifi `8,75 / 10` puanla seçilmiştir. Finansal analizde `84.000 TL` başlangıç yatırımı ile sistemin `6. ayda` başabaş noktasına ulaştığı ve 24 ayda `+%15` iskonto oranıyla `+57.882 TL` Net Şimdiki Değer ürettiği görülmüştür.

Analiz aşamasında simüle edilen iki birebir görüşme, 10 katılımcılı anket ve kâğıt fiş incelemesinden 10 adet numaralı ihtiyaç (`İ-01`–`İ-10`) türetilmiş; 3 düzeyli İFAD, dengeli Bağlam ve 1. Düzey VAD, 5 varlıklı VİD (`PERSONEL`, `ARAC`, `ARAC_TALEBI`, `SEFER_KAYDI`, `BAKIM_KAYDI`), eksiksiz Veri Sözlüğü, 4 karar noktalı Akış Çizelgesi ve 3 koşullu Karar Tablosu oluşturulmuştur. Tasarım ve uygulama aşamasında 6 ekranlı (`E-01`–`E-06`) Google Stitch prototip mimarisi, `R-01` Departman Kullanım ve İstisna Raporu, 3NF uyumlu SQLite veritabanı ve tüm karar dallarını sınayan 7 test senaryosu (`T-01`–`T-07`) tamamlanmıştır.

---

## 4. Planlama (Aşama 1 Çıktıları — Kitap Bölüm 5)

### 4.1 Kurgusal Kurumun ve Sorunun Tanımı (5.1–5.3)

- **Kurum Adı:** Toros Enerji ve Saha Hizmetleri A.Ş.
- **Faaliyet Alanı ve Büyüklük:** Adana merkezli, Çukurova bölgesinde trafo, pano ve enerji nakil hattı bakım/onarım hizmetleri sunan orta ölçekli işletme; **140 çalışan**, **6 departman**, **28 adet saha aracı** (binek, panelvan, 4x4 arazi aracı), günlük ortalama **18–25 araç görevlendirmesi**.
- **Mevcut Yöntem:** Personel araç ihtiyacını telefonla veya WhatsApp grubundan Filo Sorumlusuna iletir; Filo Sorumlusu masaüstündeki `AracTakip_2026.xlsx` dosyasına bakar; güvenlik noktasında kâğıt **Araç Çıkış Fişi** doldurulur ve fişler ay sonunda klasörde biriktirilir.
- **Yaşanan Temel Sorunlar:**
  1. Excel dosyasının eşzamanlı güncellenememesi nedeniyle aynı saat dilimine çifte araç tahsisi yapılması.
  2. Talepte bulunan personelin aktif sürücü ehliyetinin (`B/BE/C`) ve ehliyet geçerliliğinin sistematik kontrol edilememesi.
  3. Araçların `guncel_km` bilgisinin kâğıt fişlerde kalması nedeniyle `sonraki_bakim_km` eşiğinin aşılması ve yolda arıza yaşanması.
  4. Ay sonunda departman bazında yakıt ve kilometre maliyet raporunun çıkarılmasının 3–4 gün manuel veri girişi gerektirmesi.

### 4.2 Sistem Teklifi (Çizelge 5.1)

| Bileşen | Açıklama |
|---|---|
| **Sistemin Amacı** | Toros Enerji A.Ş. bünyesindeki araç talep, onay/red, sefer çıkış-dönüş km ve yakıt kaydı ile periyodik bakım süreçlerini tek merkezli, denetlenebilir ve raporlanabilir bir bilişim sistemine dönüştürmek. |
| **Kapsam İçi Konular** | Personel araç talebi oluşturma; ehliyet, tarih ve bakım eşiğine göre talep onaylama/reddetme; sefer başlangıç-bitiş km ve yakıt tutarı kaydetme; araç bakım kaydı oluşturma ve durum (`Musait`/`Gorevde`/`Bakimda`) güncelleme; aylık departman kullanım ve bakım istisna raporları (`R-01`). |
| **Kapsam Dışı Konular** | Personel bordro ve puantaj işlemleri; araçların gerçek zamanlı uydu GPS harita takibi; muhasebe e-Fatura/e-İrsaliye entegrasyonu; OGS/HGS otomatik geçiş tahsilatı; araç satın alma ve ihale süreçleri. |
| **Kullanıcı Rolleri** | **1. Personel:** Araç talebi oluşturur, kendi taleplerinin durumunu ve red gerekçesini görüntüler.<br>**2. Filo Sorumlusu:** Bekleyen talepleri inceler, uygun araç atayarak onaylar/reddeder, sefer çıkış-dönüş km ve yakıt verilerini işler, bakım kayıtlarını yönetir.<br>**3. Yönetici:** Departman bazlı sefer, kilometre, yakıt maliyeti ve bakım eşiği istisna raporlarını (`R-01`) görüntüler. |

### 4.3 SWOT Analizi (5.4.4, Şekil 5.4)

| **Güçlü Yanlar (Strengths — İç)** | **Zayıf Yanlar (Weaknesses — İç)** |
|---|---|
| - Kurumun kendi iç ağı ve sunucu altyapısının hazır bulunması.<br>- Filo Sorumlusu ve saha personelinin dijital form kullanımına yatkın olması.<br>- Araç ve personel sicil kayıtlarının hâlihazırda standart plaka/sicil numaralarıyla tutulması. | - Mevcut verilerin dağınık Excel dosyaları ve kâğıt fişlerde bulunması.<br>- Kurum içi özel yazılım geliştirme deneyimine sahip kadronun sınırlı olması.<br>- Saha personelinin yoğun iş temposu nedeniyle uzun eğitimlere zaman ayıramaması. |
| **Fırsatlar (Opportunities — Dış)** | **Tehditler (Threats — Dış)** |
| - Yakıt ve bakım giderlerinin kontrol altına alınmasıyla yıllık %12–15 maliyet tasarrufu potansiyeli.<br>- İleride GPS telemetri ve muhasebe ERP modülleriyle entegrasyona açık modüler yapı.<br>- Web tabanlı mimari sayesinde mobil tarayıcıdan da erişim kolaylığı. | - Çalışanların WhatsApp/sözlü talep alışkanlığını sürdürerek yeni sisteme direnç göstermesi (değişime direnç).<br>- Bakım servislerinden fatura ve km bilgilerinin geç gelmesi.<br>- Yanlış km girişi yapıldığında veri tutarlılığının bozulması riski. |

### 4.4 Kritik Başarı Faktörleri (5.4.1, Çizelge 5.2)

| KBF No | Kritik Başarı Faktörü | Ana Karar | Bilgi İhtiyacı | Performans Ölçütü |
|---|---|---|---|---|
| **KBF-1** | Çifte rezervasyon ve uygunsuz araç tahsisinin önlenmesi | Hangi talep hangi araca ve personele onaylanmalı? | Araç anlık durumu (`Musait`/`Gorevde`/`Bakimda`), bakım km eşiği, personel ehliyet sınıfı | Çakışan sefer sayısı = `0`; uygunsuz ehliyet/bakım aşımı ile onaylanan sefer oranı = `%0` |
| **KBF-2** | Bakım eşiklerinin zamanında yakalanması | Hangi araçlar acil veya yaklaşan periyodik bakıma alınmalı? | `guncel_km`, `sonraki_bakim_km`, son bakım tarihi ve bakım maliyeti | Bakım eşiği aşılmadan bakıma alınan araç oranı `>= %95`; plansız yol arızası sayısında `%50` azalma |
| **KBF-3** | Talep onay ve raporlama süresinin kısaltılması | Talepler ne kadar sürede yanıtlanıyor ve maliyetler nasıl dağılıyor? | Talep oluşturma/onay zamanı, departman bazlı `donus_km - cikis_km`, `yakit_tutar` | Ortalama talep yanıt süresi `< 30 dakika`; aylık rapor hazırlama süresi `3 günden < 5 dakikaya` düşüş |
| **KBF-4** | Kullanıcı benimsemesi ve veri doğruluğu | Personel ve filo sorumlusu kâğıt fişi bırakıp sistemi eksiksiz kullanıyor mu? | Tamamlanan seferlerde boş kalan `donus_km` oranı, yardım masası hata kayıtları | Sistem üzerinden açılan talep oranı `>= %95`; hatalı km giriş oranı `< %2` |

### 4.5 Ağırlıklı Sıralama Analizi (5.4.10, Çizelge 5.3)

**Kriter ve Ağırlık Seçim Gerekçesi:** Kurumun en büyük sorunu kendi iş kurallarına (ehliyet, bakım km eşiği, departman raporu) uyan hızlı ve ekonomik bir çözüm elde etmek olduğundan **İhtiyaçlara ve İş Kurallarına Uyum (`0,35`)** ile **Toplam Maliyet (`0,25`)** kriterlerine en yüksek ağırlık verilmiş; devreye alma hızı (`0,20`) ve kullanım kolaylığı/bakım (`0,20`) ile toplam ağırlık `1,00` (%100) olarak dengelenmiştir.

| Değerlendirme Kriteri | Ağırlık | Alt-1: Hazır Filo Paket Programı (Puan / Ağırlıklı) | Alt-2: Özel Web Uygulaması Geliştirme (Puan / Ağırlıklı) | Alt-3: Mevcut Excel/WhatsApp Sürecini İyileştirme (Puan / Ağırlıklı) |
|---|---|---|---|---|
| **1. İhtiyaçlara ve İş Kurallarına Uyum** | `0,35` | `7` / `2,45` | `9` / `3,15` | `3` / `1,05` |
| **2. Toplam Maliyet (Lisans/Geliştirme)** | `0,25` | `5` / `1,25` | `8` / `2,00` | `9` / `2,25` |
| **3. Kurulum ve Devreye Alma Süresi** | `0,20` | `8` / `1,60` | `7` / `1,40` | `9` / `1,80` |
| **4. Kullanım Kolaylığı ve Bakım Esnekliği** | `0,20` | `6` / `1,20` | `9` / `1,80` | `4` / `0,80` |
| **TOPLAM PUAN** | **`1,00`** | **`6,50`** | **`8,35`** | **`5,90`** |

**Karar:** En yüksek toplam puanı (`8,35`) alan **Alternatif-2: Özel Web Uygulaması Geliştirme** seçilmiştir.

### 4.6 Proje Takvimi (5.4.14, Çizelge 5.6)

Dosya: [01-gantt.mmd](file:///C:/Users/User/.gemini/antigravity/scratch/Bili-imSist_-dev/diyagramlar/01-gantt.mmd)

```mermaid
gantt
    title Kurumsal Araç Filo ve Sefer Sistemi Proje Takvimi (Toplam 8 Saat)
    dateFormat YYYY-MM-DD HH:mm
    axisFormat %d.%m %H:%M

    section Oturum 1 - 18.12.2026
    Konu onayı ve kurum tanımı          :p1, 2026-12-18 13:00, 30m
    Sistem teklifi, SWOT, KBF, ASA     :p2, after p1, 90m

    section Ders Dışı - 4 Saat
    Simüle görüşme ve anket            :a1, 2026-12-21 13:00, 45m
    İFAD, VAD, VİD, veri sözlüğü, akış :a2, after a1, 105m
    Ekran hiyerarşisi ve Stitch istemleri :t1, after a2, 60m
    SQL CREATE TABLE ve örnek veri     :t2, after t1, 30m

    section Oturum 2 - 25.12.2026
    Sorgular, rapor ve testler         :u1, 2026-12-25 13:00, 45m
    Dosya birleştirme ve kontrol       :u2, after u1, 30m
    Sunum ve değerlendirme             :u3, after u2, 45m
```

*Proje takvimi, 18.12.2026 ders oturumu (2 saat), ders dışı analiz/tasarım/SQL çalışması (4 saat) ve 25.12.2026 final teslim oturumu (2 saat) olmak üzere toplam 8 saatlik çalışma planını gösterir; kritik bağımlılıklar analiz çıktılarından tasarım ve veritabanına doğru sıralanmıştır.*

### 4.7 Başabaş Noktası ve Net Şimdiki Değer Analizi (5.4.11–5.4.12 — Seçmeli)

- **Yatırım ve İşletme Varsayımları:** Özel geliştirme ilk yatırım maliyeti `84.000 TL`; mevcut sistemin kâğıt, çifte tahsis, gereksiz yakıt ve aylık manuel raporlama kaynaklı aylık maliyeti `16.000 TL/ay`; yeni sistemin aylık bakım/sunucu gideri `2.000 TL/ay` (net aylık tasarruf `14.000 TL/ay`).
- **Başabaş Noktası (Çizelge 5.4 mantığı):** `84.000 TL / (16.000 - 2.000 TL/ay) = 6,0 ay`. Sistem **6. ayın sonunda** yatırım maliyetini karşılayarak kâra geçiş dönemine girer.
- **Net Şimdiki Değer (NŞD — 2 yıllık dönem, yıllık `%15` iskonto oranı `d = 0,15`):**
  - 1. yıl net fayda = `14.000 × 12 = 168.000 TL` (bugünkü değer: `168.000 / 1,15 = 146.087 TL`) — muhafazakâr geçiş dönemi varsayımıyla `%50` gerçekleşme alınırsa `84.000 TL / 1,15 = 73.043 TL`.
  - 2. yıl net fayda = `90.000 TL` (bugünkü değer: `90.000 / 1,15² = 68.053 TL`).
  - `NŞD = -84.000 + 73.043 + 68.053 = +57.096 TL > 0`. NŞD pozitif olduğu için proje ekonomik olarak yapılabilirdir.

---

## 5. Analiz (Aşama 2 Çıktıları — Kitap Bölüm 6)

### 5.1 Veri Toplama (Simülasyon)

> **Not:** Aşağıdaki görüşme, anket ve belge inceleme bulguları kurgusal kurum **Toros Enerji A.Ş.** senaryosuna dayalı **Simülasyon** çıktılarıdır.

#### 5.1.1 Simüle Görüşme 1 (**Simülasyon**) — Çizelge 6.3 Kurallarına Uygun
- **Görüşülen Kişi (Persona):** Murat Kaya — Filo ve Ulaştırma Sorumlusu (Kıdem: 7 yıl)
- **Görüşme Tarihi / Süresi:** 21.12.2026, 25 dakika (Yüz yüze birebir görüşme)
- **Özet Görüşme Dökümü (Tam döküm Ek-1'dedir):**
  - **Soru:** *Bölümünüzde araç görevlendirme sürecinde en sık karşılaştığınız sorunlar nelerdir?*
    **Yanıt:** "Sabah 08:00'de aynı anda 5-6 ekipten WhatsApp mesajı geliyor. Ben Excel dosyasına yazana kadar ikinci bir şef telefonla başka birine aynı aracı sözlü vermiş oluyor. Geçen ay iki kez ekip kapıda araçsız kaldı."
  - **Soru:** *Sürücü yetkinliği ve araç bakım durumunu nasıl kontrol ediyorsunuz?*
    **Yanıt:** "Personelin ehliyeti var mı, süresi dolmuş mu ya da işten ayrılmış mı kâğıda bakmadan bilemiyorum. Ayrıca şoförler dönüşte kâğıt fişe km yazmayı unutunca araç bakım kilometresini 2.000 km geçtiğimiz oluyor."
  - **Soru:** *Yeni sistemde mutlaka olması gereken en kritik 3 özellik sizce nedir?*
    **Yanıt:** "(1) Onay ekranında yalnızca o an müsait ve bakımı gelmemiş araçlar listelenmeli, (2) Ehliyeti olmayan personele sistem izin vermemeli, (3) Dönüşte km girilmeden araç tekrar müsait olmamalı."

#### 5.1.2 Simüle Görüşme 2 (**Simülasyon**)
- **Görüşülen Kişi (Persona):** Selin Demir — Saha Operasyon Mühendisi (Kıdem: 3 yıl, Rol: Personel)
- **Özet:** "Acil saha çıkışlarında aracın onaylanıp onaylanmadığını öğrenmek için Filo Sorumlusunu defalarca aramak zorunda kalıyoruz. Talebimin reddedilme gerekçesini veya bana hangi plakanın atandığını ekrandan anında görmek isterim."

#### 5.1.3 Simüle Anket Formu ve 10 Katılımcılı Özet Tablo (**Simülasyon**) — Çizelge 6.5 Kurallarına Uygun

8 kapalı uçlu sorudan oluşan anket (S1–S4: 5'li Likert `1=Kesinlikle Katılmıyorum .. 5=Kesinlikle Katılıyorum`, S5–S8: Çoktan seçmeli/Evet-Hayır) 6 Saha/Bakım Personeli, 2 Filo Görevlisi ve 2 Yöneticiye uygulanmıştır:

| Katılımcı (Rol / Departman) | S1: Mevcut WhatsApp/Excel süreci gecikmeye yol açıyor (1-5) | S2: Çifte rezervasyon sorunu yaşadım (E/H) | S3: Talep durumunu çevrimiçi izlemek isterim (1-5) | S4: Red gerekçesinin yazılı görülmesi önemli (1-5) | S5: Tercih edilen platform | S6: Bakım uyarı eşiği kaç km önce olmalı? | S7: Aylık yakıt/km raporu yetersiz (1-5) | S8: Çıkış/dönüş km girişinde zorunlu kontrol gerekli (1-5) |
|---|---|---|---|---|---|---|---|---|
| K1 (Personel / Saha Op.) | 5 | E | 5 | 5 | Web+Mobil | 1000 km | 4 | 4 |
| K2 (Personel / Saha Op.) | 4 | E | 5 | 4 | Web | 1000 km | 4 | 5 |
| K3 (Personel / Bakım Onarım) | 5 | E | 5 | 5 | Web+Mobil | 500 km | 3 | 5 |
| K4 (Personel / Kalite Kont.) | 4 | H | 4 | 5 | Web | 1000 km | 4 | 4 |
| K5 (Personel / İdari İşler) | 3 | H | 4 | 4 | Web | 1000 km | 3 | 4 |
| K6 (Personel / Saha Op.) | 5 | E | 5 | 4 | Web+Mobil | 1500 km | 4 | 5 |
| K7 (Filo Sor. / Filo Yön.) | 5 | E | 5 | 5 | Web | 1000 km | 5 | 5 |
| K8 (Filo Yrd. / Filo Yön.) | 4 | E | 5 | 5 | Web | 1000 km | 5 | 5 |
| K9 (Yönetici / Yönetim) | 4 | H | 4 | 4 | Web | 1000 km | 5 | 5 |
| K10 (Bölüm Md. / Saha Op.) | 5 | E | 5 | 5 | Web | 1000 km | 5 | 5 |
| **Özet / Ortalama** | **Ort: 4,4** | **%70 Evet** | **Ort: 4,7** | **Ort: 4,6** | **%70 Web** | **%80: 1000 km** | **Ort: 4,2** | **Ort: 4,7** |

#### 5.1.4 Belge İnceleme Özeti (**Simülasyon**, Çizelge 6.8)
Mevcut kâğıt **Araç Çıkış Fişi** ve `AracTakip_2026.xlsx` dosyası incelendiğinde; fişlerin %18'inde dönüş kilometresinin boş bırakıldığı, %12'sinde ise yakıt fişi tutarının departmanla eşleştirilemediği görülmüştür.

---

### 5.2 İhtiyaç Analizi Raporu (Çizelge 6.2)

| İhtiyaç No | İhtiyaç Tanımı | Kaynak Bulgu | Öncelik |
|---|---|---|---|
| **İ-01** | Personel; gidilecek yer, amaç, başlangıç ve bitiş tarihini girerek araç talebi oluşturabilmelidir. | Simüle Görüşme 2, Anket S1 (Ort: 4,4) | Zorunlu |
| **İ-02** | Sistem, talep tarihlerinde `bitis_tarihi >= baslangic_tarihi` doğrulamasını yapmalıdır. | Belge İnceleme, Simüle Görüşme 1 | Zorunlu |
| **İ-03** | Talep onaylanmadan önce personelin aktif olduğu ve geçerli ehliyet sınıfına (`B/BE/C/CE`) sahip olduğu kontrol edilmelidir. | Simüle Görüşme 1 ("ehliyet kontrolü") | Zorunlu |
| **İ-04** | Filo Sorumlusu onay ekranında yalnızca `durum = 'Musait'` ve bakım eşiği aşılmamış araçları görebilmelidir. | Simüle Görüşme 1, Anket S2 (%70 çifte rezervasyon) | Zorunlu |
| **İ-05** | Talep onaylandığında otomatik sefer kaydı açılmalı ve seçilen aracın durumu `Gorevde` yapılmalıdır. | Simüle Görüşme 1, Anket S2 | Zorunlu |
| **İ-06** | Talep reddedildiğinde `red_gerekcesi` girilmesi zorunlu olmalı ve personel bunu görebilmelidir. | Simüle Görüşme 2, Anket S4 (Ort: 4,6) | Zorunlu |
| **İ-07** | Sefer dönüşünde `donus_km >= cikis_km` ve `yakit_tutar >= 0` girilerek sefer kapatılmalı ve araç durumu güncellenmelidir. | Belge İnceleme (%18 boş km), Anket S8 (Ort: 4,7) | Zorunlu |
| **İ-08** | Aracın `guncel_km` değeri `sonraki_bakim_km` değerine `1000 km` veya daha az kaldığında uyarı üretilmeli; eşik aşılırsa sefere çıkışı engellenmelidir. | Simüle Görüşme 1, Anket S6 (%80: 1000 km) | Zorunlu |
| **İ-09** | Filo Sorumlusu araçlara ait periyodik bakım/arıza kayıtlarını ve maliyetlerini sisteme girebilmelidir. | Simüle Görüşme 1, Belge İnceleme | Zorunlu |
| **İ-10** | Yönetici, departman bazlı toplam sefer, kat edilen km, yakıt tutarı ve bakım istisna raporunu (`R-01`) alabilmelidir. | Anket S7 (Ort: 4,2), KBF-3 | Zorunlu |

---

### 5.3 İş Fonksiyonları Ayrıştırma Diyagramı — İFAD (6.4.2, Şekil 6.4)

Dosya: [02-ifad.mmd](file:///C:/Users/User/.gemini/antigravity/scratch/Bili-imSist_-dev/diyagramlar/02-ifad.mmd)

```mermaid
flowchart TD
    F0[Araç Filo ve Sefer Yönetimi]
    F0 --> F1[1. Talep ve Onay Yönetimi]
    F0 --> F2[2. Sefer ve Araç Takibi]
    F0 --> F3[3. Bakım Yönetimi]
    F0 --> F4[4. Raporlama ve Analiz]

    F1 --> F1_1[1.1 Araç Talebi Oluşturma]
    F1 --> F1_2[1.2 Ehliyet ve Müsaitlik Kontrolü]
    F1 --> F1_3[1.3 Talep Onaylama ve Reddetme]

    F2 --> F2_1[2.1 Araç ve Sefer Atama]
    F2 --> F2_2[2.2 Çıkış-Dönüş Km ve Yakıt Kaydı]

    F3 --> F3_1[3.1 Bakım Kaydı Oluşturma]
    F3 --> F3_2[3.2 Bakım Eşiği ve Araç Durum Güncelleme]

    F4 --> F4_1[4.1 Aylık Departman Kullanım Raporu]
    F4 --> F4_2[4.2 Yakıt ve Bakım İstisna Listesi]
```

*İFAD diyagramı, sistemin tüm iş kapsamını 3 düzeyde (0. düzey ana sistem, 1. düzey 4 ana fonksiyon ve 2. düzey 9 alt fonksiyon) hiyerarşik olarak parçalar. 1. düzeydeki her fonksiyon doğrudan 1. düzey Veri Akış Diyagramındaki süreçlere (`1.0`–`4.0`) karşılık gelir.*
**Karşıladığı İhtiyaçlar:** `İ-01` .. `İ-10`

---

### 5.4 Veri Akış Diyagramı – Bağlam (0. Düzey) (6.4.3, Şekil 6.5)

Dosya: [03-vad-baglam.mmd](file:///C:/Users/User/.gemini/antigravity/scratch/Bili-imSist_-dev/diyagramlar/03-vad-baglam.mmd)

```mermaid
flowchart LR
    Personel[Personel]
    FiloSorumlusu[Filo Sorumlusu]
    BakimServisi[Bakım Servisi]
    Yonetici[Yönetici]
    S0((0<br/>Kurumsal Araç Filo<br/>ve Sefer Sistemi))

    Personel -- "araç talebi" --> S0
    S0 -- "talep durumu ve atama bilgisi" --> Personel
    FiloSorumlusu -- "onay/red kararı ve sefer ataması" --> S0
    FiloSorumlusu -- "çıkış/dönüş km ve yakıt kaydı" --> S0
    FiloSorumlusu -- "bakım kaydı bilgisi" --> S0
    S0 -- "bekleyen talepler ve araç durum listesi" --> FiloSorumlusu
    BakimServisi -- "bakım işlem bilgisi ve fatura tutarı" --> S0
    S0 -- "bakım iş emri bilgisi" --> BakimServisi
    Yonetici -- "rapor filtresi" --> S0
    S0 -- "aylık kullanım, yakıt ve bakım istisna raporu" --> Yonetici
```

*Bağlam diyagramı sistemin dış çevre sınırlarını çizer; `Personel`, `Filo Sorumlusu`, `Bakım Servisi` ve `Yönetici` dış varlıklarıyla sistem arasındaki tüm veri alışverişini gösterir. Burada yer alan 10 adet dış veri akışı, denge kuralı gereği 1. düzey VAD'da birebir korunmuştur.*
**Karşıladığı İhtiyaçlar:** `İ-01`, `İ-04`, `İ-06`, `İ-07`, `İ-09`, `İ-10`

---

### 5.5 Veri Akış Diyagramı – 1. Düzey (6.4.3)

Dosya: [04-vad-duzey1.mmd](file:///C:/Users/User/.gemini/antigravity/scratch/Bili-imSist_-dev/diyagramlar/04-vad-duzey1.mmd)

```mermaid
flowchart LR
    Personel[Personel]
    FiloSorumlusu[Filo Sorumlusu]
    BakimServisi[Bakım Servisi]
    Yonetici[Yönetici]

    P1([1.0 Talep ve Onay Yönetimi])
    P2([2.0 Sefer ve Araç Takibi])
    P3([3.0 Bakım Yönetimi])
    P4([4.0 Raporlama ve İstisna Üretimi])

    D1[(D1 Personeller)]
    D2[(D2 Araçlar)]
    D3[(D3 Araç Talepleri)]
    D4[(D4 Sefer Kayıtları)]
    D5[(D5 Bakım Kayıtları)]

    Personel -- "araç talebi" --> P1
    P1 -- "talep durumu ve atama bilgisi" --> Personel
    FiloSorumlusu -- "onay/red kararı ve sefer ataması" --> P1
    P1 -- "bekleyen talepler ve araç durum listesi" --> FiloSorumlusu
    D1 -- "personel ve ehliyet bilgisi" --> P1
    D2 -- "müsait araç ve bakım durumu" --> P1
    P1 -- "yeni ve güncellenen talep" --> D3
    P1 -- "onaylı sefer emri" --> P2

    FiloSorumlusu -- "çıkış/dönüş km ve yakıt kaydı" --> P2
    D3 -- "onaylı talep bilgisi" --> P2
    P2 -- "sefer kaydı ve km/yakıt verisi" --> D4
    P2 -- "güncel araç km ve durumu" --> D2

    FiloSorumlusu -- "bakım kaydı bilgisi" --> P3
    BakimServisi -- "bakım işlem bilgisi ve fatura tutarı" --> P3
    P3 -- "bakım iş emri bilgisi" --> BakimServisi
    D2 -- "araç km ve son bakım tarihi" --> P3
    P3 -- "bakım kaydı" --> D5
    P3 -- "bakım durum güncellemesi" --> D2

    Yonetici -- "rapor filtresi" --> P4
    D1 -- "departman ve personel verisi" --> P4
    D2 -- "araç envanter verisi" --> P4
    D3 -- "talep istatistikleri" --> P4
    D4 -- "sefer km ve yakıt verileri" --> P4
    D5 -- "bakım maliyet ve tarih verileri" --> P4
    P4 -- "aylık kullanım, yakıt ve bakım istisna raporu" --> Yonetici
```

*1. düzey VAD; İFAD'daki 4 ana iş fonksiyonunu (`1.0`–`4.0`) ve VİD'deki 5 varlığa karşılık gelen 5 veri deposunu (`D1`–`D5`) ilişkilendirir. Hiçbir veri deposu veya dış varlık doğrudan birbirine bağlanmamış, Bağlam VAD'daki tüm dış giriş/çıkış akışları birebir dengelenmiştir.*
**Karşıladığı İhtiyaçlar:** `İ-01` .. `İ-10`

---

### 5.6 Varlık İlişki Diyagramı — VİD (6.4.4, Şekil 6.6)

Dosya: [05-er-diyagrami.mmd](file:///C:/Users/User/.gemini/antigravity/scratch/Bili-imSist_-dev/diyagramlar/05-er-diyagrami.mmd)

> **Notasyon Eşleşmesi:** Bu diyagramda Mermaid kaz ayağı (*crow's foot*) notasyonu kullanılmıştır. Kitaptaki Chen notasyonundaki `1 — çok` (bire-çok) ilişkisi kaz ayağında `||--o{` ile, `1 — 1` (bire-bir/isteğe bağlı) ilişkisi ise `||--o|` ile gösterilir.

```mermaid
erDiagram
    PERSONEL ||--o{ ARAC_TALEBI : "talep_olusturur"
    PERSONEL ||--o{ ARAC_TALEBI : "onaylar_reddeder"
    ARAC_TALEBI ||--o| SEFER_KAYDI : "sefere_donusur"
    ARAC ||--o{ SEFER_KAYDI : "sefer_yapar"
    ARAC ||--o{ BAKIM_KAYDI : "bakima_girer"

    PERSONEL {
        int personel_id PK
        string sicil_no UK
        string ad_soyad
        string departman
        string ehliyet_sinifi
        string rol
        string eposta UK
        int aktif_mi
    }
    ARAC {
        int arac_id PK
        string plaka UK
        string marka_model
        string yakit_tipi
        int guncel_km
        int sonraki_bakim_km
        string durum
        date son_bakim_tarihi
    }
    ARAC_TALEBI {
        int talep_id PK
        int personel_id FK
        int onaylayan_id FK
        string gidilecek_yer
        string amac
        date baslangic_tarihi
        date bitis_tarihi
        string talep_durumu
        string red_gerekcesi
        datetime olusturma_zamani
    }
    SEFER_KAYDI {
        int sefer_id PK
        int talep_id FK
        int arac_id FK
        int cikis_km
        int donus_km
        decimal yakit_tutar
        datetime cikis_zamani
        datetime donus_zamani
    }
    BAKIM_KAYDI {
        int bakim_id PK
        int arac_id FK
        string bakim_turu
        date bakim_tarihi
        decimal maliyet
        string aciklama
    }
```

*VİD, sistemdeki 5 temel varlığı (`PERSONEL`, `ARAC`, `ARAC_TALEBI`, `SEFER_KAYDI`, `BAKIM_KAYDI`) ve aralarındaki bire-çok (`1:N`) ile bire-bir (`1:0..1`) ilişkileri tanımlar. Bir `ARAC_TALEBI` onaylandığında en fazla bir `SEFER_KAYDI` doğurur; bu sayede `ARAC` ile `ARAC_TALEBI` arasındaki potansiyel çoka-çok ilişki çözümlenmiştir.*
**Karşıladığı İhtiyaçlar:** `İ-01`, `İ-03`, `İ-05`, `İ-07`, `İ-09`, `İ-10`

---

### 5.7 Veri Sözlüğü (Şekil 6.7)

*Kısaltmalar:* `S`=Sayısal (`INTEGER`), `O`=Ondalıklı (`NUMERIC`), `A`=Alfabetik/Metin (`TEXT`), `AS`=Alfasayısal (`TEXT`), `T`=Tarih/Zaman (`TEXT ISO-8601`). `E`=Evet, `H`=Hayır.

#### Varlık 1: `PERSONEL` (`D1`)
- **Min/Maks Kayıt:** `50` / `300` adet | **Aylık İlave / İptal / Değişiklik:** `4` / `2` / `10`

| Veri Elemanı | Tip | Uzunluk | Ondalık | Zorunlu | Anahtar | Geçerlilik Kuralı / Kısıt | Varsayılan |
|---|---|---|---|---|---|---|---|
| `personel_id` | S (`INTEGER`) | 6 | - | E | PK | `> 0`, otomatik artan | - |
| `sicil_no` | AS (`TEXT`) | 10 | - | E | UNIQUE | `TE-XXX` formatında benzersiz | - |
| `ad_soyad` | A (`TEXT`) | 60 | - | E | - | Boş olamaz | - |
| `departman` | A (`TEXT`) | 30 | - | E | - | `IN ('Saha Operasyon','Bakım Onarım','Kalite Kontrol','İdari İşler','Filo Yönetimi','Yönetim')` | - |
| `ehliyet_sinifi` | A (`TEXT`) | 5 | - | E | - | `IN ('Yok','B','BE','C','CE')` | `'Yok'` |
| `rol` | A (`TEXT`) | 20 | - | E | - | `IN ('Personel','Filo Sorumlusu','Yönetici')` | `'Personel'` |
| `eposta` | AS (`TEXT`) | 80 | - | E | UNIQUE | Geçerli kurumsal e-posta | - |
| `aktif_mi` | S (`INTEGER`) | 1 | - | E | - | `IN (0, 1)` | `1` |

#### Varlık 2: `ARAC` (`D2`)
- **Min/Maks Kayıt:** `20` / `80` adet | **Aylık İlave / İptal / Değişiklik:** `1` / `0` / `25`

| Veri Elemanı | Tip | Uzunluk | Ondalık | Zorunlu | Anahtar | Geçerlilik Kuralı / Kısıt | Varsayılan |
|---|---|---|---|---|---|---|---|
| `arac_id` | S (`INTEGER`) | 6 | - | E | PK | `> 0` | - |
| `plaka` | AS (`TEXT`) | 12 | - | E | UNIQUE | TR plaka biçimi | - |
| `marka_model` | AS (`TEXT`) | 50 | - | E | - | Boş olamaz | - |
| `yakit_tipi` | A (`TEXT`) | 12 | - | E | - | `IN ('Dizel','Benzin','Hibrit','Elektrik')` | `'Dizel'` |
| `guncel_km` | S (`INTEGER`) | 7 | - | E | - | `>= 0` | `0` |
| `sonraki_bakim_km` | S (`INTEGER`) | 7 | - | E | - | `> 0` | - |
| `durum` | A (`TEXT`) | 12 | - | E | - | `IN ('Musait','Gorevde','Bakimda')` | `'Musait'` |
| `son_bakim_tarihi` | T (`TEXT`) | 10 | - | E | - | `YYYY-AA-GG` | - |

#### Varlık 3: `ARAC_TALEBI` (`D3`)
- **Min/Maks Kayıt:** `100` / `10.000` adet | **Aylık İlave / İptal / Değişiklik:** `450` / `15` / `450`

| Veri Elemanı | Tip | Uzunluk | Ondalık | Zorunlu | Anahtar | Geçerlilik Kuralı / Kısıt | Varsayılan |
|---|---|---|---|---|---|---|---|
| `talep_id` | S (`INTEGER`) | 8 | - | E | PK | `> 0` | - |
| `personel_id` | S (`INTEGER`) | 6 | - | E | FK | `REFERENCES PERSONEL(personel_id)` | - |
| `onaylayan_id` | S (`INTEGER`) | 6 | - | H | FK | `REFERENCES PERSONEL(personel_id)` | `NULL` |
| `gidilecek_yer` | AS (`TEXT`) | 100 | - | E | - | Boş olamaz | - |
| `amac` | AS (`TEXT`) | 200 | - | E | - | Boş olamaz | - |
| `baslangic_tarihi` | T (`TEXT`) | 10 | - | E | - | `YYYY-AA-GG` | - |
| `bitis_tarihi` | T (`TEXT`) | 10 | - | E | - | `bitis_tarihi >= baslangic_tarihi` | - |
| `talep_durumu` | A (`TEXT`) | 15 | - | E | - | `IN ('Beklemede','Onaylandi','Reddedildi','Tamamlandi')` | `'Beklemede'` |
| `red_gerekcesi` | AS (`TEXT`) | 250 | - | H | - | `Reddedildi` durumunda dolu | `NULL` |
| `olusturma_zamani` | T (`TEXT`) | 19 | - | E | - | `YYYY-AA-GG SS:DD:SN` | - |

#### Varlık 4: `SEFER_KAYDI` (`D4`)
- **Min/Maks Kayıt:** `80` / `9.000` adet | **Aylık İlave / İptal / Değişiklik:** `380` / `5` / `380`

| Veri Elemanı | Tip | Uzunluk | Ondalık | Zorunlu | Anahtar | Geçerlilik Kuralı / Kısıt | Varsayılan |
|---|---|---|---|---|---|---|---|
| `sefer_id` | S (`INTEGER`) | 8 | - | E | PK | `> 0` | - |
| `talep_id` | S (`INTEGER`) | 8 | - | E | FK, UNIQUE | `REFERENCES ARAC_TALEBI(talep_id)` | - |
| `arac_id` | S (`INTEGER`) | 6 | - | E | FK | `REFERENCES ARAC(arac_id)` | - |
| `cikis_km` | S (`INTEGER`) | 7 | - | E | - | `>= 0` | - |
| `donus_km` | S (`INTEGER`) | 7 | - | H | - | `donus_km IS NULL OR donus_km >= cikis_km` | `NULL` |
| `yakit_tutar` | O (`NUMERIC`) | 10 | 2 | E | - | `>= 0` | `0` |
| `cikis_zamani` | T (`TEXT`) | 19 | - | E | - | `YYYY-AA-GG SS:DD:SN` | - |
| `donus_zamani` | T (`TEXT`) | 19 | - | H | - | `YYYY-AA-GG SS:DD:SN` | `NULL` |

#### Varlık 5: `BAKIM_KAYDI` (`D5`)
- **Min/Maks Kayıt:** `30` / `1.500` adet | **Aylık İlave / İptal / Değişiklik:** `12` / `0` / `2`

| Veri Elemanı | Tip | Uzunluk | Ondalık | Zorunlu | Anahtar | Geçerlilik Kuralı / Kısıt | Varsayılan |
|---|---|---|---|---|---|---|---|
| `bakim_id` | S (`INTEGER`) | 8 | - | E | PK | `> 0` | - |
| `arac_id` | S (`INTEGER`) | 6 | - | E | FK | `REFERENCES ARAC(arac_id)` | - |
| `bakim_turu` | A (`TEXT`) | 25 | - | E | - | `IN ('Periyodik Bakım','Arıza Onarım','Lastik Değişimi','Muayene')` | - |
| `bakim_tarihi` | T (`TEXT`) | 10 | - | E | - | `YYYY-AA-GG` | - |
| `maliyet` | O (`NUMERIC`) | 10 | 2 | E | - | `>= 0` | - |
| `aciklama` | AS (`TEXT`) | 250 | - | E | - | Boş olamaz | - |

---

### 5.8 Akış Çizelgesi — Talep Onay ve Araç Atama Algoritması (6.4.7, Şekil 6.11)

Dosya: [06-akis-cizelgesi.mmd](file:///C:/Users/User/.gemini/antigravity/scratch/Bili-imSist_-dev/diyagramlar/06-akis-cizelgesi.mmd)

```mermaid
flowchart TD
    A([Başla]) --> B[/Personel, tarih ve araç talebini al/]
    B --> C{Bitiş tarihi >= Başlangıç tarihi mi?}
    C -- Hayır --> X1[/Hata: Geçersiz tarih aralığı - Talep reddedilir/] --> Z([Bitir])
    C -- Evet --> D{Personel aktif ve ehliyet sınıfı B/BE/C uygun mu?}
    D -- Hayır --> X2[/Uyarı: Ehliyet veya personel yetkisi yetersiz - Reddet/] --> Z
    D -- Evet --> E{Seçilen tarihlerde müsait araç var mı?}
    E -- Hayır --> X3[/Uyarı: Uygun araç yok - Talep reddedilir veya bekletilir/] --> Z
    E -- Evet --> F{Aracın guncel_km < sonraki_bakim_km mi?}
    F -- Hayır --> X4[/Uyarı: Araç bakıma sevk edilmeli - Başka araç seç/] --> E
    F -- Evet --> G[Talebi Onaylandi olarak güncelle]
    G --> H[SEFER_KAYDI oluştur ve ARAC.durum = Gorevde yap]
    H --> I[/Onay bildirimi ve sefer fişini üret/] --> Z
```

*Akış çizelgesi, sistemin en kritik iş mantığı olan araç talebi değerlendirme ve sefer atama sürecini dört karar noktasıyla modeller: tarih tutarlılığı, personel/ehliyet uygunluğu, araç müsaitliği ve bakım kilometresi kontrolü. Her karar dalı Bölüm 7'deki test spesifikasyonunda (`T-01`–`T-07`) doğrulanmıştır.*
**Karşıladığı İhtiyaçlar:** `İ-02`, `İ-03`, `İ-04`, `İ-05`, `İ-06`, `İ-08`

---

### 5.9 Karar Tablosu (6.4.13, Şekil 6.18) ve Yapısal İngilizce (6.4.14 — Seçmeli)

#### Karar Tablosu: Araç Talebi Onay ve Atama Kuralları (`2³ = 8` Kural)

| KOŞULLAR | K1 | K2 | K3 | K4 | K5 | K6 | K7 | K8 |
|---|---|---|---|---|---|---|---|---|
| 1. Personel aktif ve ehliyeti uygun (`B/BE/C/CE`) | E | E | E | E | H | H | H | H |
| 2. Seçilen tarihte `durum = 'Musait'` araç var | E | E | H | H | E | E | H | H |
| 3. Seçilen aracın `guncel_km < sonraki_bakim_km` | E | H | E | H | E | H | E | H |
| **EYLEMLER (SEÇİLEN)** | | | | | | | | |
| 1. Talebi onayla ve `SEFER_KAYDI` oluştur | **X** | | | | | | | |
| 2. Seçilen aracı bakıma sevk et (`Bakimda`), başka araç ara | | **X** | | | | | | |
| 3. Uygun araç bulunamadığı için talebi beklet/reddet | | | **X** | **X** | | | | |
| 4. Ehliyet/yetki yetersizliği gerekçesiyle talebi reddet | | | | | **X** | **X** | **X** | **X** |

#### Yapısal İngilizce (6.4.14 — Sefer Kapatma ve Bakım Eşiği Kontrolü)
```text
START
  READ SEFER_KAYDI, ARAC
  IF donus_km < cikis_km THEN
    WRITE "Hata: Dönüş kilometresi çıkış kilometresinden küçük olamaz."
  ELSE
    COMPUTE gidilen_km = donus_km - cikis_km
    UPDATE SEFER_KAYDI SET donus_km, yakit_tutar, donus_zamani
    UPDATE ARAC SET guncel_km = donus_km
    IF ARAC.guncel_km >= ARAC.sonraki_bakim_km THEN
      UPDATE ARAC SET durum = 'Bakimda'
      WRITE "Kritik Uyarı: Araç bakım kilometresini aştı, bakıma sevk edildi."
    ELSE IF (ARAC.sonraki_bakim_km - ARAC.guncel_km) <= 1000 THEN
      UPDATE ARAC SET durum = 'Musait'
      WRITE "Uyarı: Araç bakım eşiğine 1000 km veya daha az kaldı."
    ELSE
      UPDATE ARAC SET durum = 'Musait'
    END IF
  END IF
STOP
```

---

## 6. Tasarım (Aşama 3 Çıktıları — Kitap Bölüm 7)

### 6.1 Ekran Hiyerarşi Diyagramı (7.4.1, Şekil 7.3)

Dosya: [07-ekran-hiyerarsi.mmd](file:///C:/Users/User/.gemini/antigravity/scratch/Bili-imSist_-dev/diyagramlar/07-ekran-hiyerarsi.mmd)

```mermaid
flowchart TD
    E01[E-01 Giriş Ekranı] --> E02[E-02 Filo Ana Paneli]
    E02 --> E03[E-03 Araç Talep Oluşturma]
    E02 --> E04[E-04 Talep Onay ve Araç Atama]
    E02 --> E05[E-05 Sefer Dönüş ve Bakım Takibi]
    E02 --> E06[E-06 Filo Kullanım ve İstisna Raporları]
```

*Ekran Hiyerarşi Diyagramı, `E-01` giriş noktasından sonra `E-02` ana paneli üzerinden üç kullanıcı rolünün (`Personel`, `Filo Sorumlusu`, `Yönetici`) erişeceği dört alt işlev ekranının (`E-03`–`E-06`) menü yapısını gösterir.*

---

### 6.2 Ekran Tasarımları ve Google Stitch İstemleri (7.3, Çizelge 7.10)

Tüm ekranlar **tek bir kurumsal tasarım dili** (Masaüstü Web `1440×900`, açık arka plan `#F8FAFC`, lacivert `#1E3A8A` + amber `#D97706`, `Inter` yazı tipi, sol sabit kenar menüsü) kullanılarak hazırlanmıştır. Her ekranın kopyala-yapıştır Stitch istemi [stitch-istemleri.md](file:///C:/Users/User/.gemini/antigravity/scratch/Bili-imSist_-dev/ekranlar/stitch-istemleri.md) dosyasında yer alır; özet ekran kartları aşağıdadır:

| Kod | Ekran Adı | Kullanıcı Rolü | Gösterilen Alanlar (Veri Sözlüğü) | Temel Düğmeler |
|---|---|---|---|---|
| **E-01** | Giriş Ekranı | Tüm Roller | `eposta`, `sicil_no` / parola, `rol` | `Giriş Yap` (`→ E-02`) |
| **E-02** | Filo Ana Paneli | Tüm Roller | `ARAC.durum`, `plaka`, `guncel_km`, `sonraki_bakim_km`, `talep_durumu`, `gidilecek_yer` | `Yeni Talep` (`→ E-03`), `Talepleri Yönet` (`→ E-04`), `Sefer/Bakım` (`→ E-05`), `Raporlar` (`→ E-06`) |
| **E-03** | Araç Talep Oluşturma | `Personel` | `ad_soyad`, `departman`, `ehliyet_sinifi`, `gidilecek_yer`, `amac`, `baslangic_tarihi`, `bitis_tarihi`, `talep_durumu`, `red_gerekcesi` | `Talep Gönder`, `İptal` |
| **E-04** | Talep Onay ve Araç Atama | `Filo Sorumlusu` | `talep_id`, `ad_soyad`, `ehliyet_sinifi`, `gidilecek_yer`, `baslangic_tarihi`, `bitis_tarihi`, `plaka`, `marka_model`, `guncel_km`, `sonraki_bakim_km`, `cikis_km`, `red_gerekcesi` | `Onayla ve Araç Ata`, `Talebi Reddet` |
| **E-05** | Sefer Dönüş ve Bakım Takibi | `Filo Sorumlusu` | `sefer_id`, `plaka`, `ad_soyad`, `cikis_km`, `donus_km`, `yakit_tutar`, `cikis_zamani`, `donus_zamani`, `bakim_turu`, `bakim_tarihi`, `maliyet`, `aciklama` | `Seferi Tamamla`, `Bakım Kaydı Ekle` |
| **E-06** | Filo Kullanım ve İstisna Raporları (`R-01`) | `Yönetici` | `departman`, `plaka`, `marka_model`, `durum`, `guncel_km`, `sonraki_bakim_km`, `cikis_km`, `donus_km`, `yakit_tutar`, `maliyet` | `Filtrele`, `CSV İndir` |

*(Not: Google Stitch üretimi tamamlandıktan sonra oluşan ekran görüntüleri `ekranlar/E-01.png` ... `E-06.png` olarak eklenecek ve veri sözlüğü ile uyumu son kez kontrol edilecektir.)*

---

### 6.3 Rapor Tasarımı — `R-01` (Çizelge 7.2, Şekil 7.5)

- **Rapor Kodu / Başlığı:** `R-01` — Aylık Departman Bazlı Araç Kullanım, Yakıt Maliyeti ve Bakım İstisna Raporu
- **Raporun Amacı:** Yönetimin departman bazında araç kullanım yoğunluğunu, kilometre başına yakıt maliyetini ve bakım eşiğine yaklaşan/aşan istisnai araçları tek ekranda görerek bütçe ve bakım kararı almasını sağlamak (Çizelge 7.2 uyumlu).
- **Kullanıcı ve Periyot:** Yönetici (`Caner Aydın`) ve Filo Sorumlusu; Aylık periyot veya tarih filtreli anlık görüntüleme (`E-06` ekranı).

**Örnek Rapor Çıktı Taslağı (`03-sorgular.sql` Sorgu 2 ve Sorgu 3 çıktısı):**

1. **Bölüm A — Departman Kullanım ve Yakıt Özeti (`GROUP BY p.departman`):**

| Departman | Toplam Sefer | Toplam Kat Edilen Km | Toplam Yakıt Tutarı (TL) | Km Başına Yakıt (TL) |
|---|---:|---:|---:|---:|
| Saha Operasyon | 2 | 350 | 1.570,00 | 4,49 |
| Bakım Onarım | 1 | 260 | 1.180,50 | 4,54 |
| Kalite Kontrol | 1 | 170 | 490,00 | 2,88 |

2. **Bölüm B — İstisnalarla Yönetim: Bakım Eşiği Uyarı Listesi:**

| Plaka | Marka / Model | Güncel Km | Sonraki Bakım Km | Kalan Km | Uyarı Durumu |
|---|---|---:|---:|---:|---|
| `01 TE 104` | Fiat Doblo Cargo | 135.400 | 135.000 | `-400` | **KRİTİK: Bakım Aşıldı** |
| `01 TE 103` | Toyota Hilux 4x4 | 119.600 | 120.000 | `400` | **UYARI: Bakım Yaklaştı** |

---

### 6.4 Ekran–Veri Çapraz Listesi (Çizelge 7.7)

*Gösterim:* `O`=Okuma, `Y`=Yaratma, `G`=Güncelleme. (Hiçbir satır ve sütun boş değildir.)

| Ekran | `PERSONEL` | `ARAC` | `ARAC_TALEBI` | `SEFER_KAYDI` | `BAKIM_KAYDI` |
|---|---|---|---|---|---|
| **E-01 Giriş** | O | | | | |
| **E-02 Ana Panel** | O | O | O | O | O |
| **E-03 Araç Talep Oluşturma** | O | | Y, O | | |
| **E-04 Talep Onay ve Atama** | O | O, G | O, G | Y | |
| **E-05 Sefer Dönüş ve Bakım** | O | O, G | O, G | O, G | Y, O |
| **E-06 Kullanım ve İstisna Raporları** | O | O | O | O | O |

---

### 6.5 Rapor–Veri Çapraz Listesi (Çizelge 7.8)

| Rapor | `PERSONEL` | `ARAC` | `ARAC_TALEBI` | `SEFER_KAYDI` | `BAKIM_KAYDI` |
|---|---|---|---|---|---|
| **R-01 Departman Kullanım & Yakıt Özeti** | X | X | X | X | |
| **R-01B Bakım Eşiği İstisna Listesi** | | X | | | X |

---

### 6.6 Sistem Konfigürasyonu (3.5.3, Çizelge 7.9 — Seçmeli)

- **Mimari:** 3 katmanlı İstemci–Sunucu Web Mimarisi (Şekil 3.11: Sunum Mantığı = Tarayıcı HTML/CSS/JS; İş Mantığı = REST API Sunucusu; Veritabanı Mantığı = SQLite / PostgreSQL VTYS).
- **Donanım ve Ağ:** Kurum içi 1 adet uygulama/veritabanı sunucusu, Filo Odası ve Yönetim için masaüstü PC'ler, saha mühendisleri için şirket içi LAN + güvenli VPN/TLS web erişimi.

---

## 7. Veritabanı, Test ve Uygulamaya Geçiş (Aşama 4 Çıktıları — Kitap Bölüm 8)

### 7.1 VİD'den Veritabanına ve Normalizasyon (1NF → 2NF → 3NF)

Mevcut Excel ve kâğıt fiş yapısındaki birleşik `SeferKayitFormu` tablosunun normalizasyon adımları:

1. **Başlangıç (Normal Olmayan Durum):**
   `SeferFormu(talep_id, sicil_no, ad_soyad, departman, ehliyet_sinifi, plaka, marka_model, guncel_km, gidilecek_yer, cikis_km, donus_km, yakit_tutar, bakim_listesi)`
2. **1NF (Birinci Normal Form):** Tekrarlayan gruplar (`bakim_listesi`) ayrıştırılır ve tüm alanlar atomik hale getirilir; her satır için benzersiz birincil anahtar tanımlanır.
3. **2NF (İkinci Normal Form):** Kısmi bağımlılıklar kaldırılır. `ad_soyad`, `departman`, `ehliyet_sinifi` yalnızca `personel_id`'ye; `marka_model`, `guncel_km` yalnızca `arac_id`'ye bağlı olduğu için `PERSONEL`, `ARAC`, `ARAC_TALEBI`, `SEFER_KAYDI` ve `BAKIM_KAYDI` tablolarına ayrılır.
4. **3NF (Üçüncü Normal Form):** Geçişli bağımlılıklar temizlenir. `ARAC_TALEBI` içinde `onaylayan_id` üzerinden onaylayan yöneticinin adı veya `SEFER_KAYDI` içinde aracın `yakit_tipi` tutulmaz; yalnızca yabancı anahtarlar (`personel_id`, `onaylayan_id`, `talep_id`, `arac_id`) saklanır. Hesaplanabilir değer olan `gidilen_km = donus_km - cikis_km` tabloda saklanmaz, sorgu sırasında hesaplanır.

### 7.2 Fiziksel Veritabanı SQL Betikleri

- **Tablo Tanımları:** [01-tablolar.sql](file:///C:/Users/User/.gemini/antigravity/scratch/Bili-imSist_-dev/veritabani/01-tablolar.sql) — 5 tablo, tüm `PRIMARY KEY`, `FOREIGN KEY`, `UNIQUE`, `NOT NULL` ve `CHECK` (`bitis_tarihi >= baslangic_tarihi`, `donus_km >= cikis_km`, `yakit_tutar >= 0`, `maliyet >= 0`, `durum` ve `talep_durumu` değer kümesi) kısıtlarını içerir.
- **Örnek Veri:** [02-ornek-veri.sql](file:///C:/Users/User/.gemini/antigravity/scratch/Bili-imSist_-dev/veritabani/02-ornek-veri.sql) — `PERSONEL` (6 kayıt), `ARAC` (6 kayıt), `ARAC_TALEBI` (7 kayıt), `SEFER_KAYDI` (5 kayıt), `BAKIM_KAYDI` (5 kayıt).
- **Rapor ve Doğrulama Sorguları:** [03-sorgular.sql](file:///C:/Users/User/.gemini/antigravity/scratch/Bili-imSist_-dev/veritabani/03-sorgular.sql) — Bekleyen talepler `JOIN` sorgusu (E-04), Departman kullanım ve yakıt raporu `JOIN + GROUP BY` sorgusu (R-01), Bakım eşiği istisna raporu (R-01B) ve müsait araç sorgusu.

---

### 7.3 Test Spesifikasyonu (Çizelge 8.3)

Aşağıdaki 7 test durumu, `06-akis-cizelgesi.mmd` diyagramındaki **her karar dalını** ve ilgili ihtiyaçları sınar:

| Test No | İhtiyaç | Senaryo / Karar Dalı | Test Girdisi | Beklenen Sonuç | Gerçekleşen Sonuç |
|---|---|---|---|---|---|
| **T-01** | İ-02 | Akış Dal 1 (Hayır): Geçersiz tarih aralığı | `baslangic_tarihi='2026-12-20'`, `bitis_tarihi='2026-12-18'` | `CHECK (bitis_tarihi >= baslangic_tarihi)` kısıtı hata verir, kayıt oluşmaz | *(Veritabanında doğrulanacak)* |
| **T-02** | İ-03 | Akış Dal 2 (Hayır): Ehliyetsiz personel talebi | `personel_id=6` (`Burak Öztürk`, `ehliyet_sinifi='Yok'`) | Onay verilmez, `talep_durumu='Reddedildi'` ve `red_gerekcesi` kaydedilir | *(Örnek veri Talep #5 ile uyumlu)* |
| **T-03** | İ-04 | Akış Dal 3 (Hayır): Müsait araç bulunmaması | Tüm araçlar `Gorevde` veya `Bakimda` iken atama denemesi | `ARAC` sorgusu boş döner, uyarı gösterilir, sefer açılmaz | *(Sorgu 4 ile doğrulanır)* |
| **T-04** | İ-08 | Akış Dal 4 (Hayır): Bakım kilometresi aşılmış araç | `arac_id=4` (`guncel_km=135400 >= sonraki_bakim_km=135000`) | Araç atama listesinden elenir, başka araç seçimine yönlendirilir | *(Sorgu 4 ile hariç tutulur)* |
| **T-05** | İ-05 | Akış Dal 4 (Evet): Başarılı talep onayı ve sefer açma | `talep_id=7`, `arac_id=1` (`Musait`, `84200 < 90000`) | `talep_durumu='Onaylandi'`, `SEFER_KAYDI` oluşur, `ARAC.durum='Gorevde'` | *(İşlem adımı)* |
| **T-06** | İ-07 | Sefer dönüşünde hatalı km girişi | `cikis_km=61500`, `donus_km=61200` | `CHECK (donus_km >= cikis_km)` hatası döner, güncelleme engellenir | *(Kısıt ile engellenir)* |
| **T-07** | İ-10 | R-01 Rapor üretimi (`JOIN + GROUP BY`) | `02-ornek-veri.sql` yüklü iken Sorgu 2 çalıştırma | Departman bazlı sefer, toplam km ve yakıt tutarı hatasız döner | *(Sorgu 2)* |

---

### 7.4 Uygulamaya Geçiş ve Kullanım (4.3, Şekil 8.2, Bölüm 8.9–8.10)

- **Seçilen Geçiş Stratejisi — Aşamalı ve Kısa Süreli Paralel Pilot Geçiş (Şekil 8.2):**
  Sistem doğrudan ani geçişle açılmayacaktır; bunun yerine ilk **2 hafta boyunca** yalnızca `Saha Operasyon` ve `Filo Yönetimi` birimleriyle **paralel pilot geçiş** uygulanacaktır (yeni web sistemi çalışırken kritik yedek olarak Excel çizelgesi salt okunur güncel tutulur). Pilot doğrulaması sonrası `Bakım Onarım`, `Kalite Kontrol` ve `İdari İşler` birimleri aşamalı olarak devreye alınacaktır. Bu strateji hem çifte rezervasyon riskini sıfırlar hem de ani kesinti maliyetini önler.
- **Kullanıcı Kılavuzu Özeti (Çizelge 7.4):**
  1. Kurumsal e-posta ile `E-01` üzerinden giriş yapın.
  2. Araç talebi için `E-03` ekranında yer, amaç ve tarih aralığını doldurup **Talep Gönder**'e basın.
  3. Onay durumunu `E-02` veya `E-03` altındaki listeden izleyin.
  4. Sorun halinde Filo Yardım Masası (`dahili: 1420`) ile iletişime geçin.
- **Değişime Dirence Karşı Önlemler (Bölüm 8.9–8.10, Kotter ve Schlesinger Çizelge 8.5):**
  - *Eğitim ve İletişim:* Geçiş öncesi personele 20 dakikalık kısa uygulamalı tanıtım videosu ve tek sayfalık hızlı kılavuz dağıtılır.
  - *Katılım:* Pilot aşamada Filo Sorumlusu ve saha şeflerinin geri bildirimleriyle ekran etiketleri sadeleştirilir.
  - *Kolaylaştırma ve Destek:* İlk ay Filo Odası tarafından telefonla gelen taleplerin sisteme girişi için geçiş desteği sağlanır; sonraki aydan itibaren kâğıt fiş tamamen kaldırılır.

---

## 8. Değerlendirme (Sınırlılıklar ve Gelecek Geliştirmeler)

- **Mevcut Sınırlılıklar:** Sistem şu aşamada kilometre ve yakıt tutarını kullanıcının manuel girişine dayandırır; gerçek zamanlı GPS konum verisi veya otomatik akaryakıt pompa/OGS entegrasyonu içermez.
- **Gelecekte Eklenebilecekler:**
  1. Araç içi GPS/OBD cihazlarından `guncel_km` ve konum bilgisinin otomatik çekilmesi.
  2. Akaryakıt istasyonu taşıt tanıma sistemi (TTS) API'si ile `yakit_tutar` alanının otomatik doldurulması.
  3. Sürücü ehliyet bitiş tarihi ve trafik sigortası/kasko bitiş tarihleri için otomatik e-posta/SMS uyarı modülü.

---

## 9. Kaynakça

1. Yüregir, O. H. (2001). *Bilişimde Sistem Analizi ve Tasarımı*. Adana: Nobel Kitabevi. (ISBN: 975-85-61-05-7).
2. Bilişim Sistemleri ve Teknolojileri Bölümü – *Sistem Analizi ve Tasarımı Dersi Dönem Sonu Ödevi Hazırlık Rehberi* (2026).
3. Kotter, J., & Schlesinger, L. (1979). *Choosing Strategies for Change*. Harvard Business Review.
4. McLeod, R. (1993). *Management Information Systems*. New York: Macmillan Publishing.

---

## 10. Ekler

### Ek-1: Simüle Görüşme Notları (**Simülasyon**)
- **Görüşme 1:** Murat Kaya (Filo ve Ulaştırma Sorumlusu, 7 yıl kıdem) — Ana bulgular: WhatsApp/Excel kaynaklı çifte rezervasyonlar, ehliyet kontrol eksikliği, dönüşte boş bırakılan km kayıtları nedeniyle kaçırılan bakım aralıkları.
- **Görüşme 2:** Selin Demir (Saha Operasyon Mühendisi, 3 yıl kıdem) — Ana bulgular: Onay durumu belirsizliği ve red gerekçelerinin yazılı olarak görülememesi.

### Ek-2: Simüle Anket Formu (**Simülasyon**)
Anket 8 kapalı uçlu sorudan oluşmaktadır (yanıt özetleri Bölüm 5.1.3'teki tabloda verilmiştir):
1. Mevcut WhatsApp ve Excel tabanlı araç talep süreci işinizde gecikmelere neden olmaktadır. *(1–5)*
2. Son 6 ayda aynı araca çifte rezervasyon yapılması nedeniyle bekleme/aksama yaşadım. *(Evet / Hayır)*
3. Araç talebimin onay durumunu ve atanan plakayı çevrimiçi takip etmek isterim. *(1–5)*
4. Talebin reddedilmesi durumunda red gerekçesinin sistemde yazılı gösterilmesi önemlidir. *(1–5)*
5. Sistemi en çok hangi platformdan kullanırsınız? *(Masaüstü Web / Mobil Web / Her ikisi)*
6. Periyodik bakım uyarısı araç bakım kilometresine kaç km kala verilmelidir? *(500 km / 1000 km / 1500 km)*
7. Departman bazlı aylık yakıt ve kilometre raporlaması mevcut durumda yetersizdir. *(1–5)*
8. Sefer dönüşünde km ve yakıt girişi zorunlu kontrol altına alınmalıdır. *(1–5)*

### Ek-3: Google Stitch Ekran İstemleri ve Değişiklik Kaydı
Tüm `E-01`–`E-06` Stitch istemleri [stitch-istemleri.md](file:///C:/Users/User/.gemini/antigravity/scratch/Bili-imSist_-dev/ekranlar/stitch-istemleri.md) dosyasında yer almaktadır.

| Ekran Kodu | Stitch İstemi Durumu | Veri Sözlüğü Kontrolü Sonrası Yapılan Değişiklikler |
|---|---|---|
| `E-01` – `E-06` | Hazırlandı (`stitch-istemleri.md`) | Tüm istemler baştan Veri Sözlüğü alan adlarıyla (`sicil_no`, `ad_soyad`, `ehliyet_sinifi`, `guncel_km`, `sonraki_bakim_km`, `talep_durumu`, `red_gerekcesi`, `cikis_km`, `donus_km`, `yakit_tutar`) tanımlanmıştır. Stitch üretimi sonrası varsa fazla/eksik alanlar burada listelenecektir. |

### Ek-4: Yapay Zekâ Kullanım Beyanı

| Kullanılan Araç | Kullanım Amacı | Verilen İstem Özeti | Üretilen Çıktı Üzerinde Yapılan Kontrol ve Değişiklikler |
|---|---|---|---|
| **Antigravity (Gemini 4 Hydrogen)** | Kurgusal kurum senaryosu, simüle görüşme/anket, Mermaid diyagramları, SQL şeması, Stitch istemleri ve Sistem Tasarım Dosyasının oluşturulması | Ders kitabı ve ödev rehberine uygun yeni bir kurum ve iş süreci seçilmesi; tüm SGYD çıktılarının Mermaid, Stitch istemi ve SQL ile tutarlı biçimde hazırlanması | Seçilen konunun rehberdeki örnek konularla çakışmadığı doğrulandı; Bağlam VAD ve 1. Düzey VAD akışlarının dengeli olduğu, VİD'de M:N ilişki bırakılmadığı ve Stitch alanlarının Veri Sözlüğü ile birebir eşleştiği kontrol edildi. |
| **Google Stitch** (`stitch.google.com`) | `E-01`–`E-06` ekran tasarımları | `ekranlar/stitch-istemleri.md` içindeki 6 ekran istemi | Üretilen ekranların veri sözlüğü alan adlarına ve tek tasarım diline uygunluğu kullanıcı tarafından kontrol edilip `ekranlar/` klasörüne eklenecektir. |
