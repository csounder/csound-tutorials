<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cook-steppedwave.csd: A Wave That Redraws Itself
; Steven Cook. From The Csound Catalog: Cook Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1           ; Random stepped wave generator.

ilevl     =         p4          ; Output level
ipitch    =         cpspch(p5)  ; Pitch
imode     =         p6          ; Mode: 0=Stepped 1=Interpolated

kdclick   linseg    0, .02, 1, p3-.04, 1, .02, 0

k1        randi     1, 01
k2        randi     1, 02
k3        randi     1, 03
k4        randi     1, 04
k5        randi     1, 05
k6        randi     1, 06
k7        randi     1, 07
k8        randi     1, 08

a1        oscil     k1, ipitch, imode
a2        oscil     k2, ipitch, imode, .125
a3        oscil     k3, ipitch, imode, .25
a4        oscil     k4, ipitch, imode, .375
a5        oscil     k5, ipitch, imode, .5
a6        oscil     k6, ipitch, imode, .625
a7        oscil     k7, ipitch, imode, .75
a8        oscil     k8, ipitch, imode, .875

aout      sum       a1, a2, a3, a4, a5, a6, a7, a8

          outall    aout*kdclick*ilevl

          endin
</CsInstruments>
<CsScore>
f 1 0 4096 7 1 256 0 3584 0 256 1  ; 1:8 Pulse.

;      Strt  Leng  Levl  Pitch
i 1 0.00 4.00 1.00 05.00 1
e
</CsScore>
</CsoundSynthesizer>
