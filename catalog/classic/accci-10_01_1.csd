<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; accci-10_01_1.csd: Noise from rand
; John-Philipp Gather. From The Csound Catalog: Amsterdam Catalog (ACCCI). Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; ACCCI:        10_01_1.ORC
; timbre:       various controlled noise spectra
; synthesis:    Random Number Generation(10)
; RAND(01)
; LINEN envelope(1)
; coded:        jpg 10/93

          instr     1  ; *****************************************************************
idur      =         p3
iamp      =         p4
irise     =         .4
idec      =         .4

k1        linen     iamp, irise, idur, idec
a1        rand      k1
          outall    a1
          endin
</CsInstruments>
<CsScore>
; ACCCI: 10_01_1.SCO
; coded: jpg 10/93

; score
; RAND
;        idur  iamp
i 1 0 4 .244

e
</CsScore>
</CsoundSynthesizer>
