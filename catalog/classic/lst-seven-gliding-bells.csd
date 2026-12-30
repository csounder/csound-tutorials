<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; lst-seven-gliding-bells.csd: Seven Voices for Heine
; Joachim Heintz. From The Csound Catalog: Last Finds. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; aufstieg exponentiell, abstieg linear (sonst zu plï¿½tzlich am anfang)

          seed      0
giSin     ftgen     0, 0, 4096, 10, 1
gipartmod1 ftgen     1, 0, 16, -2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1 ; wird durch ftmorf ï¿½berschrieben
gipartmod2 ftgen     13, 0, 16, -2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1 ; normales spektrum
gipartmod3 ftgen     12, 0, 16, -2, 2, 1.7, 1.3, 1, 1, .8, .6, .4, .2, 0 ; tief
gipartmod4 ftgen     14, 0, 16, -2, 0, .2, .4, .6, .8, 1, 1.5, 2, 2.5, 3 ; hoch
gipartmod5 ftgen     11, 0, 16, -5, 3, 10, 0.001                ; sehr tief
gipartmod6 ftgen     15, 0, 16, -5, 0.001, 10, 3                ; sehr hoch

          opcode    jh_glocksin10, a, kkkkiiik

kfreq, kamp, kabwdb, kabwfreq, ifn, iphs, ifnpartmod, kvib xin

; kfreq  = freq in hz
; kamp  = amp in db (die resultierenden db sind hï¿½her wegen der additionen der 10 teiltï¿½ne)
; kabwdb  = maximal mï¿½gliche abweichung in db (nach unten und oben)
; kfreqabw = frequenz der verï¿½nderung fï¿½r randomi
; ifn  = ftable nummer fï¿½r sinus
; iphs  = phase. wenn negativ, keine initialisierung
; ifnpartmod = ftable mit faktoren in den indices 0-9 zur verï¿½nderung der gewichtung der teiltï¿½ne
; kvib  = frequenzmodulation fï¿½r vibrato oder zittern.
; den eingegeben wert stellt man sich fï¿½r die mitte des klanges (zwischen den teiltï¿½nen 5 und 6) vor
; er wird dann je nach tonhï¿½he der teiltï¿½ne modifiziert

; amplituden
iampfac1  =         .05
iampfac2  =         .1
iampfac3  =         .23
iampfac4  =         .3                                          ; 1
iampfac5  =         .2
iampfac6  =         .18
iampfac7  =         .1
iampfac8  =         .067
iampfac9  =         .05
iampfac10 =         .04                                         ; .3

; verï¿½nderung durch ifnpartmod
kpartmod1 table     0, ifnpartmod
kpartmod2 table     1, ifnpartmod
kpartmod3 table     2, ifnpartmod
kpartmod4 table     3, ifnpartmod
kpartmod5 table     4, ifnpartmod
kpartmod6 table     5, ifnpartmod
kpartmod7 table     6, ifnpartmod
kpartmod8 table     7, ifnpartmod
kpartmod9 table     8, ifnpartmod
kpartmod10 table     9, ifnpartmod

kampa     =         ampdb(kamp)                                 ; absolute amplituden
kamp1     =         kampa * iampfac1 * kpartmod1
kamp2     =         kampa * iampfac2 * kpartmod2
kamp3     =         kampa * iampfac3 * kpartmod3
kamp4     =         kampa * iampfac4 * kpartmod4
kamp5     =         kampa * iampfac5 * kpartmod5
kamp6     =         kampa * iampfac6 * kpartmod6
kamp7     =         kampa * iampfac7 * kpartmod7
kamp8     =         kampa * iampfac8 * kpartmod8
kamp9     =         kampa * iampfac9 * kpartmod9
kamp10    =         kampa * iampfac10 * kpartmod10

; tatsï¿½chliche db-werte ohne abweichung
kamp1db   =         dbamp(kamp1)
kamp2db   =         dbamp(kamp2)
kamp3db   =         dbamp(kamp3)
kamp4db   =         dbamp(kamp4)
kamp5db   =         dbamp(kamp5)
kamp6db   =         dbamp(kamp6)
kamp7db   =         dbamp(kamp7)
kamp8db   =         dbamp(kamp8)
kamp9db   =         dbamp(kamp9)
kamp10db  =         dbamp(kamp10)

