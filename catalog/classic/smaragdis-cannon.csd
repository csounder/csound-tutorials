<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; smaragdis-cannon.csd: Six Kinds of Chance
; Paris Smaragdis. From The Csound Catalog: Smaragdis Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     5
a1        linrand   20000
          outall    a1/40960
          endin

          instr     4
a1        trirand   20000
          outall    a1/40960
          endin

          instr     3
a1        gauss     20000
          outall    a1/40960
          endin

          instr     2
a1        weibull   250, .5
          outall    a1/40960
          endin

          instr     1
a1        betarand  20000, .5, .5
          outall    a1/40960
          endin
</CsInstruments>
<CsScore>
f 1 0 1024 21 1
f 2 0 1024 21 2 1
f 3 0 1024 21 3 1
f 4 0 1024 21 4 1
f 5 0 1024 21 5 1
f 6 0 1024 21 6 1
f 7 0 1024 21 7 1
f 8 0 1024 21 8 1
f 9 0 1024 21 9 1 1 2
f 10 0 1024 21 10 1 2
f 11 0 1024 21 11 1

i 1 0 2
s
i 2 1 2
s
i 3 1 2
s
i 4 1 2
s
i 5 1 2
e
</CsScore>
</CsoundSynthesizer>
