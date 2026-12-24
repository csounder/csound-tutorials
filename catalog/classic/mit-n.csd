<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mit-n.csd: A Sine Sweeps a Noise
; Van Duyne. From The Csound Catalog: MIT, students of Barry Vercoe. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
k1        phasor    1/2
k2        table     k1*512, 1
k3        table     257+k2*256, 1
a1        randi     .854, 400
a2        oscil     a1, 1000+k3*999, 1
          outall    a2
          endin
</CsInstruments>
<CsScore>
f 1 0 513 10 1

i 1 0 10
e
</CsScore>
</CsoundSynthesizer>
