% =====================================================================
% KNOWLEDGE BASE KATALOG DAN INTERAKSI OBAT (MODEL 1: SWI-PROLOG)
% Kelompok 10 - RSBP E (Pasangan A: Rule-based vs Ontologi OWL)
% =====================================================================

:- discontiguous obat/1, nama_dagang/2, status_resep/2, butuh_resep/2,
                 termasuk_golongan/2, mengandung_zat_aktif/2,
                 diindikasikan_untuk/2, diproduksi_oleh/2,
                 kekuatan_dosis_mg/2, bentuk_sediaan/2,
                 usia_minimum_tahun/2, kategori_kehamilan/2.

% ---------------------------------------------------------------------
% 1. FACTS: Hierarki Golongan Obat (3 Level)
% ---------------------------------------------------------------------

golongan_obat(obat_sistem_saraf).
golongan_obat(obat_kardiovaskular).
golongan_obat(antiinfeksi).
golongan_obat(obat_metabolik_pencernaan).
golongan_obat(analgesik).
golongan_obat(analgesik_non_opioid).
golongan_obat(nsaid).
golongan_obat(antibiotik).
golongan_obat(penisilin).
golongan_obat(makrolida).
golongan_obat(antihipertensi).
golongan_obat(ace_inhibitor).
golongan_obat(beta_blocker).
golongan_obat(antikoagulan).
golongan_obat(antidiabetik).
golongan_obat(antasida).
golongan_obat(herbal_terstandar).

sub_golongan_dari(analgesik, obat_sistem_saraf).
sub_golongan_dari(analgesik_non_opioid, analgesik).
sub_golongan_dari(nsaid, analgesik).

sub_golongan_dari(antibiotik, antiinfeksi).
sub_golongan_dari(penisilin, antibiotik).
sub_golongan_dari(makrolida, antibiotik).

sub_golongan_dari(antihipertensi, obat_kardiovaskular).
sub_golongan_dari(antikoagulan, obat_kardiovaskular).
sub_golongan_dari(ace_inhibitor, antihipertensi).
sub_golongan_dari(beta_blocker, antihipertensi).

sub_golongan_dari(antidiabetik, obat_metabolik_pencernaan).
sub_golongan_dari(antasida, obat_metabolik_pencernaan).
sub_golongan_dari(herbal_terstandar, obat_metabolik_pencernaan).

% ---------------------------------------------------------------------
% 2. FACTS: Zat Aktif, Produsen, Indikasi, dan Kondisi Kontraindikasi
% ---------------------------------------------------------------------

zat_aktif(parasetamol).
zat_aktif(kafein).
zat_aktif(ibuprofen).
zat_aktif(aspirin).
zat_aktif(asam_mefenamat).
zat_aktif(warfarin).
zat_aktif(amoksisilin).
zat_aktif(asam_klavulanat).
zat_aktif(azitromisin).
zat_aktif(eritromisin).
zat_aktif(kaptopril).
zat_aktif(amlodipin).
zat_aktif(bisoprolol).
zat_aktif(metformin).
zat_aktif(hidrotalsit).
zat_aktif(magnesium_hidroksida).
zat_aktif(aluminium_hidroksida).
zat_aktif(ekstrak_jahe).

produsen(sanbe_farma).
produsen(gsk_indonesia).
produsen(pharos_indonesia).
produsen(darya_varia).
produsen(pfizer_indonesia).
produsen(fahrenheit).
produsen(kalbe_farma).
produsen(merck_indonesia).
produsen(sido_muncul).

indikasi(demam).
indikasi(nyeri_ringan).
indikasi(peradangan).
indikasi(pencegahan_trombosis).
indikasi(infeksi_bakteri).
indikasi(hipertensi).
indikasi(diabetes_tipe_2).
indikasi(tukak_lambung_indikasi).

kondisi_kontraindikasi(kehamilan).
kondisi_kontraindikasi(alergi_penisilin).
kondisi_kontraindikasi(tukak_lambung).
kondisi_kontraindikasi(gangguan_ginjal).
kondisi_kontraindikasi(gangguan_hati).

% ---------------------------------------------------------------------
% 3. FACTS: Katalog 19 Obat (Nama, Status Resep, Golongan, Zat, Atribut)
% ---------------------------------------------------------------------

