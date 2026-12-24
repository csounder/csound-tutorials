<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; smaragdis-cross3.csd: Cross Synthesis
; Paris Smaragdis. From The Csound Catalog: Smaragdis Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
a1        rand      44100
a2        diskin    "speech1.aiff", 1
a2        =         a2*32768
a3        cross2    a1, a2, 512, 2, 3, .25
          outall    a3/32768
          endin

          instr     2
a1        diskin    "brahms.aif", 1
a1        =         a1*32768
a2        diskin    "speech1.aiff", 1
a2        =         a2*32768
a3        cross2    a1, a2, 2048, 2, 3, .95
          outall    a3/32768
          endin
</CsInstruments>
<CsScore>
f 3 0 8192 20 2

i 2 0 7
s
i 1 0 7
</CsScore>
</CsoundSynthesizer>
