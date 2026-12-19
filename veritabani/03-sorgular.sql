-- Kurumsal Araç Filo ve Sefer Yönetim Sistemi
-- Raporlama ve Doğrulama Sorguları (R-01 ve Akış Testleri)

-- ============================================================================
-- SORGU 1 (JOIN): Onay Bekleyen ve Aktif Taleplerin Listesi (E-04 Ekranı)
-- ============================================================================
SELECT
    t.talep_id,
    p.sicil_no,
    p.ad_soyad,
    p.departman,
    p.ehliyet_sinifi,
    t.gidilecek_yer,
    t.baslangic_tarihi,
    t.bitis_tarihi,
    t.talep_durumu
FROM ARAC_TALEBI t
JOIN PERSONEL p ON p.personel_id = t.personel_id
WHERE t.talep_durumu IN ('Beklemede', 'Onaylandi')
ORDER BY t.baslangic_tarihi ASC;

-- ============================================================================
-- SORGU 2 (JOIN + GROUP BY): R-01 Aylık Departman Bazlı Kullanım ve Yakıt Raporu
-- ============================================================================
SELECT
    p.departman                                       AS departman,
    COUNT(s.sefer_id)                                 AS toplam_sefer_sayisi,
    COALESCE(SUM(s.donus_km - s.cikis_km), 0)         AS toplam_kat_edilen_km,
    ROUND(COALESCE(SUM(s.yakit_tutar), 0), 2)         AS toplam_yakit_tutari_tl,
    ROUND(
        CASE
            WHEN COALESCE(SUM(s.donus_km - s.cikis_km), 0) > 0
            THEN SUM(s.yakit_tutar) / SUM(s.donus_km - s.cikis_km)
            ELSE 0
        END, 2
    )                                                 AS km_basina_yakit_tl
FROM SEFER_KAYDI s
JOIN ARAC_TALEBI t ON t.talep_id = s.talep_id
JOIN PERSONEL p    ON p.personel_id = t.personel_id
WHERE s.donus_km IS NOT NULL
GROUP BY p.departman
ORDER BY toplam_kat_edilen_km DESC;

-- ============================================================================
-- SORGU 3 (JOIN + GROUP BY + İstisna Koşulu): Bakım Eşiği İstisna ve Maliyet Raporu
-- ============================================================================
SELECT
    a.plaka,
    a.marka_model,
    a.durum,
    a.guncel_km,
    a.sonraki_bakim_km,
    (a.sonraki_bakim_km - a.guncel_km)                AS bakima_kalan_km,
    COUNT(b.bakim_id)                                 AS toplam_bakim_adedi,
    ROUND(COALESCE(SUM(b.maliyet), 0), 2)             AS toplam_bakim_maliyeti_tl,
    CASE
        WHEN a.guncel_km >= a.sonraki_bakim_km        THEN 'KRİTİK: Bakım Aşıldı'
        WHEN (a.sonraki_bakim_km - a.guncel_km) <= 1000 THEN 'UYARI: Bakım Yaklaştı'
        ELSE 'Normal'
    END                                               AS bakim_uyari_durumu
FROM ARAC a
LEFT JOIN BAKIM_KAYDI b ON b.arac_id = a.arac_id
GROUP BY a.arac_id, a.plaka, a.marka_model, a.durum, a.guncel_km, a.sonraki_bakim_km
ORDER BY bakima_kalan_km ASC;

-- ============================================================================
-- SORGU 4 (Akış Çizelgesi Karar Dalı Kontrolü): Müsait ve Bakıma Uygun Araçlar
-- ============================================================================
SELECT
    arac_id,
    plaka,
    marka_model,
    guncel_km,
    sonraki_bakim_km
FROM ARAC
WHERE durum = 'Musait'
  AND guncel_km < sonraki_bakim_km;
