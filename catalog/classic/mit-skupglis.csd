<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mit-skupglis.csd: Two Long Glides
; Skupinsk. From The Csound Catalog: MIT, students of Barry Vercoe. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
i1        =         cpspch(p5)
k1        expseg    .01, p3/3, p4, p3/3, p4*.9, p3/3, .01
k2        line      i1, p3, i1*p6
a1        oscili    k1, k2, 1
          outall    a1/5120
          endin
</CsInstruments>
<CsScore>
f 1 0 512 10 .8 1 .6 .4
f 2 0 512 10 1
f 3 0 512 10 .5 .7 .3 .9

i 1 0 14 2000 8.09 4
i 1 4 14 2500 7.00 6.5
</CsScore>
</CsoundSynthesizer>
