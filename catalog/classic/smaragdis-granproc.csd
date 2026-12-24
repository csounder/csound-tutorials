<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; smaragdis-granproc.csd: Drum Loop in Grains
; Paris Smaragdis. From The Csound Catalog: Smaragdis Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
idur      =         1/1.45
a1        grain     .305, idur, 15, 0, idur/2, 1, 1, 2, 1
          outall    a1
          endin
</CsInstruments>
<CsScore>
f 1 0 32768 1 "dl_break1.aif" .01 1 1
f 2 0 1024 20 2
f 0 .25
f 0 .5
f 0 1
f 0 1.5
f 0 2
f 0 2.5
f 0 3
f 0 3.5

i 1 0 4
</CsScore>
</CsoundSynthesizer>
