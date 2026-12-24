<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; man-poisson2.csd: Random: Poisson
; Stefano Cucchi. From The Csound Catalog: Csound Reference Manual. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1

kpitch    poisson   p4

a1        oscili    0.3, kpitch, 1
          outs      a1*2.8, a1*2.8

          endin
</CsInstruments>
<CsScore>
f 1 0 4096 10 1 0.1 0 0.2 0 0.3 0 0.1

i 1 0 5 100
i 1 + 5 200
e
</CsScore>
</CsoundSynthesizer>
