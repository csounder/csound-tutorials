<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; accci-60_22_2.csd: Phase Vocoder: Exponential Time
; John-Philipp Gather. From The Csound Catalog: Amsterdam Catalog (ACCCI). Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; ACCCI:      60_22_2.ORC
; synthesis:  phase vocoder(60)
; ktimpnt variable(22)
; pointer control by EXPON, santur1.pvc(2)
; coded:      jpg 12/93

          instr     1  ; *****************************************************************
idur      =         p3
ifildur   =         5

ktimpnt   expon     .1, idur, ifildur
aout      pvoc      ktimpnt, 1.0, "santur1.pvc"
          outall    aout
          endin

          instr     2  ; *****************************************************************
idur      =         p3
ifildur   =         5

ktimpnt   expon     ifildur, idur, .1
aout      pvoc      ktimpnt, 1.0, "santur1.pvc"
          outall    aout
          endin
</CsInstruments>
<CsScore>
; ACCCI: 60_22_2.SCO
; coded: jpg 12/93

; score
; idur
i 1 0 5  ; forward up
i 2 5 10  ; and backwards down
e
</CsScore>
</CsoundSynthesizer>
