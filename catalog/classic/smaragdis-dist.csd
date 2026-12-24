<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; smaragdis-dist.csd: Guitar through a Drawn Curve
; Paris Smaragdis. From The Csound Catalog: Smaragdis Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
igain     =         1.5
ims       =         100

ag1       oscil     igain, 1/9.05, 1
ag2       table     ag1+igain/2, 2, 1
a1        butterlp  ag2*.916, sr/4
          outall    a1
          endin
</CsInstruments>
<CsScore>
f 1 0 131072 1 "guitar.aif" 0 1 1
f 2 0 4096 -8 -0.490000 1326 -0.340000 754 0.000000 546 0.300000 1470 0.600000

i 1 0 10
</CsScore>
</CsoundSynthesizer>
