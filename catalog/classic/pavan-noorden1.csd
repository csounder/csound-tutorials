<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; pavan-noorden1.csd: Van Noorden: Interleaved Tones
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
kamp      oscili    iamp, irate, ifun
asig      oscil     kamp, ifreq, 1
          outall    asig
          endin
</CsInstruments>
<CsScore>
f 1 0 256 10 1
f 2 0 512 7 0 103 1 50 1 103 0 256 0
f 3 0 512 7 0 256 0 103 1 50 1 103 0
; ins start dur amp freq rate fun
i 1   0     10  -10 1000 5    2
i 1   0     10  -10 1059 5    3
</CsScore>
</CsoundSynthesizer>
