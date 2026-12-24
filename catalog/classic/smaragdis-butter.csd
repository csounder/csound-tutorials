<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; smaragdis-butter.csd: Six Butterworth Filters
; Paris Smaragdis. From The Csound Catalog: Smaragdis Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
kfreq     linseg    0, p3/2, 5000, p3/2, 0
anois     rand      .305
afil      butterlp  anois, kfreq
          outall    afil
          endin

          instr     2
kfreq     linseg    0, p3/2, 10000, p3/2, 0
anois     rand      .305
afil      butterhp  anois, kfreq
          outall    afil
          endin

          instr     3
kfreq     oscil     1, 1/p3, 1
kband     =         100
anois     rand      .305
afil      butterbp  anois, kfreq, kband
          outall    10*afil
          endin

          instr     4
kfreq     =         5000
kband     linseg    0, p3/2, sr/2, p3/2, 0
anois     rand      .305
afil      butterbr  anois, kfreq, kband
          outall    afil
          endin

          instr     5
kfreq     oscil     1, 1/p3, 1
anois     rand      .305
afil      butterlp  anois, kfreq
afil2     butterbp  afil, kfreq, 50
          outall    (10*afil2 + afil)
          endin
</CsInstruments>
<CsScore>
f 1 0 1024 -7 0 125 3000 125 0 125 5000 125 200 125 7000 399 0

i 1 0 4
s
i 2 1 4
s
i 3 1 4
s
i 4 1 4
s
i 5 1 4
e
</CsScore>
</CsoundSynthesizer>
