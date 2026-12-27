<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; bel-tunings.csd: Twenty-Four Tunings
; Joachim Heintz and Richard Boulanger. From The Csound Catalog: Dr.B's Bela Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

giT0      ftgen     50, 0, -14, -2, 2, 12, 2^(0/12), 2^(1/12), 2^(2/12), 2^(3/12), 2^(4/12), 2^(5/12), 2^(6/12), \
                      2^(7/12), 2^(8/12), 2^(9/12), 2^(10/12), 2^(11/12) ; 1: Halftones
giT1      ftgen     51, 0, -20, -2, 2, 18, 2^(0/18), 2^(1/18), 2^(2/18), 2^(3/18), 2^(4/18), 2^(5/18), 2^(6/18), \
                      2^(7/18), 2^(8/18), 2^(9/18), 2^(10/18), 2^(11/18), 2^(12/18), 2^(13/18), 2^(14/18), 2^(15/18), \
                      2^(16/18), 2^(17/18) ; 2: Third tones
giT2      ftgen     52, 0, -26, -2, 2, 24, 2^(0/24), 2^(1/24), 2^(2/24), 2^(3/24), 2^(4/24), 2^(5/24), 2^(6/24), \
                      2^(7/24), 2^(8/24), 2^(9/24), 2^(10/24), 2^(11/24), 2^(12/24), 2^(13/24), 2^(14/24), 2^(15/24), \
                      2^(16/24), 2^(17/24), 2^(18/24), 2^(19/24), 2^(20/24), 2^(21/24), 2^(22/24), \
                      2^(23/24) ; 3: Quarter tones
giT3      ftgen     53, 0, -2, -2, 2, -30                       ; 4: Fifth tones
giT4      ftgen     54, 0, -2, -2, 2, -36                       ; 5: Sixth tones
giT5      ftgen     55, 0, -2, -2, 2, -48                       ; 6: Eighth tones
giT6      ftgen     56, 0, -2, -2, 2, -72                       ; 7: Twelfth tones
giT7      ftgen     57, 0, -2, -2, 2, -96                       ; 8: Sixteenth tones
giT8      ftgen     58, 0, -27, -2, 5, 25, 5^(0/25), 5^(1/25), 5^(2/25), 5^(3/25), 5^(4/25), 5^(5/25), 5^(6/25), \
                      5^(7/25), 5^(8/25), 5^(9/25), 5^(10/25), 5^(11/25), 5^(12/25), 5^(13/25), 5^(14/25), 5^(15/25), \
                      5^(16/25), 5^(17/25), 5^(18/25), 5^(19/25), 5^(20/25), 5^(21/25), 5^(22/25), 5^(23/25), \
                      5^(24/25) ; 9: Stockhausen, Studie II
giT9      ftgen     59, 0, -14, -2, 2, 12, 1, 2187/2048, 9/8, 32/27, 81/64, 4/3, 729/512, 3/2, 6561/4096, 27/16, 16/9, 243/128 ; 10: Pythagorean
giT10     ftgen     60, 0, -14, -2, 2, 12, 1, cent(76), cent(193), cent(310), cent(386), cent(503), cent(579), \
                      cent(697), cent(773), cent(890), cent(1007), cent(1083) ; 11: Zarlino, 1/4 comma
giT11     ftgen     61, 0, -14, -2, 2, 12, 1, cent(90), cent(192), cent(294), cent(390), cent(498), cent(588), \
                      cent(696), cent(792), cent(888), cent(996), cent(1092) ; 12: Werckmeister III
giT12     ftgen     62, 0, -14, -2, 2, 12, 1, cent(90), cent(204), cent(294), cent(386), cent(498), cent(590), \
                      cent(702), cent(792), cent(895), cent(996), cent(1088) ; 13: Kirnberger II
giT13     ftgen     63, 0, -24, -2, 2, 22, 1, cent(90), cent(112), cent(182), cent(204), cent(294), cent(316), \
                      cent(386), cent(408), cent(498), cent(520), cent(590), cent(610), cent(702), cent(792), \
                      cent(814), cent(884), cent(906), cent(996), cent(1018), cent(1088), \
                      cent(1110) ; 14: Indian sruti I
