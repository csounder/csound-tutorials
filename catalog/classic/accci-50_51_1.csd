<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; accci-50_51_1.csd: Louder Is Brighter
; John-Philipp Gather. From The Csound Catalog: Amsterdam Catalog (ACCCI). Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; ACCCI:     50_51_1.ORC
; synthesis: subtractive synthesis(50)
; spectrum proportional to amplitude(51)
; source:    Dodge (1985)
; coded:     jpg 11/93

          instr     1  ; *****************************************************************
idur      =         p3
iamp      =         p4
ifq       =         cpspch(p5)
irise     =         .2
idec      =         .2
inmh      =         sr/2/ifq
iscale    =         .1

kenv      linen     iamp, irise, idur, idec
abuzz     gbuzz     kenv, ifq, inmh, 1, .9, 5
a1        reson     abuzz, 0, kenv * iscale, 2
          outall    a1/32768

          endin
</CsInstruments>
<CsScore>
; ACCCI: 50_51_1.SCO
; coded: jpg 11/93

; GEN functions
; envelopes
f 5 0 8192 11 1

; score
t 0 80

;   start idur iamp ipch
i 1 0     1    4000 7.00
i 1 +     .    6000 .
i 1 .     .    8000 .
i 1 .     .    8000 7.04
i 1 .     .    8000 7.07
i 1 .     .    .    .
i 1 .     .    7000 7.04
i 1 .     .    4000 7.00

e
</CsScore>
</CsoundSynthesizer>
