<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; smaragdis-grainex.csd: Grains, Louder and Softer
; Paris Smaragdis. From The Csound Catalog: Smaragdis Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
kamp      linseg    0, p3/2, .787, p3/2, 0
agrain    grain     kamp, 0, 1000, 0, 10, .005, 1, 2, .005
          outall    agrain
          endin

          instr     2
kfreq     linseg    0, p3/2, 10000, p3/2, 0
agrain    grain     .787, 0, kfreq, 0, 100, .005, 1, 2, .005
          outall    agrain
          endin

          instr     3
kpoff     linseg    0, p3/2, 2000, p3/2, 0
agrain    grain     .787, 0, 1000, kpoff, 5, .05, 1, 2, .005
          outall    agrain
          endin

          instr     4
kdns      line      0, p3, 2000
agrain    grain     .0787, 0, 1000, 0, kdns, .05, 1, 2, .005
          outall    agrain
          endin
</CsInstruments>
<CsScore>
f 1 0 1024 10 1
f 2 0 1024 20 6
f 3 0 32768 1 "dl_break1.aif" .01 1 1

i 1 0 2
e
i 2 0 2
s
i 3 0 2
s
i 4 0 2
e
</CsScore>
</CsoundSynthesizer>
