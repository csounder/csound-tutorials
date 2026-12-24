<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; smaragdis-alg4.csd: A Phrase on Algorithm 5
; Paris Smaragdis. From The Csound Catalog: Smaragdis Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

gal1      init      0
gar1      init      0
gal2      init      0
gar2      init      0
gal3      init      0
gar3      init      0

; INSTRUMENT 1   /    DX7  ALGORITHM 5

          instr     1

ifreq     =         cpspch(p4)                          ; p4 = NOTE
ifreq1    =         ifreq * p5                          ; p5,p6,p7 = CARRIER RATIO
ifreq2    =         ifreq * p6
ifreq3    =         ifreq * p7
isc       =         15

; CARRIER   ENVELOPES

kc1eg     oscil     isc * p11, 1 / p3, 2                ; p11-p16 = OP AMPLITUDE
kc2eg     oscil     isc * p12, 1 / p3, 4
kc3eg     oscil     isc * p13, 1 / p3, 6

; MODULATOR ENVELOPES

km1eg     oscil     isc * p14, 1 / p3, 3
km2eg     oscil     isc * p15, 1 / p3, 5
km3eg     oscil     isc * p16, 1 / p3, 7

; MODULATOR OSCILLATORS

am1       oscil     km1eg, p8  * ifreq1, 1              ; p8,p9,p10 = C:M RATIO
am2       oscil     km2eg, p9  * ifreq2, 1
amf       oscil     km3eg, p10 * ifreq3, 1
am3       oscil     km3eg, p10 * ifreq3 + p17 * amf, 1  ; p17=FEEDBACK

; CARRIER OSCILLATORS

ac1       oscil     kc1eg, ifreq1 + am1, 1
ac2       oscil     kc2eg, ifreq2 + am2, 1
ac3       oscil     kc3eg, ifreq3 + am3, 1

; PANNING LFO

kpan      oscil     .5, p19, 1

autl      =         (p18 * (ac1 + ac2 + ac3)) * kpan
autr      =         (p18 * (ac1 + ac2 + ac3)) * (1 - kpan)
          outs      autl/32768, autr/32768

gal1      =         autl
gar1      =         autr
          endin

; INSTRUMENT     2    /    THREE OPERATOR CHORUSED FM W/ PEG,VIB

          instr     2

ifreq     =         cpspch( p4)
imodrat   =         ifreq * 100 / 88

; ENVELOPES (CARRIER, MODULATOR, PITCH)

kenv      oscil     p5, 1 / p3, 8                       ; p5=CVL
kmen      oscil     p6, 1 / p3, 9                       ; p6=MVL
kpeg      oscil     p7, 1 / p3, 10                      ; p7=PLVL

; CHORUS PANNING AND VIBRATO

klfo      oscil     p10, p11, 1                         ; p10=CHDEPTH,p11=CHSPEED
kvib      oscil     p8, p9 + kmen, 1                    ; p8=VIBDEP,p9=VIBFR
kpan      oscil     .7, p16, 1                          ; p16=PANSPEED

; MODULATORS

a2mod     oscil     p14 * kmen, p13 * imodrat, 1        ; p14=2MVL,p13=2MODRAT
amod      oscil     kmen, imodrat + a2mod, 1

; CARRIERS

a1        oscil     kenv, ifreq + amod + kpeg + kvib, 1
a2        oscil     p12 * kenv, 2 * ifreq + amod + klfo + kpeg + kvib, 1 ; p12=CHLVL

autl      =         (p15 * (a1 + a2)) * kpan
autr      =         (p15 * (a1 + a2)) * (1 - kpan)
          outs      autl/32768, autr/32768

gal2      =         autl
gar2      =         autr
          endin

; INSTRUMENT 3   /    TWO OPERATOR CHORUSED FM

          instr     3

ifreq     =         p4

; ENVELOPES

kmeg      oscil     p8, 1 / p3, 12
kceg      oscil     p7, 1 / p3, 11

; OSCILATORS

am        oscil     kmeg, ifreq * p6, 1
ac        oscil     kceg, ifreq * p5 + am, 1
ac2       oscil     kceg, ifreq * p5 + am + 5, 1

autl      =         (p10 * (ac  + ac2)) * p9
autr      =         (p10 * (ac2  + ac)) * (1 - p9)
          outs      autl/32768, autr/32768

gal3      =         autl
gar3      =         autr
          endin

; TRUE STEREO REVERB INSTRUMENT

          instr     99

itime     =         p4
inorm     =         p5

gasl      =         (gal1 + gal2 + gal3) / inorm
gasr      =         (gar1 + gar2 + gar3) / inorm

aretl     reverb    gasl, itime
aretr     reverb    gasr, itime

          outs      aretl/32768, aretr/32768
          endin
</CsInstruments>
<CsScore>
t 0 40

; FUNCTIONS
f 1 0 4096 10 1
f 2 0 2048 7 0 4 1 750 .7 330 0
f 3 0 2048 7 0 5 1 550 .7 220 0
f 4 0 2048 7 0 5 1 800 .9 500 0
f 5 0 2048 7 0 105 1 700 .9 400 0
f 6 0 2048 7 0 105 1 800 .9 400 0
f 7 0 2048 7 0 105 1 700 .9 400 0
f 8 0 4096 7 0 496 1 3600 0
f 9 0 4096 7 0 1496 1 1600 0 1000 5
f 10 0 2048 7 0 2048 1
f 11 0 256 7 1 156 .3 100 0
f 12 0 256 7 1 56 .3 200 0
; NOTE LIST

i 99 0 10 3 8

i 3 5 .03 880 4 20 10000 1000  1  .7
i 3 + .   <   . .  .     <     <  .
i 3 . .   <   . .  .     <     <  .
i 3 . .   <   . .  .     <     <  .
i 3 . .   <   . .  .     <     <  .
i 3 . .   <   . .  .     <     <  .
i 3 . .   <   . .  .     <     <  .
i 3 . .   <   . .  .     <     <  .
i 3 . .   <   . .  .     <     <  .
i 3 . .   <   . .  .     <     <  .
i 3 . .   <   . .  .     <     <  .
i 3 . .   <   . .  .     <     <  .
i 3 . .   <   . .  .     <     <  .
i 3 . .   <   . .  .     <     <  .
i 3 . .   <   . .  .     <     <  .
i 3 . .   <   . .  .     <     <  .
i 3 . .   <   . .  .     <     <  .
i 3 . .   <   . .  .     <     <  .
i 3 . .   <   . .  .     <     <  .
i 3 . .   <   . .  .     <     <  .
i 3 . .   <   . .  .     <     <  .
i 3 . .   <   . .  .     <     <  .
i 3 . .   <   . .  .     <     <  .
i 3 . .   <   . .  .     <     <  .
i 3 . .   <   . .  .     <     <  .
i 3 . .   <   . .  .     <     <  .
i 3 . .   <   . .  .     <     <  .
i 3 . .   <   . .  .     <     <  .
i 3 . .   <   . .  .     <     0
i 3 . 1   800 . .  .     10000 .5 .

i 1 0 2 8.00 1 1 2 12.4 4.3 1.7 73 95 95 60 89 85 0 1.5 .3
i 1 1 2 8.08 . . . .    .   .   .  .  .  .  .  .  . 1.7 .
i 1 2 3 7.11 . . . .    .   .   .  .  .  .  .  .  . 1.3 .

i 2 0 6 7.00 200 300 100 5 5 6 6 30 1.4 20 1 1
e
</CsScore>
</CsoundSynthesizer>
