<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; berklee-fof1.csd: Fourteen Formants
; Jean-Luc Cohen. From The Csound Catalog: Berklee College of Music, students of Richard Boulanger. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Jean-Luc Cohen

          instr     14
idur      =         p3
k1        linseg    2, p3, 6  ; VIB RATE
k2        oscil     2, k1, 1  ; VIB

k3        linseg    8.1, 2, 8.1, .1, 8.2, .5, 8.2, .1, 8.15, 1, 8.15, .1, 8.13, .5, 8.13, .1, 8.15, 1, 8.15, .1, 8.13, 1, 8.13

a1        fof       .137, cpspch(k3)+k2, 500, 2, 60, .001, .07, .107, 1120, 1, 19, idur
a2        fof       .0488, cpspch(k3)+k2, 1050, 2, 70, .001, .07, .107, 1120, 1, 19, idur
a3        fof       .0381, cpspch(k3)+k2, 2250, 2, 110, .001, .07, .107, 1120, 1, 19, idur
a4        fof       .0259, cpspch(k3)+k2, 2450, 2, 120, .001, .07, .107, 1120, 1, 19, idur
a5        fof       .0183, cpspch(k3)+k2, 2750, 2, 130, .001, .07, .107, 1120, 1, 19, idur
a6        fof       .00916, cpspch(k3)+k2, 3500, 2, 140, .0001, .07, .107, 1120, 1, 19, idur
a7        fof       .137, cpspch(k3)+k2, 500, 1, 150, .001, .07, .107, 1120, 1, 19, idur

a8        =         a1+a2+a3+a4+a5+a6+a7
          outall    a8
          endin

          instr     15
idur      =         p3
k1        linseg    2, p3, 6  ; VIB RATE
k2        oscil     2, k1, 1  ; VIB

k3        linseg    8.17, 2, 8.17, .1, 8.27, .5, 8.27, .1, 8.22, 1, 8.22, .1, 8.2, .5, 8.2, .1, 8.22, 1, 8.22, .1, 8.2, 1, 8.2

a1        fof       .137, cpspch(k3)+k2, 500, 2, 60, .001, .07, .107, 1120, 1, 19, idur
a2        fof       .0488, cpspch(k3)+k2, 1050, 2, 70, .001, .07, .107, 1120, 1, 19, idur
a3        fof       .0381, cpspch(k3)+k2, 2250, 2, 110, .001, .07, .107, 1120, 1, 19, idur
a4        fof       .0259, cpspch(k3)+k2, 2450, 2, 120, .001, .07, .107, 1120, 1, 19, idur
a5        fof       .0183, cpspch(k3)+k2, 2750, 2, 130, .001, .07, .107, 1120, 1, 19, idur
a6        fof       .00916, cpspch(k3)+k2, 3500, 2, 140, .0001, .07, .107, 1120, 1, 19, idur
a7        fof       .137, cpspch(k3)+k2, 500, 1, 150, .001, .07, .107, 1120, 1, 19, idur

a8        =         a1+a2+a3+a4+a5+a6+a7
          outall    a8
          endin
</CsInstruments>
<CsScore>
f 1 0 4096 10 1
f 19 0 1024 19 .5 .5 270 .5

f 0 1
f 0 2
f 0 3
f 0 4
f 0 5
f 0 6
f 0 7

i 14 0 7
i 15 0 7

e
</CsScore>
</CsoundSynthesizer>
