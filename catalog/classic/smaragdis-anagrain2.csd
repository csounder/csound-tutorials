<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; smaragdis-anagrain2.csd: Grain Clouds from a Breath
; Paris Smaragdis. From The Csound Catalog: Smaragdis Collection. Classic style.

sr        =         44100
ksmps     =         10
nchnls    =         2
0dbfs     =         1

          instr     1
ims       =         100
ifr       =         2*1.3113
a1        linseg    2000, 5, 100, 3, 100, 5, 0
k1        linseg    .0005, 5, .3, p3 -  5, .3
kf        linseg    0, 8, 0, 0, ifr/2, 5, 0
a3        grain     .305, ifr, a1, 0, kf, k1, 1, 2, .4
          outall    a3
          endin

          instr     2
ims       =         100
ifr       =         1.3113
a1        linseg    10, p3/2, 50, p3/2, 1
a3        grain     .305, ifr/2, a1, .122, ifr, .05, 1, 3, .05
          outall    a3
          endin

          instr     3
a1        oscil     .61, 2.5, 1
          outall    a1
          endin
</CsInstruments>
<CsScore>
f 2 0 8192 20 6
f 3 0 8192 7 0 192 1 8000 0
f 1 0 32768 1 "smaragdis4.aif" .05 1 1

i 2 0 6
; i1 5 8
; i3 0 3
</CsScore>
</CsoundSynthesizer>
