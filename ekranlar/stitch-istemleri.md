# Google Stitch Ekran Tanım Kartları ve İstemleri

Bu dosya, **Aşama 3 – Tasarım** kapsamında `https://stitch.google.com/` üzerinde oluşturulacak tüm ekranların tanım kartlarını ve kopyala-yapıştır için hazır Stitch istemlerini içerir.

> **Önemli Sıra (Rehber Bölüm 3.2):** Tüm ekranlar, `diyagramlar/07-ekran-hiyerarsi.mmd` diyagramı ve Veri Sözlüğü tamamlandıktan sonra bu belgedeki alan adlarıyla üretilir. Üretim sonrası Stitch çıktılarında veri sözlüğünde karşılığı olmayan alanlar varsa çıkarılır veya sözlüğe eklenir; ekran görüntüleri bu klasöre (`ekranlar/E-01.png` ... `ekranlar/E-06.png`) kaydedilir.

---

## Ortak Tasarım Dili (Tüm Ekranlarda Sabit)
- **Platform:** Masaüstü Web Uygulaması (`1440x900`)
- **Görsel Dil:** Açık kurumsal tema, temiz kart düzeni, arka plan `#F8FAFC`, kartlar `#FFFFFF` (`1px solid #E2E8F0`, `8px` köşe yuvarlama)
- **Renk Paleti:** Ana vurgu lacivert `#1E3A8A`, ikincil uyarı/vurgu kehribar `#D97706`, başarı yeşil `#15803D`, hata kırmızı `#B91C1C`
- **Tipografi:** `Inter` veya `Roboto`, okunabilir tablo ve form etiketleri
- **Gezinme (E-02 ve sonrası):** Sol tarafta sabit `240px` koyu lacivert menü (`Ana Panel [E-02]`, `Araç Talebi Oluştur [E-03]`, `Talep Onay ve Atama [E-04]`, `Sefer ve Bakım Takibi [E-05]`, `Raporlar [E-06]`), üst barda kullanıcı adı (`ad_soyad`), rol etiketi (`rol`) ve çıkış düğmesi.

---

## E-01: Giriş Ekranı
- **Kullanıcı Rolü:** Tüm Roller (`Personel`, `Filo Sorumlusu`, `Yönetici`)
- **Amaç:** Kurumsal sicil/e-posta ile sisteme güvenli giriş yapmak.
- **Gösterilen Alanlar (Veri Sözlüğü):** `eposta`, `sicil_no` (veya parola alanı)
- **Düğmeler ve Hedef:** `Giriş Yap` → `E-02`

### Stitch İstemi (E-01)
```text
Kurumsal Araç Filo ve Sefer Yönetim Sistemi ("Toros Enerji Filo Portalı"), masaüstü web uygulaması (1440x900), açık kurumsal tema (#F8FAFC arka plan, #1E3A8A lacivert ana renk, #D97706 amber vurgu, Inter yazı tipi).
Ekran E-01 Giriş Ekranı. Ortalanmış tek kart içinde şirket logosu ve "Toros Enerji A.Ş. - Kurumsal Araç Filo Sistemi" başlığı.
Form alanları: "eposta" (Kurumsal E-posta giriş kutusu, örnek: selin.demir@torosenerji.com.tr), "Parola" şifre giriş kutusu, "rol" bilgisi bilgilendirme notu ("Personel / Filo Sorumlusu / Yönetici otomatik yetkilendirilir").
Düğmeler: "Giriş Yap" (birincil lacivert buton), "Şifremi Unuttum" (ikincil metin bağlantısı). Alt kısımda Türkçe anlaşılır hata/doğrulama mesajı alanı ("E-posta veya parola hatalı" önizlemesi). Sade, kurumsal ve temiz görünüm.
```

---