% --- Analgesik & Antipiretik ---
obat(sanmol_500).
nama_dagang(sanmol_500, 'Sanmol 500 mg').
status_resep(sanmol_500, obat_bebas).
butuh_resep(sanmol_500, false).
termasuk_golongan(sanmol_500, analgesik_non_opioid).
mengandung_zat_aktif(sanmol_500, parasetamol).
diindikasikan_untuk(sanmol_500, demam).
diindikasikan_untuk(sanmol_500, nyeri_ringan).
diproduksi_oleh(sanmol_500, sanbe_farma).
kekuatan_dosis_mg(sanmol_500, 500).
bentuk_sediaan(sanmol_500, tablet).
usia_minimum_tahun(sanmol_500, 6).
kategori_kehamilan(sanmol_500, 'B').

obat(panadol_500).
nama_dagang(panadol_500, 'Panadol Reguler').
status_resep(panadol_500, obat_bebas).
butuh_resep(panadol_500, false).
termasuk_golongan(panadol_500, analgesik_non_opioid).
mengandung_zat_aktif(panadol_500, parasetamol).
diindikasikan_untuk(panadol_500, demam).
diindikasikan_untuk(panadol_500, nyeri_ringan).
diproduksi_oleh(panadol_500, gsk_indonesia).
kekuatan_dosis_mg(panadol_500, 500).
bentuk_sediaan(panadol_500, kaplet).
usia_minimum_tahun(panadol_500, 12).
kategori_kehamilan(panadol_500, 'B').

obat(sanmol_sirup).
nama_dagang(sanmol_sirup, 'Sanmol Sirup 120 mg/5 ml').
status_resep(sanmol_sirup, obat_bebas).
butuh_resep(sanmol_sirup, false).
termasuk_golongan(sanmol_sirup, analgesik_non_opioid).
mengandung_zat_aktif(sanmol_sirup, parasetamol).
diindikasikan_untuk(sanmol_sirup, demam).
diindikasikan_untuk(sanmol_sirup, nyeri_ringan).
diproduksi_oleh(sanmol_sirup, sanbe_farma).
kekuatan_dosis_mg(sanmol_sirup, 120).
bentuk_sediaan(sanmol_sirup, sirup).
usia_minimum_tahun(sanmol_sirup, 1).
kategori_kehamilan(sanmol_sirup, 'B').

obat(panadol_extra).
nama_dagang(panadol_extra, 'Panadol Extra').
status_resep(panadol_extra, obat_bebas).
butuh_resep(panadol_extra, false).
termasuk_golongan(panadol_extra, analgesik_non_opioid).
mengandung_zat_aktif(panadol_extra, parasetamol).
mengandung_zat_aktif(panadol_extra, kafein).
diindikasikan_untuk(panadol_extra, nyeri_ringan).
diindikasikan_untuk(panadol_extra, demam).
diproduksi_oleh(panadol_extra, gsk_indonesia).
kekuatan_dosis_mg(panadol_extra, 565).
bentuk_sediaan(panadol_extra, kaplet).
usia_minimum_tahun(panadol_extra, 12).
kategori_kehamilan(panadol_extra, 'C').

obat(proris_400).
nama_dagang(proris_400, 'Proris Forte 400 mg').
status_resep(proris_400, obat_bebas_terbatas).
butuh_resep(proris_400, false).
termasuk_golongan(proris_400, nsaid).
mengandung_zat_aktif(proris_400, ibuprofen).
diindikasikan_untuk(proris_400, demam).
diindikasikan_untuk(proris_400, nyeri_ringan).
diindikasikan_untuk(proris_400, peradangan).
diproduksi_oleh(proris_400, pharos_indonesia).
kekuatan_dosis_mg(proris_400, 400).
bentuk_sediaan(proris_400, kaplet).
usia_minimum_tahun(proris_400, 12).
kategori_kehamilan(proris_400, 'C').

obat(aspilet_80).
nama_dagang(aspilet_80, 'Aspilet 80 mg').
status_resep(aspilet_80, obat_bebas_terbatas).
butuh_resep(aspilet_80, false).
termasuk_golongan(aspilet_80, nsaid).
mengandung_zat_aktif(aspilet_80, aspirin).
diindikasikan_untuk(aspilet_80, pencegahan_trombosis).
diindikasikan_untuk(aspilet_80, nyeri_ringan).
diproduksi_oleh(aspilet_80, darya_varia).
kekuatan_dosis_mg(aspilet_80, 80).
bentuk_sediaan(aspilet_80, tablet_kunyah).
usia_minimum_tahun(aspilet_80, 16).
kategori_kehamilan(aspilet_80, 'D').