; db-werte mit zufallsabweichung
kamp1db   randomi   kamp1db-kabwdb, kamp1db+kabwdb, kabwfreq
kamp2db   randomi   kamp2db-kabwdb, kamp2db+kabwdb, kabwfreq
kamp3db   randomi   kamp3db-kabwdb, kamp3db+kabwdb, kabwfreq
kamp4db   randomi   kamp4db-kabwdb, kamp4db+kabwdb, kabwfreq
kamp5db   randomi   kamp5db-kabwdb, kamp5db+kabwdb, kabwfreq
kamp6db   randomi   kamp6db-kabwdb, kamp6db+kabwdb, kabwfreq
kamp7db   randomi   kamp7db-kabwdb, kamp7db+kabwdb, kabwfreq
kamp8db   randomi   kamp8db-kabwdb, kamp8db+kabwdb, kabwfreq
kamp9db   randomi   kamp9db-kabwdb, kamp9db+kabwdb, kabwfreq
kamp10db  randomi   kamp10db-kabwdb, kamp10db+kabwdb, kabwfreq

; frequenzen/verhï¿½ltnisse
ifreqfac1 =         272/437
ifreqfac2 =         538/437
ifreqfac3 =         874/437
ifreqfac4 =         1281/437
ifreqfac5 =         1755/437
ifreqfac6 =         2264/437
ifreqfac7 =         2813/437
ifreqfac8 =         3389/437
ifreqfac9 =         4822/437
ifreqfac10 =         5255/437

; verhï¿½ltnisse fï¿½r das aufmodulierte signal
imittel   =         2000/437
imodfac1  =         ifreqfac1/imittel
imodfac2  =         ifreqfac2/imittel
imodfac3  =         ifreqfac3/imittel
imodfac4  =         ifreqfac4/imittel
imodfac5  =         ifreqfac5/imittel
imodfac6  =         ifreqfac6/imittel
imodfac7  =         ifreqfac7/imittel
imodfac8  =         ifreqfac8/imittel
imodfac9  =         ifreqfac9/imittel
imodfac10 =         ifreqfac10/imittel

asin1     oscili    ampdb(kamp1db), kfreq*ifreqfac1 + kvib*imodfac1, ifn, iphs
asin2     oscili    ampdb(kamp2db), kfreq*ifreqfac2 + kvib*imodfac2, ifn, iphs
asin3     oscili    ampdb(kamp3db), kfreq*ifreqfac3 + kvib*imodfac3, ifn, iphs
asin4     oscili    ampdb(kamp4db), kfreq*ifreqfac4 + kvib*imodfac4, ifn, iphs
asin5     oscili    ampdb(kamp5db), kfreq*ifreqfac5 + kvib*imodfac5, ifn, iphs
asin6     oscili    ampdb(kamp6db), kfreq*ifreqfac6 + kvib*imodfac6, ifn, iphs
asin7     oscili    ampdb(kamp7db), kfreq*ifreqfac7 + kvib*imodfac7, ifn, iphs
asin8     oscili    ampdb(kamp8db), kfreq*ifreqfac8 + kvib*imodfac8, ifn, iphs
asin9     oscili    ampdb(kamp9db), kfreq*ifreqfac9 + kvib*imodfac9, ifn, iphs
asin10    oscili    ampdb(kamp10db), kfreq*ifreqfac10 + kvib*imodfac10, ifn, iphs

alle      sum       asin1, asin2, asin3, asin4, asin5, asin6, asin7, asin8, asin9, asin10
          xout      alle
          endop

          instr     1
