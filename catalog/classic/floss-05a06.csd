<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; floss-05a06.csd: A Straight Fade and a Curved Fade
; Iain McCurdy. From The Csound Catalog: Csound FLOSS Manual. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Example by Iain McCurdy

giSine    ftgen     0, 0, 2^12, 10, 1  ; a sine wave

          instr     1                  ; line envelope
aEnv      line      1, p3, 0
aSig      poscil    aEnv, 500, giSine
          outall    aSig*.85
          endin

          instr     2                  ; expon envelope
aEnv      expon     1, p3, 0.0001
aSig      poscil    aEnv, 500, giSine
          outall    aSig*.85
          endin
</CsInstruments>
<CsScore>
i 1 0 2  ; line envelope
i 2 2 1  ; expon envelope
e
</CsScore>
</CsoundSynthesizer>