obat(ponstan_500).
nama_dagang(ponstan_500, 'Ponstan 500 mg').
status_resep(ponstan_500, obat_keras).
butuh_resep(ponstan_500, true).
termasuk_golongan(ponstan_500, nsaid).
mengandung_zat_aktif(ponstan_500, asam_mefenamat).
diindikasikan_untuk(ponstan_500, nyeri_ringan).
diindikasikan_untuk(ponstan_500, peradangan).
diproduksi_oleh(ponstan_500, pfizer_indonesia).
kekuatan_dosis_mg(ponstan_500, 500).
bentuk_sediaan(ponstan_500, kaplet).
usia_minimum_tahun(ponstan_500, 14).
kategori_kehamilan(ponstan_500, 'C').

% --- Antikoagulan ---
obat(simarc_2).
nama_dagang(simarc_2, 'Simarc 2 mg').
status_resep(simarc_2, obat_keras).
butuh_resep(simarc_2, true).
termasuk_golongan(simarc_2, antikoagulan).
mengandung_zat_aktif(simarc_2, warfarin).
diindikasikan_untuk(simarc_2, pencegahan_trombosis).
diproduksi_oleh(simarc_2, fahrenheit).
kekuatan_dosis_mg(simarc_2, 2).
bentuk_sediaan(simarc_2, tablet).
usia_minimum_tahun(simarc_2, 18).
kategori_kehamilan(simarc_2, 'X').

% --- Antibiotik ---
obat(amoxsan_500).
nama_dagang(amoxsan_500, 'Amoxsan 500 mg').
status_resep(amoxsan_500, obat_keras).
butuh_resep(amoxsan_500, true).
termasuk_golongan(amoxsan_500, penisilin).
mengandung_zat_aktif(amoxsan_500, amoksisilin).
diindikasikan_untuk(amoxsan_500, infeksi_bakteri).
diproduksi_oleh(amoxsan_500, sanbe_farma).
kekuatan_dosis_mg(amoxsan_500, 500).
bentuk_sediaan(amoxsan_500, kapsul).
usia_minimum_tahun(amoxsan_500, 12).
kategori_kehamilan(amoxsan_500, 'B').

obat(claneksi_500).
nama_dagang(claneksi_500, 'Claneksi 500 mg').
status_resep(claneksi_500, obat_keras).
butuh_resep(claneksi_500, true).
termasuk_golongan(claneksi_500, penisilin).
mengandung_zat_aktif(claneksi_500, amoksisilin).
mengandung_zat_aktif(claneksi_500, asam_klavulanat).
diindikasikan_untuk(claneksi_500, infeksi_bakteri).
diproduksi_oleh(claneksi_500, sanbe_farma).
kekuatan_dosis_mg(claneksi_500, 625).
bentuk_sediaan(claneksi_500, kaplet).
usia_minimum_tahun(claneksi_500, 12).
kategori_kehamilan(claneksi_500, 'B').

obat(zithromax_500).
nama_dagang(zithromax_500, 'Zithromax 500 mg').
status_resep(zithromax_500, obat_keras).
butuh_resep(zithromax_500, true).
termasuk_golongan(zithromax_500, makrolida).
mengandung_zat_aktif(zithromax_500, azitromisin).
diindikasikan_untuk(zithromax_500, infeksi_bakteri).
diproduksi_oleh(zithromax_500, pfizer_indonesia).
kekuatan_dosis_mg(zithromax_500, 500).
bentuk_sediaan(zithromax_500, tablet).
usia_minimum_tahun(zithromax_500, 12).
kategori_kehamilan(zithromax_500, 'B').

obat(erysanbe_500).
nama_dagang(erysanbe_500, 'Erysanbe 500 mg').
status_resep(erysanbe_500, obat_keras).
butuh_resep(erysanbe_500, true).
termasuk_golongan(erysanbe_500, makrolida).
mengandung_zat_aktif(erysanbe_500, eritromisin).
diindikasikan_untuk(erysanbe_500, infeksi_bakteri).
diproduksi_oleh(erysanbe_500, sanbe_farma).
kekuatan_dosis_mg(erysanbe_500, 500).
bentuk_sediaan(erysanbe_500, kaplet).
usia_minimum_tahun(erysanbe_500, 12).
kategori_kehamilan(erysanbe_500, 'B').

