<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; accci-20_10_2.csd: FM Wood Drum
; John-Philipp Gather. From The Csound Catalog: Amsterdam Catalog (ACCCI). Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; ACCCI:     20_10_2.ORC
; synthesis: FM(20),
; FM with dynamic spectral evolution (10)
; wood-drum settings(2)
; source:    Chowning(1973)
; coded:     jpg 8/92

          instr     1                         ; *****************************************************************
idur      =         p3
iamp      =         p4
ifenv     =         51                        ; wood drum settings:
ifdyn     =         31                        ; amp and index envelopes see flow chart
ifq1      =         cpspch(p5)*16             ; N1:N2 is 80:55 = 16:11, imax=25
if1       =         1                         ; duration = .2 sec
ifq2      =         cpspch(p5)*11
if2       =         1
imax      =         25

aenv      oscili    iamp, 1/idur, ifenv       ; envelope

adyn      oscili    ifq2*imax, 1/idur, ifdyn  ; dynamic
amod      oscili    adyn, ifq2, if2           ; modulator

a1        oscili    aenv, ifq1+amod, if1      ; carrier
          outall    a1
          endin
</CsInstruments>
<CsScore>
; ACCCI: 20_10_2.SCO
; coded: jpg 8/92

; GEN functions
; carriers
f 1 0 512 10 1
; envelopes
f 31 0 512 7 1 64 0 448 0  ; index envelope
f 51 0 513 5 .8 113 1 10 1 390 .0001  ; amplitude envelope

; score
;     idur  iamp   pch
i 1 0 .2 .244 3.00  ; scale in wood drum...
i 1 + .  .    3.02
i 1 . .  .    3.04
i 1 . .  .    3.05
i 1 . .  .    3.07
i 1 . .  .    3.09
i 1 . .  .    3.11
i 1 . .  .    4.00
s
i 1 2 .2 .244 2.00  ; an octave lower
i 1 + .  .    2.02
i 1 . .  .    2.04
i 1 . .  .    2.05
i 1 . .  .    2.07
i 1 . .  .    2.09
i 1 . .  .    2.11
i 1 . .  .    3.00
e
</CsScore>
</CsoundSynthesizer>
