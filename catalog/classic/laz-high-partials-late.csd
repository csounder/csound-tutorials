<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; laz-high-partials-late.csd: High Partials Come Late
; Lazzarini, Yi, ffitch, Heintz, Brandtsegg, McCurdy. From The Csound Catalog: Csound: A Sound and Music Computing System. Classic style.
; From the book Csound: A Sound and Music Computing System (Springer): https://link.springer.com/book/9783319453682

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

ifn       ftgen     1, 0, 514, 7, 0, 128, 1, 256, 1, 128, 1
          instr     1
Sf        =         "celloop1.wav"
a1        diskin2   Sf, 1, 0, 1
fs1       pvsanal   a1, 1024, 128, 1024, 1
ih, kt    pvsbuffer fs1, 2
fs2       pvsbufread2 kt, ih, 1, 1
a2        pvsynth   fs2
          outall    a2
          endin
</CsInstruments>
<CsScore>
i 1 0 9
e
</CsScore>
</CsoundSynthesizer>
