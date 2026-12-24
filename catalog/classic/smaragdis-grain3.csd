<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; smaragdis-grain3.csd: Three Dense Grain Streams
; Paris Smaragdis. From The Csound Catalog: Smaragdis Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
a1        grain     4000, 1000, 10, 100, 100, .2, 1, 2, .2
a2        grain     4000, 600, 80, 100, 100, .2, 1, 2, .2
a3        grain     4000, 200, 130, 100, 100, .2, 1, 2, .2
          outall    (a1+a2+a3)/53718
          endin
</CsInstruments>
<CsScore>
f 1 0 1024 10 1
f 2 0 1024 20 3

i 1 0 2
; i1 0 1
; i1 0 1
</CsScore>
</CsoundSynthesizer>
