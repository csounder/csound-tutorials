<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; pavan-noorden4.csd: Van Noorden: Two Speeds
; Luca Pavan. From The Csound Catalog: Psychoacoustics: Deutsch and Noorden. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1

iamp      =         ampdbfs(p4)
ifreq     =         p5
irate     =         p6
ifun      =         p7
ifun2     =         p8

kamp      oscili    iamp, irate, ifun
kglis     oscili    1200, 1/p3, ifun2
asig      oscil     kamp, ifreq + kglis, 1
          outs      asig, asig
          endin
</CsInstruments>
<CsScore>
f 1 0 512 10 1
f 4 0 512 7 0 0 1 256 0 256 1
; "dummy" function
f 5 0 512 7 0 1 512 1
; function for tones A
f 6 0 512 7 0 10 0 49 1 15 1 49 0 276 0 49 1 15 1 49 0
; function for tones B
f 7 0 512 7 0 133 0 93 1 60 1 93 0 133 0
; ins start dur amp freq rate fun1 fun2
i 1   0     40  -10 800  5    6    4
i 1   0     40  -10 1000 2.5  7    5
</CsScore>
</CsoundSynthesizer>
