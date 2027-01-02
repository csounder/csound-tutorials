<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; laz-spectral-fm.csd: Modulated Spectrum of a Violin
; Lazzarini, Yi, ffitch, Heintz, Brandtsegg, McCurdy. From The Csound Catalog: Csound: A Sound and Music Computing System. Classic style.
; From the book Csound: A Sound and Music Computing System (Springer): https://link.springer.com/book/9783319453682

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
Sname     =         "violin.aif"
asig      diskin2   Sname, p5, 0, 1
kcps, kamp ptrack    asig, 1024
kcps      port      kcps, 0.01
amod      oscili    p4*kcps, kcps*2.33
fs1       pvsanal   asig, 1024, 1, 1024, 1
fs2       pvshift   fs1, amod, 0
ahr       pvsynth   fs2
          outall    ahr*.85
          endin
</CsInstruments>
<CsScore>
i 1 0 4 0 1
i 1 4 4 1 1
i 1 8 6 5 .5
e
</CsScore>
</CsoundSynthesizer>