## E-02: Filo Ana Paneli (Dashboard)
- **Kullanıcı Rolü:** Tüm Roller (`Personel`, `Filo Sorumlusu`, `Yönetici`)
- **Amaç:** Anlık araç durum özetini, aktif seferleri ve kullanıcının kendi talep özetini göstermek; alt ekranlara yönlendirmek.
- **Gösterilen Alanlar (Veri Sözlüğü):** `ARAC.durum`, `ARAC.plaka`, `ARAC.guncel_km`, `ARAC.sonraki_bakim_km`, `ARAC_TALEBI.talep_durumu`, `ARAC_TALEBI.gidilecek_yer`, `ARAC_TALEBI.baslangic_tarihi`
- **Düğmeler ve Hedefler:** `Yeni Araç Talebi` → `E-03`, `Bekleyen Talepleri Yönet` → `E-04`, `Sefer/Bakım İşlemleri` → `E-05`, `Raporları Görüntüle` → `E-06`

### Stitch İstemi (E-02)
```text
Kurumsal Araç Filo ve Sefer Yönetim Sistemi ("Toros Enerji Filo Portalı"), masaüstü web (1440x900), açık kurumsal tema (#F8FAFC arka plan, #1E3A8A lacivert, #D97706 amber, Inter font).
Sol tarafta sabit 240px lacivert kenar çubuğu: "Ana Panel", "Araç Talebi Oluştur", "Talep Onay ve Atama", "Sefer ve Bakım Takibi", "Kullanım Raporları". Üst barda kullanıcı "Murat Kaya - Filo Sorumlusu" rozeti.
Ekran E-02 Filo Ana Paneli. Üstte 4 özet KPI kartı: "Müsait Araçlar (4)", "Görevdeki Araçlar (1)", "Bakımdaki Araçlar (1)", "Onay Bekleyen Talepler (1)".
Orta bölümde iki panel: Solda "Son Araç Talepleri" tablosu (sütunlar: talep_id, ad_soyad, gidilecek_yer, baslangic_tarihi, talep_durumu rozetleri: Beklemede/Onaylandi/Reddedildi/Tamamlandi). Sağda "Bakım Eşiği Yaklaşan Araçlar" uyarı listesi (plaka, marka_model, guncel_km, sonraki_bakim_km).
Hızlı eylem butonları: "Yeni Araç Talebi" (birincil), "Bekleyen Talepleri Yönet" (ikincil).
```

---

## E-03: Araç Talep Oluşturma Ekranı
- **Kullanıcı Rolü:** `Personel`
- **Amaç:** Personelin görev yeri, amacı ve tarih aralığı belirterek araç talebi oluşturması ve kendi taleplerini takip etmesi.
- **Gösterilen Alanlar (Veri Sözlüğü):** `PERSONEL.ad_soyad`, `PERSONEL.departman`, `PERSONEL.ehliyet_sinifi`, `ARAC_TALEBI.gidilecek_yer`, `ARAC_TALEBI.amac`, `ARAC_TALEBI.baslangic_tarihi`, `ARAC_TALEBI.bitis_tarihi`, `ARAC_TALEBI.talep_durumu`, `ARAC_TALEBI.red_gerekcesi`
- **Düğmeler ve Hedefler:** `Talep Gönder` (kayıt oluşturur), `Temizle`, `Ana Panele Dön` → `E-02`

### Stitch İstemi (E-03)
```text
Kurumsal Araç Filo ve Sefer Yönetim Sistemi, masaüstü web (1440x900), önceki ekranla aynı sol lacivert menü ve açık kurumsal tema (#F8FAFC, #1E3A8A, #D97706, Inter).
Ekran E-03 Araç Talep Oluşturma. Üstte "Personel Bilgisi" salt okunur özet şeridi: ad_soyad ("Selin Demir"), departman ("Saha Operasyon"), ehliyet_sinifi ("B").
Ana form kartı: "gidilecek_yer" metin alanı, "amac" çok satırlı açıklama alanı, yan yana "baslangic_tarihi" ve "bitis_tarihi" tarih seçicileri. Form altında doğrulama ipucu: "Bitiş tarihi başlangıç tarihinden önce olamaz; aktif B/BE/C ehliyeti gereklidir."
Düğmeler: "Talep Gönder" (birincil lacivert) ve "İptal" (ikincil).
Alt kısımda "Taleplerim" tablosu: talep_id, gidilecek_yer, baslangic_tarihi, bitis_tarihi, talep_durumu rozeti ve reddedilenler için red_gerekcesi sütunu.
```

