<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; floss-05a07.csd: How Close to Zero?
; Iain McCurdy. From The Csound Catalog: Csound FLOSS Manual. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Example by Iain McCurdy

giSine    ftgen     0, 0, 2^12, 10, 1  ; a sine wave

          instr     1                  ; expon envelope
iEndVal   =         p4                 ; variable 'iEndVal' retrieved from score
aEnv      expon     1, p3, iEndVal
aSig      poscil    aEnv, 500, giSine
          outall    aSig*.85
          endin
</CsInstruments>
<CsScore>
; p1 p2 p3 p4
i 1  0  1  0.001
i 1  1  1  0.000001
i 1  2  1  0.000000000000001
e
</CsScore>
</CsoundSynthesizer>
