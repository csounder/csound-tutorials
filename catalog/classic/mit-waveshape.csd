<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mit-waveshape.csd: One Note of Waveshaping
; Van Duyne. From The Csound Catalog: MIT, students of Barry Vercoe. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
k1        envlpx    .5, .01, p3, .03, 3, -.2, .01
a1        oscili    k1, cpspch(p5), 1
a2        tablei    a1, 2, 1, .5
a3        =         a2*p6
          outall    a3
          endin
</CsInstruments>
<CsScore>
f 1 0 4096 10 1
f 2 0 8193 13 1 1 0 5 -2 -3 0 8 -9 0 2 0 -3 0 2
f 3 0 513 7 0 513 1
i 1 0 2 0 8.00 .854
e
</CsScore>
</CsoundSynthesizer>
