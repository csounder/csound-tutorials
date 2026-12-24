<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; floss-04d07.csd: Two Modulators Side by Side
; Alex Hofmann. From The Csound Catalog: Csound FLOSS Manual. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; written by Alex Hofmann (Mar. 2011)

          instr     1
aMod1     poscil    200, 700, 1
aMod2     poscil    1800, 290, 1
aSig      poscil    0.3, 440+aMod1+aMod2, 1
          outs      aSig*2.8, aSig*2.8
          endin
</CsInstruments>
<CsScore>
f 1 0 1024 10 1  ; Sine wave for table 1
i 1 0 3
</CsScore>
</CsoundSynthesizer>
