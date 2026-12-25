<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; laz-oboe-in-thirds.csd: Oboe in Parallel Thirds
; Lazzarini, Yi, ffitch, Heintz, Brandtsegg, McCurdy. From The Csound Catalog: Csound: A Sound and Music Computing System. Classic style.
; From the book Csound: A Sound and Music Computing System (Springer): https://link.springer.com/book/9783319453682

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
isiz      =         2048
Sf        =         "mu_oboeScale.aif"
asig      diskin2   Sf, 1
fs1       pvsanal   asig, isiz, isiz/8, isiz, 1
fs2       pvscale   fs1, p4, 1
ahr       pvsynth   fs2
adi       delay     asig, isiz*1.125/sr
          outall    linenr:a(ahr*p6+adi*p5, .02, .1, .01)
          endin
</CsInstruments>
<CsScore>
i 1 0 9 1.25 .5 .5
i 1 0 9 .75  0  .4
e
</CsScore>
</CsoundSynthesizer>
