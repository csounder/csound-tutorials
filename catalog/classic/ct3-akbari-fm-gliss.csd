<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; ct3-akbari-fm-gliss.csd: Chapter 1, Altered: FM Slides
; David Akbari. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     114

k1        linen     p4, p7, p3, p8

k2        line      p11, p3, p12

k3        linseg    p13, p14, p15

a1        foscil    k1, k3, p9, p10, k2, p6

          outall    a1

          endin
</CsInstruments>
<CsScore>
f 1 0 4096 10 1

; P1  p2  p3 p4  p5  p6 p7 p8 p9 p10  p11  p12  p13  p14  p15
; ins  strt  dur  amp       frq  fn atk rel    fc   fm   indx1 indx2 ia  idur1 ib

i 114 1 3 .305 440 1 1 1 1 1 6 1 1 .75 1000

i 114 4.5 3 .305 220 1 .1 2.9 1 .5 1 6 . .5 .

i 114 8 3 .305 110 1 .1 .1 1 3 10 1 . .25 .

i 114 12 10 .305 130.8 1 9 1 1 9 1 7 . .1 .

i 114 12 10 .305 329.6 1 1 9 1 1 9 1 . .01 .

i 114 12 10 .305 440 1 5 5 .5 1 3 2 . .001 .
</CsScore>
</CsoundSynthesizer>
