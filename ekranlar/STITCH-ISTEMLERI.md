# Google Stitch Ekran İstemleri (`https://stitch.withgoogle.com`)

Üretilen ekran görüntülerini bu klasöre şu adlarla kaydediniz:
- `E-01-giris.png`
- `E-03-personel-talep.png`
- `E-04-onay-tahsis.png`
- `E-05-teslim-iade.png`
- `E-06-bakim-yonetimi.png`
- `E-07-rapor-R01.png`

## Ortak Tasarım Dili
- **Platform:** Masaüstü Web Uygulaması (1440×900, 12 sütun grid)
- **Renk Paleti:** Kurumsal Lacivert (`#1E3A8A`), Açık Gri Zemin (`#F8FAFC`), Beyaz Kartlar (`#FFFFFF`), Yeşil (`#16A34A`), Turuncu (`#D97706`), Kırmızı (`#DC2626`)
- **Tipografi:** Inter / Roboto

---

## E-01 Giriş Ekranı
```text
Kurumsal Araç Filosu Takip Sistemi "FiloYönet", masaüstü web uygulaması, tüm kullanıcı rolleri.
Ekran E-01 Giriş Ekranı.
Ortalı, temiz bir beyaz kart içinde üstte "FiloYönet" kurumsal logosu ve "Kurumsal Araç Filosu Yönetim Sistemi" alt başlığı bulunsun.
Form alanları: "eposta" (Kurumsal E-posta giriş kutusu, placeholder: ad.soyad@anadolusahamuh.com.tr) ve "Şifre" (maskeli giriş kutusu).
Altında tam genişlikli birincil lacivert (#1E3A8A) "Giriş Yap" düğmesi ve geçersiz giriş için örnek bir kırmızı hata mesajı alanı ("E-posta veya şifre hatalı") yer alsın.
Sade, kurumsal, yüksek kontrastlı, açık gri (#F8FAFC) arka plan, Inter yazı tipi.
```

## E-03 Yeni Araç Talebi ve Taleplerim (Personel)
```text
Kurumsal Araç Filosu Takip Sistemi "FiloYönet", masaüstü web, Personel rolü. Sol sabit lacivert menü (#1E3A8A) ve üst kullanıcı barı sabit olsun.
Ekran E-03 Yeni Araç Talebi ve Taleplerim.
Üstte küçük bir bilgi şeridinde oturum açan personelin salt okunur bilgileri gösterilsin: ad_soyad, departman, ehliyet_gecerlilik tarihi.
Sayfa iki bölümden oluşsun:
1) Sol/üst kart "Yeni Araç Talebi Formu": cikis_tarihi (tarih seçici), donus_tarihi (tarih seçici), gidilecek_yer (metin kutusu), sehir_disi (Evet/Hayır geçiş anahtarı), amac (çok satırlı metin alanı). Düğmeler: "Talep Oluştur" (birincil lacivert) ve "Temizle" (ikincil). 3 günden uzun şehir dışı seçildiğinde "Yönetici ön onayı gerektirir" bilgi notu görünsün.
2) Alt kart "Taleplerim Tablosu": sütunlar talep_id, cikis_tarihi, donus_tarihi, gidilecek_yer, sehir_disi, plaka (atanmadıysa "-"), durum (renkli rozet: Beklemede turuncu, Onaylandi yeşil, Reddedildi kırmızı, Tamamlandi gri), red_nedeni ve "İptal Et" eylem düğmesi.
Sade, kurumsal, açık gri arka plan (#F8FAFC), beyaz kartlar, Inter yazı tipi.
```

## E-04 Talep Onay ve Araç Tahsis (Filo Sorumlusu / Yönetici)
```text
Kurumsal Araç Filosu Takip Sistemi "FiloYönet", masaüstü web, Filo Sorumlusu rolü. Sol sabit lacivert menü (#1E3A8A) ve üst bar korunsun.
Ekran E-04 Talep Onay ve Araç Tahsis.
Üstte 3 özet KPI kartı: "Bekleyen Talepler", "Müsait Araçlar", "Bakım Uyarılı Araçlar".
Ana alan iki sütunlu olsun:
Sol sütun (%60): "Bekleyen Araç Talepleri" tablosu; sütunlar talep_id, ad_soyad, departman, cikis_tarihi, donus_tarihi, gidilecek_yer, sehir_disi (rozet), ehliyet_gecerlilik (süresi geçmişse kırmızı uyarı ikonu), durum.
Sağ sütun (%40): Seçili talebin "Tahsis ve Karar Paneli" kartı. Üstte seçili talep özeti (ad_soyad, ehliyet_no, ehliyet_gecerlilik, amac). Ortada "Uygun Araç Seçimi" açılır listesi (yalnızca durumu Musait olan araçlar: plaka, marka_model, guncel_km ve sonraki_bakim_km bilgisiyle). Eğer araç bakım eşiğine 1000 km'den az kaldıysa turuncu uyarı bandı gösterilsin. Alt kısımda "red_nedeni" metin alanı.
Düğmeler: "Onayla ve Tahsis Et" (birincil yeşil #16A34A) ve "Reddet" (kırmızı #DC2626).
Sade, kurumsal tasarım, Inter yazı tipi, açık gri (#F8FAFC) arka plan.
```

