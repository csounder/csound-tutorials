<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; smaragdis-flang.csd: Barber Pole Out of Four Delays
; Paris Smaragdis. From The Csound Catalog: Smaragdis Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
ims       =         4
idur      =         1/p4
a1        oscil     .391, idur, 1
k1        line      1, p3, 32
a2        oscil     ims, k1/p3, 2
a3        vdelay    a1, a2, ims
a4        vdelay    a3, a2, ims
a5        vdelay    a4, a2, ims
a6        vdelay    a5, a2, ims
          outall    (a1+a3+a4+a5+a6)/2
          endin

          instr     2
ims       =         7
a1        rand      .391
k1        line      .1, p3, 16
a2        oscil     ims, k1/p3, 2
a3        vdelay    a1, a2, ims
a4        vdelay    a3, a2, ims
a5        vdelay    a4, a2, ims
a6        vdelay    a5, a2, ims
          outall    (a1+a3+a4+a5+a6)/2
          endin
</CsInstruments>
<CsScore>
f 1 0 65536 1 "dl_break3.aif" 0.01 1 1
f 2 0 1024 -8 .1 512 .9 512 .1

f 0 1
f 0 3
f 0 5
f 0 7
f 0 9
f 0 11
f 0 13
f 0 15
f 0 17
f 0 19

i 2 0  20
i 1 21 6  2
e
</CsScore>
</CsoundSynthesizer>
