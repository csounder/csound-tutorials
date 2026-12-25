<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; ct3-akbari-buzz-sweep.csd: Chapter 1, Altered: Buzz Slides
; David Akbari. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     115

k1        linen     p4, p7, p3, p8

k2        expon     p9, p3, p10

k3        linseg    p11, p3, p12

a1        buzz      1, k3, k2+1, p6

          outall    a1*k1

          endin
</CsInstruments>
<CsScore>
f 1 0 4096 10 1

; ins  strt  dur  amp      frq      fn  atk    rel     #harm1 #harm2 ia ib

i 115 0 3 .305 440 1 1 1 30 2 1 1000

i 115 4.5 3 .305 220 1 2 .1 2 30 1000 1

i 115 8 3 .305 110 1 .01 .01 20 6 2 4

i 115 12 10 .305 130.8 1 .01 .01 1 15 10 100

i 115 12 10 .305 311.1 1 8 1 33 2 100 .000001

i 115 12 10 .305 440 1 5 .5 3 11 .000001 10000
</CsScore>
</CsoundSynthesizer>
