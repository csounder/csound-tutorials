<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; man-allpole.csd: Robot by Linear Prediction
; Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

gifw      ftgen     0, 0, 1024, 20, 2, 1

          instr     1
a1        diskin    "fox.wav", 1, 0, 1
kcfs[], krms, kerr, kcps lpcanal   a1, 1, 128, 1024, 64, gifw
kcps      limit     kcps, 50, sr
          if kcps > 180 then
kcps      =         180
          endif
a2        buzz      0dbfs, kcps, sr/(kcps*2), -1
a3        allpole   a2*krms*kerr, kcfs
a3        dcblock   a3
          outall    a3*29
          endin
</CsInstruments>
<CsScore>
i 1 0 30
</CsScore>
</CsoundSynthesizer>
