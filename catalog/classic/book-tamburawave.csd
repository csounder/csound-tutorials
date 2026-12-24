<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; book-tamburawave.csd: Tambura Wave
; Per Byrne Villez. From The Csound Catalog: Csound Book Authors. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; TAMBURA WAVE.ORC
; CREATED BY:PER BYRNE VILLEZ

          instr     1   ; INSTRUMENT NUMBER
idur      =         p3  ; ASSIGN SCORE PFIELD 3 TO LABEL idur (NOTE DURATION)
ifq       =         p4  ; ASSIGN SCORE PFIELD4 TO LABEL ifq (FUNDAMENTAL)

; SEE THE CSOUND  MANUAL FOR THE ORDER AND MEANING OF THESE ARGUMENTS
a1        fof       1.27, ifq, 1, 0, 0, .003, .02, .005, 20, 1, 19, idur, 0, 1

          outall    a1  ; OUTPUT SIGNAL a1

          endin         ; END INTRUMENT
</CsInstruments>
<CsScore>
; CREATED BY:PER BYRNE VILLEZ

f 1 0 32768 1 "santur1.aiff" 0 0 0
f 19 0 1024 19 .5 .5 270 .5

; score
;   start idur ifq
i 1 0     8    155
e
</CsScore>
</CsoundSynthesizer>