## E-05 Görev Teslim ve İade Kaydı
```text
Kurumsal Araç Filosu Takip Sistemi "FiloYönet", masaüstü web, Filo Sorumlusu rolü. Sol sabit lacivert menü (#1E3A8A) korunsun.
Ekran E-05 Görev Teslim ve İade Kaydı.
Üstte sekmeli (tab) yapı: "Teslim Bekleyen Onaylı Talepler" ve "Görevdeki Araçlar (İade Al)".
Üst tabloda aktif görevler listelensin: gorev_id, talep_id, plaka, marka_model, teslim_zamani, cikis_km, durum.
Alt kısımda "Teslim / İade İşlem Kartı" iki yan yana panel olsun:
Sol panel (Teslim): talep_id (salt okunur), plaka (salt okunur), cikis_km (sayısal giriş, aracın guncel_km değeriyle ön dolgulu), teslim_zamani (tarih-saat), "Teslimi Kaydet" (lacivert birincil düğme).
Sağ panel (İade): donus_km (sayısal giriş, cikis_km'den büyük olma doğrulama notu), yakit_tutar (TL sayısal giriş), iade_zamani (tarih-saat), hasar_notu (metin alanı, opsiyonel), "İadeyi Tamamla" (yeşil #16A34A birincil düğme).
Sade, kurumsal, beyaz kartlar, açık gri (#F8FAFC) arka plan, Inter yazı tipi.
```

## E-06 Araç Bakım Yönetimi
```text
Kurumsal Araç Filosu Takip Sistemi "FiloYönet", masaüstü web, Filo Sorumlusu rolü. Sol sabit lacivert menü (#1E3A8A) korunsun.
Ekran E-06 Araç Bakım Yönetimi.
Üstte turuncu uyarı bandı: "Bakım Kilometresi Yaklaşan Araçlar (<= 1.000 km kaldı)" plaka, guncel_km ve sonraki_bakim_km özetiyle.
Sol/üst bölümde "Yeni Bakım Kaydı Ekle" formu: arac_id (plaka ve marka_model açılır liste), bakim_tarihi (tarih seçici), bakim_turu (açılır liste: Periyodik, Ariza, Lastik, Muayene), maliyet (TL sayısal giriş), sonraki_bakim_km (sayısal giriş), aciklama (metin alanı) ve araç durumunu "Bakimda" veya "Musait" seçme kutusu. Düğme: "Bakım Kaydı Ekle" (lacivert birincil).
Alt bölümde "Bakım Geçmişi Tablosu": bakim_id, plaka, marka_model, bakim_tarihi, bakim_turu, aciklama, maliyet (TL), sonraki_bakim_km, arac durumu rozeti.
Sade, kurumsal tasarım, Inter yazı tipi, açık gri (#F8FAFC) arka plan.
```

## E-07 Filo Kullanım ve Maliyet Raporu (R-01)
```text
Kurumsal Araç Filosu Takip Sistemi "FiloYönet", masaüstü web, Yönetici rolü. Sol sabit lacivert menü (#1E3A8A) korunsun.
Ekran E-07 Filo Kullanım ve Maliyet Raporu (R-01).
Üstte filtre çubuğu: Başlangıç Tarihi, Bitiş Tarihi, Departman filtresi (Tümü veya seçili departman), "Raporu Oluştur" (lacivert birincil) ve "CSV/PDF İndir" (ikincil) düğmeleri.
Altında 4 KPI özet kartı: "Toplam Görev Sayısı", "Toplam Kat Edilen KM", "Toplam Yakıt Gideri (TL)", "Toplam Bakım Maliyeti (TL)".
Orta bölümde yan yana 2 grafik: Solda araç bazlı toplam km çubuk grafiği, sağda departman bazlı toplam maliyet (yakıt + bakım) pasta grafiği.
Alt bölümde detaylı "Araç Bazlı Kullanım ve Maliyet Tablosu": sütunlar plaka, marka_model, yakit_tipi, gorev_sayisi, toplam_km, toplam_yakit_tl, toplam_bakim_tl, genel_toplam_maliyet_tl. En altta genel toplam satırı.
Sade, kurumsal, yönetici dashboard görünümü, beyaz kartlar, açık gri (#F8FAFC) arka plan, Inter yazı tipi.
```
