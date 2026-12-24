<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; smaragdis-parisfm.csd: FM with Any Wave
; Paris Smaragdis. From The Csound Catalog: Smaragdis Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
a1        oscil     1000, 500, p4
a2        oscil     .61, 500 + a1, p4
          outall    a2
          endin
</CsInstruments>
<CsScore>
f 1 0 1024 10 1
f 2 0 1024 7 -1 512 1 512 -1
f 3 0 1024 20 2
f 4 0 1024 8 0 256 1 512 -1 256 0
f 5 0 1024 8 1 512 -1 512 1
f 6 0 1024 7 0 256 1 256 0 256 -1 256 0

i 1 0 1 1  ; sine waves
i 1 + 1 2  ; triangle waves
i 1 + 1 3  ; hanning window??!
i 1 + 1 4  ; sineish spline
i 1 + 1 5  ; cosineish spline
i 1 + 1 6  ; segmented sine ( 4 parts)
</CsScore>
</CsoundSynthesizer>
