<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 4101.csd: Voices from a Multiphonic
; Ileana Perez Velazquez. From The Csound Book, CD-ROM chapter 41. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1                 ; TWO VOICES OF FIVE FORMANTS, WITH GLISSANDI
; P4 FUNDAMENTAL TO WHICH ALL THE FORMANTS GO
; P5 TO P9 FREQUENCIES OF THE FORMANTS, P10 TO P14 THEIR AMPLITUDES IN DB
; P15 TO P19 FIRST VOICE, P20 TO P24 SECOND VOICE: FUNDAMENTALS FROM THE MULTIPHONIC
; FIRST VOICE: DOWN TO P4, AND BACK
kgliss1   linseg    p15, p3/2, p4, p3/3, p15, p3/3, p15
kgliss2   linseg    p16, p3/3, p4, p3/3, p16, p3/3, p16
kgliss3   linseg    p17, p3/3, p4, p3/3, p17, p3/3, p17
kgliss4   linseg    p18, p3/3, p4, p3/4, p18, p3/3, p18
kgliss5   linseg    p19, p3/3, p4, p3/4, p19, p3/3, p19
; SECOND VOICE: DOWN TO P4
kgliss6   linseg    p20, p3, p4
kgliss7   linseg    p21, p3, p4
kgliss8   linseg    p22, p3, p4
kgliss9   linseg    p23, p3, p4
kgliss10  linseg    p24, p3, p4
kamp      linseg    0, .15*p3, .05, .58*p3, .1, .27*p3, 0
kamp2     =         kamp
krand     randh     p4*.1, .5
; VIBRATO FOR BOTH VOICES
kvib1     linseg    .1, p3*.001, p10*.3, p3*.06, p10*.01, p3*.3, 0
kvib2     linseg    .1, p3*.001, p11*.3, p3*.06, p11*.01, p3*.3, 0
kvib3     linseg    .1, p3*.001, p12*.3, p3*.06, p12*.01, p3*.3, 0
kvib4     linseg    .1, p3*.001, p13*.3, p3*.06, p13*.01, p3*.3, 0
kvib5     linseg    .1, p3*.001, p14*.3, p3*.06, p14*.01, p3*.3, 0
avib1     oscil     kvib1, p4/50+krand, 1
avib2     oscil     kvib2, p4/50+krand, 1
avib3     oscil     kvib3, p4/50+krand, 1
avib4     oscil     kvib4, p4/50+krand, 1
avib5     oscil     kvib5, p4/50+krand, 1
irise     =         .003              ; THE GRAINS
idur      =         .02
idec      =         .007
iolaps    =         500
kband     linseg    0, p3/2, 6, p3/2, 0 ; FORMANT BANDWIDTH
asig1     fof       kamp*ampdb(p10), kgliss1+avib1, p5, 0, kband, irise, idur, idec, iolaps, 1, 1, p3
asig2     fof       kamp*ampdb(p11), kgliss2+avib2, p6, 0, kband, irise, idur, idec, iolaps, 1, 1, p3
asig3     fof       kamp*ampdb(p12), kgliss3+avib3, p7, 0, kband, irise, idur, idec, iolaps, 1, 1, p3
asig4     fof       kamp2*ampdb(p13), kgliss4+avib4, p8, 0, kband, irise, idur, idec, iolaps, 1, 1, p3
asig5     fof       kamp2*ampdb(p14), kgliss5+avib5, p9, 0, kband, irise, idur, idec, iolaps, 1, 1, p3
asig6     fof       kamp*ampdb(p10), kgliss6+avib1, p5, 0, kband, irise, idur, idec, iolaps, 1, 1, p3
asig7     fof       kamp*ampdb(p11), kgliss7+avib2, p6, 0, kband, irise, idur, idec, iolaps, 1, 1, p3
asig8     fof       kamp*ampdb(p12), kgliss8+avib3, p7, 0, kband, irise, idur, idec, iolaps, 1, 1, p3
asig9     fof       kamp2*ampdb(p13), kgliss9+avib4, p8, 0, kband, irise, idur, idec, iolaps, 1, 1, p3
asig10    fof       kamp2*ampdb(p14), kgliss10+avib5, p9, 0, kband, irise, idur, idec, iolaps, 1, 1, p3
asum1     =         asig1+asig2+asig3+asig4+asig5
asum2     =         asig6+asig7+asig8+asig9+asig10
          outall    (asum1+asum2)*.7 ; WAS *2300, FOR 32768
          endin
</CsInstruments>
<CsScore>
f1   0  1024  9 1 1 0 ; SINE

; TO 440 HZ
; ins  strt  dur  fund  frm1  frm2  frm3  frm4  frm5  a1  a2  a3   a4   a5   g1   g2    g3    g4    g5    h1    h2    h3    h4    h5
i 1    0     14   440   650   1100  2860  3300  4500  0   -8  -13  -12  -19  426  1305  1380  1583  1653  1870  1904  2093  2184  2372

; TO THE LOWER FORMANT OF THE MULTIPHONIC
; ins  strt  dur  fund  frm1  frm2  frm3  frm4  frm5  a1  a2  a3   a4   a5   g1   g2    g3    g4    g5    h1    h2    h3    h4    h5
i 1    7     7    789   609   1000  2450  2700  3240  0   -6  -12  -25  -34  789  1305  1380  1583  1653  1870  1904  2093  2184  2372

; TO 110 HZ
; ins  strt  dur  fund  frm1  frm2  frm3  frm4  frm5  a1  a2  a3   a4   a5   g1   g2    g3    g4    g5    h1    h2    h3    h4    h5
i 1    14    7    110   609   1000  2450  2700  3240  0   -6  -12  -25  -34  426  1305  1380  1583  1653  1870  1904  2093  2184  2372

; TO THE HIGHER FORMANT
; ins  strt  dur  fund  frm1  frm2  frm3  frm4  frm5  a1  a2  a3   a4   a5   g1   g2    g3    g4    g5    h1    h2    h3    h4    h5
i 1    16    7    2524  609   1000  2450  2700  3240  0   -6  -12  -25  -34  426  1305  1380  1583  1653  1870  1904  2093  2184  2372
</CsScore>
</CsoundSynthesizer>