---

## E-04: Talep Onay ve Araç Atama Ekranı
- **Kullanıcı Rolü:** `Filo Sorumlusu`
- **Amaç:** Bekleyen taleplerin ehliyet/tarih uygunluğunu kontrol etmek, müsait araç seçip onaylamak (sefer kaydı oluşturmak) veya gerekçeli reddetmek.
- **Gösterilen Alanlar (Veri Sözlüğü):** `ARAC_TALEBI.talep_id`, `PERSONEL.ad_soyad`, `PERSONEL.departman`, `PERSONEL.ehliyet_sinifi`, `ARAC_TALEBI.gidilecek_yer`, `ARAC_TALEBI.baslangic_tarihi`, `ARAC_TALEBI.bitis_tarihi`, `ARAC_TALEBI.talep_durumu`, `ARAC_TALEBI.red_gerekcesi`, `ARAC.plaka`, `ARAC.marka_model`, `ARAC.guncel_km`, `ARAC.sonraki_bakim_km`, `ARAC.durum`, `SEFER_KAYDI.cikis_km`
- **Düğmeler ve Hedefler:** `Onayla ve Araç Ata`, `Talebi Reddet`, `Sefer Takibine Geç` → `E-05`

### Stitch İstemi (E-04)
```text
Kurumsal Araç Filo ve Sefer Yönetim Sistemi, masaüstü web (1440x900), aynı sol lacivert menü ve açık kurumsal tema (#F8FAFC, #1E3A8A, #D97706, Inter).
Ekran E-04 Talep Onay ve Araç Atama (Filo Sorumlusu görünümü). İki sütunlu çalışma alanı:
Sol sütunda "Bekleyen Araç Talepleri" listesi (talep_id, ad_soyad, departman, ehliyet_sinifi, gidilecek_yer, tarih aralığı, talep_durumu="Beklemede" rozeti). Seçili talep vurgulanmış.
Sağ sütunda "Onay ve Araç Atama Paneli": Seçili personelin ehliyet uygunluk kontrolü yeşil onay ikonu, "Müsait Araç Seçimi" açılır listesi/kartları (yalnızca durum="Musait" ve guncel_km < sonraki_bakim_km olan araçlar: plaka, marka_model, guncel_km, sonraki_bakim_km), otomatik dolu salt okunur "cikis_km" alanı, red durumu için "red_gerekcesi" metin kutusu.
Düğmeler: "Onayla ve Araç Ata" (birincil lacivert), "Talebi Reddet" (kırmızı kenarlıklı ikincil buton).
```

---

## E-05: Sefer Dönüş ve Bakım Takibi Ekranı
- **Kullanıcı Rolü:** `Filo Sorumlusu`
- **Amaç:** Görevden dönen aracın dönüş kilometresini ve yakıt tutarını kaydederek seferi kapatmak; bakım eşiğine gelen araçlar için bakım kaydı oluşturmak.
- **Gösterilen Alanlar (Veri Sözlüğü):** `SEFER_KAYDI.sefer_id`, `ARAC.plaka`, `PERSONEL.ad_soyad`, `SEFER_KAYDI.cikis_km`, `SEFER_KAYDI.donus_km`, `SEFER_KAYDI.yakit_tutar`, `SEFER_KAYDI.cikis_zamani`, `SEFER_KAYDI.donus_zamani`, `BAKIM_KAYDI.bakim_turu`, `BAKIM_KAYDI.bakim_tarihi`, `BAKIM_KAYDI.maliyet`, `BAKIM_KAYDI.aciklama`
- **Düğmeler ve Hedefler:** `Seferi Tamamla`, `Bakım Kaydı Ekle`, `Raporlara Git` → `E-06`

