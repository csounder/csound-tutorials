<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; ct3-reach.csd: Reach
; Chris Dale. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Chris Dale
; 10/7/04
; REACH, for Three Instruments
; working through chord cycle with three instruments with subtly shifting parameters. the central harmonic instr (pluck) is balanced by the mechanized grain noise, and the organic twigs and leaves sample
gapan     init      0
          instr     1   ; background grain cloud.

idur      =         p3  ; init block
iamp      =         ampdb(p4)
ifrq      =         cpspch(p5)
ifun      =         p6
iatk      =         p7
irel      =         p8
igrainfun =         p9
ioamp1    =         p10
iofrq1    =         p11
ioamp2    =         p12
iofrq2    =         p13
ioamp3    =         p14
iofrq3    =         p15
; ioamp4 =  p16
; iofrq4 =  p17
kdoscil   oscil     ioamp1, iofrq1, 3
kaoscil   oscil     ioamp2, iofrq2, 3
kposcil   oscil     ioamp3, iofrq3, 3
; kgoscil oscil  ioamp4, iofrq4, 3
asig1     grain     iamp, ifrq, kdoscil, kaoscil, kposcil, .7, ifun, 2, .7
aenv      linen     asig1, iatk, idur, irel
          outs      aenv/40960, aenv/40960
          endin

          instr     2   ; pluck with vibrato and chorus, global pan
idur      =         p3
iamp      =         ampdb(p4)
ifrq      =         cpspch(p5)
ifun      =         p6
iatk      =         p7
irel      =         p8
ivibdel   =         p9
imoddpt   =         p10
imodfrq   =         p11
kenv      linen     iamp, iatk, idur, irel
kvibenv   linseg    0, ivibdel, 1, idur-ivibdel, .3
kvib      oscil     kvibenv*imoddpt, imodfrq, 1
asig1     pluck     kenv, ifrq+kvib, ifrq, ifun, 1
asig2     pluck     kenv, ifrq+kvib, ifrq*1.001, ifun, 1
amix      =         asig1+asig2
          outs      (amix*0)/40960, (amix*0)/40960
gapan     =         gapan+ (amix)
          endin

          instr     3
idur      =         p3
istrt     =         p4
iend      =         p5
kline     line      istrt, idur, iend
apan      =         gapan
          outs      (apan*kline)/40960, (apan*(1-kline))/40960
gapan     =         0
          endin

          instr     4   ; twigs and leaves sample
idur      =         p3
ifrq      =         p4
iatk      =         p5
irel      =         p6
asamp     diskin    "twigs.aif", p4
asamp     =         asamp*32768
aenv      linen     asamp, p5, p3, p6
          outs      aenv/40960, aenv/40960
          endin
</CsInstruments>
<CsScore>
f 1 0 4096 10 1

f 2 0 4096 20 2

f 3 0 1024 7 0 256 1 256 .5 256 .5 256 0

; chord cycle. chords alternating between two rhythmic schemes. range of each voice of the chords have been assigned through aleotoric process.
; I

i 1 0 12 40 8.00 1 3 5 2 100 1.95 5 2 1000 2.05

;  instr strt  dur  amp  frq  fun  atk   rel  lfodel  lfodpth  lfofrq

i 3 0 25 1 0

i 2 0 12 78 7.00 1 0 6 1 1 2

i . 1.87 10.13 70 7.11 . . 6 < < <

i . 1 11 75 8.01 . 2 5.5 . . .

i . .85 11.15 78 9.00 . 0 6 . . .

i . 2.3 9.7 68 9.05 . 1.5 7 . . .

i . 3.5 7 72 10.04 . 0 6.5 5 2.2 1.2

i . 13.5 8 . 9.01 . .5 6 . 1 2

i . 15 7 . 9.08 . .01 6 . . .

i 4 10 15 1 6 6

s

; II

i 3 1 14.5 .2 .8

i 1 1 11 40 9.02 1 4.5 3 2 500 1.95 75 2 750 2.05

i 1 2 9 50 7.00 1 .1 3 1 1 2

i 2 3 11 80 7.04 1 0 4.5 < < <

i 2 4.87 7.13 ~ 7.11 . . . . . .

i 2 4 9.4 . 7.12 . . . . . .

i 2 3.85 10.15 . 9.01 . . . . . .

i 2 5.3 8.7 . 9.08 . . . . . .

i 2 6.5 8 65 10.03 . . . 10 4 5

; sample
; instr3  strt  dur  frq  atk rel

i 4 10 5 1 6 6

; III

; instr1  strt  dur  amp  pch  fun  atk  rel  grainfun  damp  dfq  aamp afrq  pamp  pfrq  gamp  gfrq

; IV

; V

;  instr2 strt  dur  amp  frq  fun  atk   rel  lfodel  lfodpth  lfofrq

; VI

; VII

; VIII

; IX

; instr1  strt  dur  amp  pch  fun  atk  rel  grainfun  damp  dfq  aamp afrq  pamp  pfrq

; X

; XI

; XII
</CsScore>
</CsoundSynthesizer>
