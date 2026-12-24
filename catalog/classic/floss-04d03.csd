<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; floss-04d03.csd: When Vibrato Turns into Timbre
; Alex Hofmann. From The Csound Catalog: Csound FLOSS Manual. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; written by Alex Hofmann (Mar. 2011

          instr     1
aRaise    linseg    2, 10, 100  ; increase modulation from 2Hz to 100Hz
aMod      poscil    10, aRaise, 1
aCar      poscil    0.3, 440+aMod, 1
          outs      aCar*2.8, aCar*2.8
          endin
</CsInstruments>
<CsScore>
f 1 0 1024 10 1  ; Sine wave for table 1
i 1 0 12
</CsScore>
</CsoundSynthesizer>
