<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; smaragdis-powdel.csd: Bent by a Delay
; Paris Smaragdis. From The Csound Catalog: Smaragdis Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
is        =         p4
ak1       linseg    0, p3/is, 1, p3/is, 0
ak2       pow       ak1, 2
a1        oscil     .61, 1000, 1
a2        vdelay    a1, ak2, 1.1
          outall    a2
          endin
</CsInstruments>
<CsScore>
f 1 0 1024 10 1

i 1 0 2 .5
</CsScore>
</CsoundSynthesizer>
