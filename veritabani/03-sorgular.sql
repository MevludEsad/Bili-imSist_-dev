-- SORGU 1 (Rapor R-01): Aralık 2026 Araç Bazlı Kullanım, KM, Yakıt ve Bakım Maliyeti Raporu (JOIN + GROUP BY)
SELECT
    a.plaka,
    a.marka_model,
    a.yakit_tipi,
    COUNT(g.gorev_id) AS gorev_sayisi,
    COALESCE(SUM(g.donus_km - g.cikis_km), 0) AS toplam_km,
    COALESCE(SUM(g.yakit_tutar), 0) AS toplam_yakit_tl,
    COALESCE((
        SELECT SUM(b.maliyet)
        FROM bakim_kaydi b
        WHERE b.arac_id = a.arac_id
          AND b.bakim_tarihi BETWEEN '2026-12-01' AND '2026-12-31'
    ), 0) AS aralik_bakim_tl
FROM arac a
LEFT JOIN arac_talebi t
    ON a.arac_id = t.arac_id
   AND t.cikis_tarihi BETWEEN '2026-12-01' AND '2026-12-31'
LEFT JOIN gorev_kaydi g
    ON t.talep_id = g.talep_id
   AND g.donus_km IS NOT NULL
GROUP BY a.arac_id, a.plaka, a.marka_model, a.yakit_tipi
ORDER BY toplam_km DESC;

-- SORGU 2 (İ-07 Bakım Uyarısı): Bakım kilometresine <= 1.000 km kalmış araçları listeler
SELECT
    a.plaka,
    a.marka_model,
    a.guncel_km,
    MAX(b.sonraki_bakim_km) AS sonraki_bakim_km,
    (MAX(b.sonraki_bakim_km) - a.guncel_km) AS kalan_km
FROM arac a
JOIN bakim_kaydi b ON a.arac_id = b.arac_id
GROUP BY a.arac_id, a.plaka, a.marka_model, a.guncel_km
HAVING (MAX(b.sonraki_bakim_km) - a.guncel_km) <= 1000;

-- SORGU 3 (İ-09 Departman Bazlı Özet): Departmanlara göre görev sayısı ve yakıt harcaması
SELECT
    p.departman,
    COUNT(g.gorev_id) AS tamamlanan_gorev,
    SUM(g.donus_km - g.cikis_km) AS toplam_km,
    SUM(g.yakit_tutar) AS toplam_yakit_tl
FROM personel p
JOIN arac_talebi t ON p.personel_id = t.personel_id
JOIN gorev_kaydi g ON t.talep_id = g.talep_id
WHERE g.donus_km IS NOT NULL
GROUP BY p.departman
ORDER BY toplam_yakit_tl DESC;
