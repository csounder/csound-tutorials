<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; floss-04c01.csd: Ring Modulation, from 2 to 100 Hz
; Alex Hofmann. From The Csound Catalog: Csound FLOSS Manual. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; written by Alex Hofmann (Mar. 2011)

          instr     1
aRaise    expseg    2, 20, 100
aSine1    poscil    0.3, aRaise, 1
aSine2    poscil    0.3, 440, 1
          outall    (aSine1*aSine2)*9.4
          endin
</CsInstruments>
<CsScore>
f 1 0 1024 10 1
i 1 0 25
e
</CsScore>
</CsoundSynthesizer>
