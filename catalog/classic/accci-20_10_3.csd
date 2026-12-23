<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; accci-20_10_3.csd: FM Brass
; John-Philipp Gather. From The Csound Catalog: Amsterdam Catalog (ACCCI). Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; ACCCI:     20_10_3.ORC
; synthesis: FM(20),
; FM with dynamic spectral evolution (10)
; brass settings(3)
; coded:     jpg 8/92

          instr     1                         ; *****************************************************************
idur      =         p3
iamp      =         p4
ifenv     =         31                        ; brass settings:
ifdyn     =         31                        ; amp and index envelope see flow chart
ifq1      =         cpspch(p5)                ; N1:N2 is 1:1, imax=5
if1       =         1                         ; duration ca. .6 sec
ifq2      =         cpspch(p5)
if2       =         1
imax      =         5

aenv      oscili    iamp, 1/idur, ifenv       ; envelope

adyn      oscili    ifq2*imax, 1/idur, ifdyn  ; dynamic
amod      oscili    adyn, ifq2, if2           ; modulator

a1        oscili    aenv, ifq1+amod, if1      ; carrier
          outall    a1
          endin
</CsInstruments>
<CsScore>
; ACCCI: 20_10_3.SCO
; coded: jpg 8/92

; GEN functions
; carriers
f 1 0 512 10 1

; envelopes
f 31 0 513 7 0 80 1 80 .85 290 .8 63 0  ; amplitude & index envelope

; score

;     idur  iamp   pch
i 1 0 .6 .61 8.00  ; scale in brass...
i 1 + .  .   8.02
i 1 . .  .   8.04
i 1 . .  .   8.05
i 1 . .  .   8.07
i 1 . .  .   8.09
i 1 . .  .   8.11
i 1 . .  .   9.00

e
</CsScore>
</CsoundSynthesizer>