% --- Antihipertensi & Antidiabetik ---
obat(capoten_25).
nama_dagang(capoten_25, 'Capoten 25 mg').
status_resep(capoten_25, obat_keras).
butuh_resep(capoten_25, true).
termasuk_golongan(capoten_25, ace_inhibitor).
mengandung_zat_aktif(capoten_25, kaptopril).
diindikasikan_untuk(capoten_25, hipertensi).
diproduksi_oleh(capoten_25, kalbe_farma).
kekuatan_dosis_mg(capoten_25, 25).
bentuk_sediaan(capoten_25, tablet).
usia_minimum_tahun(capoten_25, 18).
kategori_kehamilan(capoten_25, 'D').

obat(norvask_5).
nama_dagang(norvask_5, 'Norvask 5 mg').
status_resep(norvask_5, obat_keras).
butuh_resep(norvask_5, true).
termasuk_golongan(norvask_5, antihipertensi).
mengandung_zat_aktif(norvask_5, amlodipin).
diindikasikan_untuk(norvask_5, hipertensi).
diproduksi_oleh(norvask_5, pfizer_indonesia).
kekuatan_dosis_mg(norvask_5, 5).
bentuk_sediaan(norvask_5, tablet).
usia_minimum_tahun(norvask_5, 18).
kategori_kehamilan(norvask_5, 'C').

obat(concor_5).
nama_dagang(concor_5, 'Concor 5 mg').
status_resep(concor_5, obat_keras).
butuh_resep(concor_5, true).
termasuk_golongan(concor_5, beta_blocker).
mengandung_zat_aktif(concor_5, bisoprolol).
diindikasikan_untuk(concor_5, hipertensi).
diproduksi_oleh(concor_5, merck_indonesia).
kekuatan_dosis_mg(concor_5, 5).
bentuk_sediaan(concor_5, tablet).
usia_minimum_tahun(concor_5, 18).
kategori_kehamilan(concor_5, 'C').

obat(glucophage_500).
nama_dagang(glucophage_500, 'Glucophage 500 mg').
status_resep(glucophage_500, obat_keras).
butuh_resep(glucophage_500, true).
termasuk_golongan(glucophage_500, antidiabetik).
mengandung_zat_aktif(glucophage_500, metformin).
diindikasikan_untuk(glucophage_500, diabetes_tipe_2).
diproduksi_oleh(glucophage_500, merck_indonesia).
kekuatan_dosis_mg(glucophage_500, 500).
bentuk_sediaan(glucophage_500, tablet).
usia_minimum_tahun(glucophage_500, 10).
kategori_kehamilan(glucophage_500, 'B').

% --- Antasida & Herbal (sengaja tanpa kategori_kehamilan untuk uji informasi tidak lengkap CQ9) ---
obat(promag_tablet).
nama_dagang(promag_tablet, 'Promag Tablet Kunyah').
status_resep(promag_tablet, obat_bebas).
butuh_resep(promag_tablet, false).
termasuk_golongan(promag_tablet, antasida).
mengandung_zat_aktif(promag_tablet, hidrotalsit).
mengandung_zat_aktif(promag_tablet, magnesium_hidroksida).
diindikasikan_untuk(promag_tablet, tukak_lambung_indikasi).
diproduksi_oleh(promag_tablet, kalbe_farma).
kekuatan_dosis_mg(promag_tablet, 400).
bentuk_sediaan(promag_tablet, tablet_kunyah).
usia_minimum_tahun(promag_tablet, 6).

obat(tolak_angin_herbal).
nama_dagang(tolak_angin_herbal, 'Tolak Angin Cair').
status_resep(tolak_angin_herbal, obat_bebas).
butuh_resep(tolak_angin_herbal, false).
termasuk_golongan(tolak_angin_herbal, herbal_terstandar).
mengandung_zat_aktif(tolak_angin_herbal, ekstrak_jahe).
diindikasikan_untuk(tolak_angin_herbal, nyeri_ringan).
diproduksi_oleh(tolak_angin_herbal, sido_muncul).
kekuatan_dosis_mg(tolak_angin_herbal, 1500).
bentuk_sediaan(tolak_angin_herbal, cair).
usia_minimum_tahun(tolak_angin_herbal, 12).

