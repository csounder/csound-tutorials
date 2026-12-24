<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; floss-04c02.csd: From Ring to Amplitude Modulation
; Alex Hofmann. From The Csound Catalog: Csound FLOSS Manual. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; written by Alex Hofmann (Mar. 2011)

          instr     1
aOffset   linseg    0, 1, 0, 5, 0.6, 3, 0
aSine1    poscil    0.3, 40, 1
aSine2    poscil    0.3, 440, 1
          outall    ((aSine1+aOffset)*aSine2)*3.2
          endin
</CsInstruments>
<CsScore>
f 1 0 1024 10 1
i 1 0 10
e
</CsScore>
</CsoundSynthesizer>
