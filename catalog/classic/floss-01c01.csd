<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; floss-01c01.csd: Loudness on a Line, Loudness in Decibels
; Joachim Heintz. From The Csound Catalog: Csound FLOSS Manual. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; example by joachim heintz

          instr     1           ; linear amplitude rise
kamp      line      0, p3, 1    ; amp rise 0->1
asig      oscils    1, 1000, 0  ; 1000 Hz sine
aout      =         asig * kamp
          outs      aout*.85, aout*.85
          endin

          instr     2           ; linear rise of dB
kdb       line      -80, p3, 0  ; dB rise -60 -> 0
asig      oscils    1, 1000, 0  ; 1000 Hz sine
kamp      =         ampdb(kdb)  ; transformation db -> amp
aout      =         asig * kamp
          outs      aout*.85, aout*.85
          endin
</CsInstruments>
<CsScore>
i 1 0  10
i 2 11 10
</CsScore>
</CsoundSynthesizer>
