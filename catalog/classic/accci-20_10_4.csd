<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; accci-20_10_4.csd: FM Clarinet
; John-Philipp Gather. From The Csound Catalog: Amsterdam Catalog (ACCCI). Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; ACCCI:     20_10_4.ORC
; synthesis: FM(20),
; FM with dynamic spectral evolution (10)
; clarinet settings(3)
; source:    Chowning (1973)
; coded:     jpg 8/92

          instr     1                                ; *****************************************************************
idur      =         p3
iamp      =         p4
ifenv     =         51                               ; clarinet settings:
ifdyn     =         52                               ; amp and index envelope see flow chart
ifq1      =         cpspch(p5)*3                     ; N1:N2 is 3:2, imax=5
if1       =         1                                ; duration ca. .5 sec
ifq2      =         cpspch(p5)*2
if2       =         1
imax      =         p6
imin      =         2

aenv      oscili    iamp, 1/idur, ifenv              ; envelope

adyn      oscili    ifq2*(imax-imin), 1/idur, ifdyn  ; index
adyn      =         (ifq2*imin)+adyn                 ; add minimum value
amod      oscili    adyn, ifq2, if2                  ; modulator

a1        oscili    aenv, ifq1+amod, if1             ; carrier
          outall    a1
          endin
</CsInstruments>
<CsScore>
; ACCCI: 20_10_4.SCO
; coded: jpg 8/92

; GEN functions
; carriers
f 1 0 512 10 1

; envelopes
f 51 0 1024 5 .0001 200 1 674 1 150 .0001  ; amplitude envelope
f 52 0 1024 5 1 1024 .0001  ; index envelope

; score

;     idur iamp   pch imax
i 1 0 .5 .244 8.00 4  ; scale by clarinet
i 1 + .  .    8.02 .
i 1 . .  .    8.04 .
i 1 . .  .    8.05 .
i 1 . .  .    8.07 .
i 1 . .  .    8.09 .
i 1 . .  .    8.11 .
i 1 . .  .    9.00 .

e
</CsScore>
</CsoundSynthesizer>
