% =====================================================================
% SKRIP PENGUJIAN CQ1 - CQ9 (SWI-PROLOG)
% Jalankan: swipl -q -s katalog_obat.pl -s queries_prolog.pl -t halt
% =====================================================================

cetak_daftar([]).
cetak_daftar([H|T]) :-
    format('  - ~w~n', [H]),
    cetak_daftar(T).

run_all_cqs :-
    writeln('=== HASIL PENGUJIAN SWI-PROLOG (CQ1 - CQ9) ==='),

    % CQ1: Obat mengandung parasetamol beserta bentuk sediaan dan dosisnya
    writeln('\n[CQ1] Obat mengandung parasetamol (obat, bentuk_sediaan, dosis_mg):'),
    setof((O, B, D),
          (mengandung_zat_aktif(O, parasetamol), bentuk_sediaan(O, B), kekuatan_dosis_mg(O, D)),
          CQ1),
    cetak_daftar(CQ1),

    % CQ2: Obat keras untuk hipertensi beserta produsennya
    writeln('\n[CQ2] Obat keras untuk hipertensi (obat, produsen):'),
    setof((O, P),
          (status_resep(O, obat_keras), diindikasikan_untuk(O, hipertensi), diproduksi_oleh(O, P)),
          CQ2),
    cetak_daftar(CQ2),

    % CQ3: Semua obat golongan analgesik (langsung maupun via subgolongan)
    writeln('\n[CQ3] Obat golongan analgesik (inferensi rekursif):'),
    setof(O, termasuk_golongan_efektif(O, analgesik), CQ3),
    cetak_daftar(CQ3),

    % CQ4: Pasangan obat yang berpotensi saling berinteraksi (kanonik O1 @< O2)
    writeln('\n[CQ4] Pasangan obat berinteraksi (O1, O2, Z1, Z2, tingkat):'),
    setof((O1, O2, Z1, Z2, T),
          (berinteraksi_obat_tingkat(O1, O2, Z1, Z2, T), O1 @< O2),
          CQ4),
    cetak_daftar(CQ4),

    % CQ5a & CQ5b: Obat kombinasi dan obat berisiko interaksi
    writeln('\n[CQ5a] Obat kombinasi (>1 zat aktif):'),
    setof(O, obat_kombinasi(O), CQ5a),
    cetak_daftar(CQ5a),
    writeln('\n[CQ5b] Obat berisiko interaksi:'),
    setof(O, obat_berisiko_interaksi(O), CQ5b),
    cetak_daftar(CQ5b),

    % CQ6: Analgesik aman untuk pasien_budi (konsumsi simarc_2 + tukak_lambung)
    writeln('\n[CQ6] Analgesik aman untuk pasien_budi (minum simarc_2 & tukak_lambung):'),
    setof(O, rekomendasi_obat_aman(pasien_budi, analgesik, O), CQ6),
    cetak_daftar(CQ6),

    % CQ7: Obat alternatif pengganti amoxsan_500 tanpa amoksisilin
    writeln('\n[CQ7] Obat alternatif pengganti amoxsan_500 tanpa amoksisilin:'),
    setof(O, obat_alternatif_tanpa_zat(amoxsan_500, amoksisilin, O), CQ7),
    cetak_daftar(CQ7),

    % CQ8: Obat yang tidak berinteraksi dengan simarc_2 (CWA)
    writeln('\n[CQ8] Obat tanpa catatan interaksi dengan simarc_2 (CWA):'),
    setof(O, tidak_berinteraksi_dengan(O, simarc_2), CQ8),
    cetak_daftar(CQ8),

    % CQ9: Obat belum tercatat kategori kehamilannya + status aman hamil menurut CWA
    writeln('\n[CQ9a] Obat belum tercatat kategori kehamilannya:'),
    setof(O, belum_tercatat_kategori_hamil(O), CQ9a),
    cetak_daftar(CQ9a),
    writeln('\n[CQ9b] Obat dianggap aman hamil menurut CWA (tidak ada fakta kontraindikasi):'),
    setof(O, aman_hamil_cwa(O), CQ9b),
    cetak_daftar(CQ9b).

:- initialization(run_all_cqs, main).