giT14     ftgen     64, 0, -24, -2, 2, 22, 1, cent(68), cent(135), cent(200), cent(263), cent(325), cent(385), \
                      cent(444), cent(501), cent(557), cent(612), cent(666), cent(719), cent(771), cent(822), \
                      cent(872), cent(921), cent(969), cent(1017), cent(1064), cent(1110), \
                      cent(1155) ; 15: Indian sruti II
giT15     ftgen     65, 0, -15, -2, 3, 13, 3^(0/13), 3^(1/13), 3^(2/13), 3^(3/13), 3^(4/13), 3^(5/13), 3^(6/13), \
                      3^(7/13), 3^(8/13), 3^(9/13), 3^(10/13), 3^(11/13), 3^(12/13) ; 16: Bohlen-Pierce, equal
giT16     ftgen     66, 0, -15, -2, 3, 13, 1, 27/25, 25/21, 9/7, 7/5, 75/49, 5/3, 9/5, 49/25, 15/7, 7/3, 63/25, 25/9 ; 17: Bohlen-Pierce, just
giT17     ftgen     67, 0, -11, -2, 3, 9, 1, 27/25, 9/7, 7/5, 5/3, 9/5, 49/25, 7/3, 63/25 ; 18: BP mode Dur I
giT18     ftgen     68, 0, -11, -2, 3, 9, 1, 25/21, 9/7, 7/5, 5/3, 9/5, 15/7, 7/3, 63/25 ; 19: BP mode Dur II
giT19     ftgen     69, 0, -11, -2, 3, 9, 1, 25/21, 9/7, 75/49, 5/3, 9/5, 15/7, 7/3, 25/9 ; 20: BP mode Moll I (Delta)
giT20     ftgen     70, 0, -11, -2, 3, 9, 1, 27/25, 9/7, 7/5, 5/3, 9/5, 15/7, 7/3, 25/9 ; 21: BP mode Moll II (Pierce)
giT21     ftgen     71, 0, -11, -2, 3, 9, 1, 27/25, 9/7, 7/5, 5/3, 9/5, 49/25, 7/3, 25/9 ; 22: BP mode Gamma
giT22     ftgen     72, 0, -11, -2, 3, 9, 1, 27/25, 9/7, 7/5, 5/3, 9/5, 15/7, 7/3, 63/25 ; 23: BP mode Harmonic
giT23     ftgen     73, 0, -11, -2, 3, 9, 1, 25/21, 9/7, 7/5, 5/3, 9/5, 15/7, 7/3, 25/9 ; 24: BP mode Lambda
giSaw     ftgen     0, 0, 8192, 10, 1, 1/2, 1/3, 1/4, 1/5, 1/6, 1/7, 1/8, 1/9
giSquare  ftgen     0, 0, 8192, 10, 1, 0, 1/3, 0, 1/5, 0, 1/7, 0, 1/9, 0, 1/11
; the frequency of a key: the first number of a table is the frame (2 = octave, 3 = twelfth), the second the number of steps, then the steps
          opcode    TunedKey, i, iiii
ikey, itab, iref, ifrq xin
iframe    table     0, itab
isteps    table     1, itab
istep     =         ikey-iref
          if isteps < 0 then                                    ; equal steps, too many for a list
ires      =         ifrq*iframe^(istep/-isteps)
          else
iup       =         floor(istep/isteps)
ideg      =         istep-iup*isteps
irat      table     ideg+2, itab
ires      =         ifrq*iframe^iup*irat
          endif
          xout      ires
          endop
gkScale   init      0                                           ; Scale, 0 to 23: Halftones|Third tones|Quarter tones|Fifth tones|Sixth tones|Eighth tones|Twelfth tones|Sixteenth tones|Stockhausen Studie II|Pythagorean|Zarlino 1/4 comma|Werckmeister III|Kirnberger II|Indian sruti I|Indian sruti II|Bohlen-Pierce equal|Bohlen-Pierce just|BP mode Dur I|BP mode Dur II|BP mode Moll I (Delta)|BP mode Moll II (Pierce)|BP mode Gamma|BP mode Harmonic|BP mode Lambda
gkSound   init      4                                           ; Sound, 0 to 4: sine|saw|square|band-limited square|pluck
gkRef     init      60                                          ; Key of the reference tone, 24 to 96
gkFrq     init      261.63                                      ; Its frequency in Hz, 100 to 900
          instr     1                                           ; one note