obat(mylanta_sirup).
nama_dagang(mylanta_sirup, 'Mylanta Suspensi').
status_resep(mylanta_sirup, obat_bebas).
butuh_resep(mylanta_sirup, false).
termasuk_golongan(mylanta_sirup, antasida).
mengandung_zat_aktif(mylanta_sirup, aluminium_hidroksida).
mengandung_zat_aktif(mylanta_sirup, magnesium_hidroksida).
diindikasikan_untuk(mylanta_sirup, tukak_lambung_indikasi).
diproduksi_oleh(mylanta_sirup, pfizer_indonesia).
kekuatan_dosis_mg(mylanta_sirup, 400).
bentuk_sediaan(mylanta_sirup, suspensi).
usia_minimum_tahun(mylanta_sirup, 6).

% ---------------------------------------------------------------------
% 4. FACTS: Kesetaraan Terapi, Interaksi Zat Aktif, dan Kontraindikasi
% ---------------------------------------------------------------------

setara_terapi_dasar(sanmol_500, panadol_500).

% Pasangan interaksi disimpan satu arah; rule simetris melengkapi arah sebaliknya.
berinteraksi_zat(warfarin, aspirin, mayor).
berinteraksi_zat(warfarin, ibuprofen, mayor).
berinteraksi_zat(warfarin, asam_mefenamat, mayor).
berinteraksi_zat(warfarin, eritromisin, moderat).
berinteraksi_zat(ibuprofen, kaptopril, moderat).
berinteraksi_zat(aspirin, kaptopril, moderat).
berinteraksi_zat(ibuprofen, aspirin, moderat).
berinteraksi_zat(metformin, kaptopril, minor).

kontraindikasi_zat(warfarin, kehamilan).
kontraindikasi_zat(kaptopril, kehamilan).
kontraindikasi_zat(aspirin, kehamilan).
kontraindikasi_zat(aspirin, tukak_lambung).
kontraindikasi_zat(ibuprofen, tukak_lambung).
kontraindikasi_zat(ibuprofen, gangguan_ginjal).
kontraindikasi_zat(asam_mefenamat, tukak_lambung).
kontraindikasi_zat(asam_mefenamat, gangguan_ginjal).
kontraindikasi_zat(metformin, gangguan_ginjal).
kontraindikasi_zat(amoksisilin, alergi_penisilin).
kontraindikasi_zat(parasetamol, gangguan_hati).

% ---------------------------------------------------------------------
% 5. FACTS: Data Pasien Uji
% ---------------------------------------------------------------------

pasien(pasien_budi).
pasien(pasien_sari).
pasien(pasien_dewi).
pasien(pasien_andi).

sedang_mengonsumsi(pasien_budi, simarc_2).
sedang_mengonsumsi(pasien_andi, capoten_25).

memiliki_kondisi(pasien_budi, tukak_lambung).
memiliki_kondisi(pasien_sari, alergi_penisilin).
memiliki_kondisi(pasien_dewi, kehamilan).
memiliki_kondisi(pasien_andi, gangguan_ginjal).

% ---------------------------------------------------------------------
% 6. RULES: Aturan Inferensi, Rekursi, dan Negation-as-Failure
% ---------------------------------------------------------------------

% R1 (Rekursif): Menelusuri hierarki golongan secara transitif ke atas.
sub_golongan_rekursif(Sub, Super) :-
    sub_golongan_dari(Sub, Super).
sub_golongan_rekursif(Sub, Super) :-
    sub_golongan_dari(Sub, Mid),
    sub_golongan_rekursif(Mid, Super).

% R2: Obat termasuk suatu golongan baik secara langsung maupun lewat subgolongan.
termasuk_golongan_efektif(Obat, Gol) :-
    termasuk_golongan(Obat, Gol).
termasuk_golongan_efektif(Obat, Gol) :-
    termasuk_golongan(Obat, Sub),
    sub_golongan_rekursif(Sub, Gol).

