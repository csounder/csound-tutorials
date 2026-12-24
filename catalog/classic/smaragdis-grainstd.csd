<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; smaragdis-grainstd.csd: Falling Grains with Reverb
; Paris Smaragdis. From The Csound Catalog: Smaragdis Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
kamp      linseg    0, p3/4, .061, 3*p3/4, 0
kp        expon     1, p3, .5
a1        grain     kamp, 1000*kp, 500, 0, 10, .05, 1, 2, .1
a2        grain     kamp, 2000*kp, 500, 0, 10, .05, 1, 2, .1
a3        grain     kamp, 1600*kp, 500, 0, 10, .05, 1, 2, .1
gasnd     =         a1+a2+a3
          outall    gasnd/2
          endin

          instr     2
aout      reverb    gasnd, 2
kamp      line      1, p3, 0
          outall    aout/4
          endin
</CsInstruments>
<CsScore>
f 1 0 1024 10 1
f 2 0 1024 20 6

i 2 0 4

i 1 0 2
</CsScore>
</CsoundSynthesizer>