idur1     =         p4
idur2     =         p5
idur3     =         p6
idur4     =         p7
idur5     =         p8
ifreq1    =         p9
ifreq2    =         p10
ifreq3    =         p11
ifreq4    =         p12
ifreq5    =         p13
ifreq6    =         p14
iabwdb1   =         p15                                         ; maximum der db-abweichung der 10 teiltï¿½ne nach oben und unten
iabwdb2   =         p16
iabwdb3   =         p17
iabwdb4   =         p18
iabwdb5   =         p19
iabwdb6   =         p20
iabwfq1   =         p21                                         ; freq der neuen abw-werte
iabwfq2   =         p22
iabwfq3   =         p23
iabwfq4   =         p24
iabwfq5   =         p25
iabwfq6   =         p26
ifm1      =         p27                                         ; modulator-tiefe
ifm2      =         p28
ifm3      =         p29
ifm4      =         p30
ifm5      =         p31
ifm6      =         p32
ilaut     =         p33                                         ; in db und abhï¿½ngig von abwdb
ifdout    =         p34

kfreq     transeg   ifreq1, idur1, 3, ifreq2, idur2, 0, ifreq3, idur3, 0, ifreq4, idur4, -1, ifreq5, idur5, 0, ifreq6
kabwdb    linseg    iabwdb1, idur1, iabwdb2, idur2, iabwdb3, idur3, iabwdb4, idur4, iabwdb5, idur5, iabwdb6
kabwfq    linseg    iabwfq1, idur1, iabwfq2, idur2, iabwfq3, idur3, iabwfq4, idur4, iabwfq5, idur5, iabwfq6

; spektrale masken
ifnbas    =         1                                           ; tab nummer fï¿½r den output von ftmorf
ifnweg    =         10                                          ; tab nummer mit den tabellen durch die gegangen wird
kndx      linseg    0, idur1, 1, idur2, 2, idur3, 3, idur4, 4, idur5, 5 ; weg durch ftable 10
          ftmorf    kndx, ifnweg, ifnbas

; fm
kzittfq   randomi   10, 20, 1
kzittief  linseg    ifm1, idur1, ifm2, idur2, ifm3, idur3, ifm4, idur4, ifm5, idur5, ifm6
kzitt     oscili    kzittief, kzittfq, giSin

asin      jh_glocksin10 kfreq, ilaut, kabwdb, kabwfq, giSin, 0, ifnweg, kzitt
ahul      linen     asin, 0, p3, ifdout
ipan      =         (p34 - 4) / 6                               ; the seven voices from left to right
aL, aR    pan2      ahul, ipan
          outs      aL/32768, aR/32768

          endin
</CsInstruments>
<CsScore>
; the seven files of the piece in one score. All durations are a third of the original.
f 10 0 8 -2 12 13 15 14 13 11 11 11  ; weg durch die ftables/ spektralen masken (11=sehr tief bis 15=sehr hoch)
i 1 0 55.333 21.000 9.333 9.333 10.000 5.667 136 205 205 205 81.5  81.5  9 6 0 6 9 12 1 1 1 1 2 5 0 0 0
    0 0 8 55 10
i 1 0 55.333 21.333 8.667 8.667 11.333 5.333 151 272 272 272 97    97    9 6 0 6 9 12 1 1 1 1 2 5 0 0 0
    0 0 8 55 9
i 1 0 55.333 21.667 8.333 8.000 12.333 5.000 186 302 302 302 108.5 108.5 9 6 0 6 9 12 1 1 1 1 2 5 0 0 0
    0 0 8 55 8
i 1 0 55.333 22.000 8.000 7.667 13.000 4.667 217 326 326 326 136   136   9 6 0 6 9 12 1 1 1 1 2 5 0 0 0
    0 0 8 55 7
i 1 0 55.333 22.333 8.000 8.000 12.667 4.333 326 372 372 372 151   151   9 6 0 6 9 12 1 1 1 1 2 5 0 0 0
    0 0 8 55 6
i 1 0 55.333 22.667 8.333 8.000 12.333 4.000 388 388 388 388 186   186   9 6 0 6 9 12 1 1 1 1 2 5 0 0 0
    0 0 8 55 5
i 1 0 55.333 23.000 8.333 8.333 12.000 3.667 410 434 434 434 205   205   9 6 0 6 9 12 1 1 1 1 2 5 0 0 0
    0 0 8 55 4
e
</CsScore>
</CsoundSynthesizer>