### Stitch İstemi (E-05)
```text
Kurumsal Araç Filo ve Sefer Yönetim Sistemi, masaüstü web (1440x900), aynı sol lacivert menü ve açık kurumsal tema (#F8FAFC, #1E3A8A, #D97706, Inter).
Ekran E-05 Sefer Dönüş ve Bakım Takibi. Üstte iki sekme: "Aktif Seferler & Dönüş Kaydı" ve "Araç Bakım Kayıtları".
Üst bölümde aktif seferler tablosu (sefer_id, plaka, ad_soyad, cikis_km, cikis_zamani) ve sağında "Sefer Dönüş Formu": salt okunur cikis_km, giriş kutuları "donus_km" (cikis_km'den küçük olamaz), "yakit_tutar (TL)", "donus_zamani", birincil "Seferi Tamamla" butonu.
Alt bölümde "Bakım Kaydı Oluştur" kartı: "arac_id (plaka)" seçimi, "bakim_turu" (Periyodik Bakım/Arıza Onarım/Lastik Değişimi/Muayene), "bakim_tarihi", "maliyet (TL)", "aciklama" alanları ve "Bakım Kaydı Ekle" butonu, yanında son bakım kayıtları tablosu.
```

---

## E-06: Filo Kullanım ve İstisna Raporları Ekranı (R-01)
- **Kullanıcı Rolü:** `Yönetici` (ve `Filo Sorumlusu` salt okunur)
- **Amaç:** Departman bazlı sefer, kilometre ve yakıt maliyetlerini özetlemek; bakım eşiği aşılan/yaklaşan araçları istisna raporu olarak göstermek.
- **Gösterilen Alanlar (Veri Sözlüğü):** `PERSONEL.departman`, `ARAC.plaka`, `ARAC.guncel_km`, `ARAC.sonraki_bakim_km`, `ARAC.durum`, `SEFER_KAYDI.cikis_km`, `SEFER_KAYDI.donus_km`, `SEFER_KAYDI.yakit_tutar`, `BAKIM_KAYDI.maliyet`
- **Düğmeler ve Hedefler:** `Raporu Filtrele`, `PDF / CSV Dışa Aktar`, `Ana Panele Dön` → `E-02`

### Stitch İstemi (E-06)
```text
Kurumsal Araç Filo ve Sefer Yönetim Sistemi, masaüstü web (1440x900), aynı sol lacivert menü ve açık kurumsal tema (#F8FAFC, #1E3A8A, #D97706, Inter).
Ekran E-06 Filo Kullanım ve İstisna Raporları (Yönetici görünümü, Rapor R-01). Üstte tarih aralığı ve departman filtre çubuğu ile "Filtrele" ve "CSV İndir" butonları.
Orta bölümde iki grafik yan yana: Solda "Departman Bazlı Toplam Kat Edilen Km ve Yakıt Tutarı" yatay çubuk grafiği; sağda "Araç Durum Dağılımı (Müsait / Görevde / Bakımda)" halka grafik.
Alt bölümde iki tablo:
1) "Aylık Departman Kullanım Özeti": departman, toplam_sefer_sayisi, toplam_kat_edilen_km, toplam_yakit_tutari_tl, km_basina_yakit_tl.
2) "İstisnalarla Yönetim: Bakım Eşiği Uyarıları": plaka, marka_model, guncel_km, sonraki_bakim_km, bakima_kalan_km ve kırmızı/kehribar uyarı rozetleri ("KRİTİK: Bakım Aşıldı" / "UYARI: Bakım Yaklaştı").
```