iscale    =         (p6 > 0 ? p6-1 : i(gkScale))
ifreq     TunedKey  p4, 50+iscale, i(gkRef), i(gkFrq)
iamp      =         p5/127*.3
isound    =         i(gkSound)
          if isound == 0 then
anote     poscil    iamp, ifreq
          elseif isound == 1 then
anote     poscil    iamp*.6, ifreq, giSaw
          elseif isound == 2 then
anote     poscil    iamp*.7, ifreq, giSquare
          elseif isound == 3 then
anote     vco2      iamp*.6, ifreq, 10
          else
anote     pluck     iamp, ifreq, ifreq, 0, 1
          endif
aenv      linsegr   0, .005, 1, .1, 0
          outs      (anote*aenv)*3, (anote*aenv)*3
          endin
</CsInstruments>
<CsScore>
; a phrase for the keyboard: p4 = MIDI key, p5 = velocity, p6 = number of the scale (0 = the menu)
i 1 0.00  0.4 60 95 1
i 1 0.22  0.4 61 95 1
i 1 0.44  0.4 62 95 1
i 1 0.66  0.4 63 95 1
i 1 0.88  0.4 64 95 1
i 1 1.10  0.4 65 95 1
i 1 1.32  0.4 66 95 1
i 1 1.54  0.4 67 95 1
i 1 1.76  0.4 68 95 1
i 1 1.98  0.4 69 95 1
i 1 2.20  0.4 70 95 1
i 1 2.42  0.4 71 95 1
i 1 2.64  1.5 72 95 1
i 1 3.80  0.4 60 95 10
i 1 4.02  0.4 61 95 10
i 1 4.24  0.4 62 95 10
i 1 4.46  0.4 63 95 10
i 1 4.68  0.4 64 95 10
i 1 4.90  0.4 65 95 10
i 1 5.12  0.4 66 95 10
i 1 5.34  0.4 67 95 10
i 1 5.56  0.4 68 95 10
i 1 5.78  0.4 69 95 10
i 1 6.00  0.4 70 95 10
i 1 6.22  0.4 71 95 10
i 1 6.44  1.5 72 95 10
i 1 7.60  0.4 60 95 14
i 1 7.82  0.4 61 95 14
i 1 8.04  0.4 62 95 14
i 1 8.26  0.4 63 95 14
i 1 8.48  0.4 64 95 14
i 1 8.70  0.4 65 95 14
i 1 8.92  0.4 66 95 14
i 1 9.14  0.4 67 95 14
i 1 9.36  0.4 68 95 14
i 1 9.58  0.4 69 95 14
i 1 9.80  0.4 70 95 14
i 1 10.02 0.4 71 95 14
i 1 10.24 1.5 72 95 14
i 1 11.40 0.4 60 95 17
i 1 11.62 0.4 61 95 17
i 1 11.84 0.4 62 95 17
i 1 12.06 0.4 63 95 17
i 1 12.28 0.4 64 95 17
i 1 12.50 0.4 65 95 17
i 1 12.72 0.4 66 95 17
i 1 12.94 0.4 67 95 17
i 1 13.16 0.4 68 95 17
i 1 13.38 0.4 69 95 17
i 1 13.60 0.4 70 95 17
i 1 13.82 0.4 71 95 17
i 1 14.04 1.5 72 95 17
i 1 15.20 0.4 60 95 21
i 1 15.42 0.4 61 95 21
i 1 15.64 0.4 62 95 21
i 1 15.86 0.4 63 95 21
i 1 16.08 0.4 64 95 21
i 1 16.30 0.4 65 95 21
i 1 16.52 0.4 66 95 21
i 1 16.74 0.4 67 95 21
i 1 16.96 0.4 68 95 21
i 1 17.18 0.4 69 95 21
i 1 17.40 0.4 70 95 21
i 1 17.62 0.4 71 95 21
i 1 17.84 1.5 72 95 21
e
</CsScore>
</CsoundSynthesizer>
