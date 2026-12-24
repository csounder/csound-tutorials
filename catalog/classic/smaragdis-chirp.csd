<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; smaragdis-chirp.csd: Chirp
; Paris Smaragdis. From The Csound Catalog: Smaragdis Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
k1        line      0, p3, sr/2
a1        oscil     .85, k1, 1
          outall    a1
          endin
</CsInstruments>
<CsScore>
f 1 0 1024 10 1

i 1 0 1
</CsScore>
</CsoundSynthesizer>