% R3: Sifat simetris untuk interaksi antar zat aktif.
berinteraksi_zat_simetris(Z1, Z2, Tingkat) :-
    berinteraksi_zat(Z1, Z2, Tingkat).
berinteraksi_zat_simetris(Z1, Z2, Tingkat) :-
    berinteraksi_zat(Z2, Z1, Tingkat).

% R4: Sifat simetris untuk kesetaraan terapi obat.
setara_terapi(O1, O2) :-
    setara_terapi_dasar(O1, O2).
setara_terapi(O1, O2) :-
    setara_terapi_dasar(O2, O1).

% R5 & R6: Dua obat berbeda berinteraksi jika zat aktif di dalamnya saling berinteraksi.
berinteraksi_obat_tingkat(O1, O2, Z1, Z2, Tingkat) :-
    obat(O1),
    obat(O2),
    O1 \= O2,
    mengandung_zat_aktif(O1, Z1),
    mengandung_zat_aktif(O2, Z2),
    berinteraksi_zat_simetris(Z1, Z2, Tingkat).

berinteraksi_obat(O1, O2) :-
    berinteraksi_obat_tingkat(O1, O2, _, _, _).

% R7: Obat kombinasi memiliki minimal dua zat aktif berbeda.
obat_kombinasi(Obat) :-
    obat(Obat),
    mengandung_zat_aktif(Obat, Z1),
    mengandung_zat_aktif(Obat, Z2),
    Z1 \= Z2.

% R8: Obat berisiko interaksi mengandung zat aktif yang punya catatan interaksi.
obat_berisiko_interaksi(Obat) :-
    obat(Obat),
    mengandung_zat_aktif(Obat, Z),
    berinteraksi_zat_simetris(Z, _, _).

% R9 & R10: Kontraindikasi obat diturunkan dari zat aktif yang dikandungnya.
obat_kontraindikasi_kondisi(Obat, Kondisi) :-
    obat(Obat),
    mengandung_zat_aktif(Obat, Z),
    kontraindikasi_zat(Z, Kondisi).

obat_kontraindikasi_hamil(Obat) :-
    obat_kontraindikasi_kondisi(Obat, kehamilan).

% R11: Obat tidak aman jika berinteraksi dengan obat rutin pasien atau kontraindikasi.
tidak_aman_untuk_pasien(Pasien, Obat) :-
    sedang_mengonsumsi(Pasien, ObatRutin),
    berinteraksi_obat(Obat, ObatRutin).
tidak_aman_untuk_pasien(Pasien, Obat) :-
    memiliki_kondisi(Pasien, Kondisi),
    obat_kontraindikasi_kondisi(Obat, Kondisi).

% R12 (Negation-as-Failure): Mengikat Obat lebih dulu agar \+ aman dievaluasi pada ground term.
aman_untuk_pasien(Pasien, Obat) :-
    obat(Obat),
    \+ tidak_aman_untuk_pasien(Pasien, Obat).

% R13: Rekomendasi obat dari golongan tertentu yang aman bagi pasien.
rekomendasi_obat_aman(Pasien, Golongan, Obat) :-
    termasuk_golongan_efektif(Obat, Golongan),
    aman_untuk_pasien(Pasien, Obat).

% R14: Substitusi obat dengan indikasi sama tanpa zat pemicu alergi tertentu.
obat_alternatif_tanpa_zat(ObatAsal, ZatAlergi, ObatAlt) :-
    diindikasikan_untuk(ObatAsal, Indikasi),
    diindikasikan_untuk(ObatAlt, Indikasi),
    ObatAsal \= ObatAlt,
    \+ mengandung_zat_aktif(ObatAlt, ZatAlergi).

% R15 (CWA pada CQ8): Tidak ada bukti interaksi berarti dianggap tidak berinteraksi.
tidak_berinteraksi_dengan(Obat, ObatTarget) :-
    obat(Obat),
    obat(ObatTarget),
    Obat \= ObatTarget,
    \+ berinteraksi_obat(Obat, ObatTarget).

% R16 (CWA pada CQ9): Menganggap tidak tercatat kontraindikasi sebagai aman hamil.
belum_tercatat_kategori_hamil(Obat) :-
    obat(Obat),
    \+ kategori_kehamilan(Obat, _).

aman_hamil_cwa(Obat) :-
    obat(Obat),
    \+ obat_kontraindikasi_hamil(Obat).
