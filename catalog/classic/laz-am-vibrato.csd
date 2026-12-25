<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; laz-am-vibrato.csd: Tremolo and Vibrato, Side by Side
; Lazzarini, Yi, ffitch, Heintz, Brandtsegg, McCurdy. From The Csound Catalog: Csound: A Sound and Music Computing System. Classic style.
; From the book Csound: A Sound and Music Computing System (Springer): https://link.springer.com/book/9783319453682

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Two modulation instruments

          instr     1
          outall    oscili(p4/2 + oscili:k(p4/2, p6), p5)
          endin

          instr     2
          outall    oscili(p4, p5 + oscili:k(p5/100, p6))
          endin
</CsInstruments>
<CsScore>
i 1 0 5 .5 440 3.5
i 2 5 5 .5 440 3.5
e
</CsScore>
</CsoundSynthesizer>
