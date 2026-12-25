<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; laz-gauss-pitch.csd: Out of Tune, by the Bell Curve
; Lazzarini, Yi, ffitch, Heintz, Brandtsegg, McCurdy. From The Csound Catalog: Csound: A Sound and Music Computing System. Classic style.
; From the book Csound: A Sound and Music Computing System (Springer): https://link.springer.com/book/9783319453682

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Normal distribution of error pitch

          instr     1
kerr      gauss     10
aout      oscili    0.6, 440+kerr
          outall    aout
          endin

          instr     2
kerr1     gauss     10
kerr2     gauss     10
a0        oscili    0.3, 440
a1        oscili    0.3, 440+kerr1
a2        oscili    0.3, 440+kerr2
          outall    a0+a1+a2
          endin
</CsInstruments>
<CsScore>
i 1 0 4
i 2 4 8
e
</CsScore>
</CsoundSynthesizer>
