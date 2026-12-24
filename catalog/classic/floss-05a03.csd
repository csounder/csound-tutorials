<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; floss-05a03.csd: Attack, Decay, Sustain, Release
; Iain McCurdy. From The Csound Catalog: Csound FLOSS Manual. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Example by Iain McCurdy

giSine    ftgen     0, 0, 2^12, 10, 1                           ; a sine wave

          instr     1
; |-attack-|-decay--|---sustain---|-release-|
aEnv      linseg    0, 0.01, 1, 0.1, 0.1, p3-0.21, 0.1, 0.1, 0  ; a more complex amplitude envelope
aSig      poscil    aEnv, 500, giSine
          outall    aSig*.85
          endin
</CsInstruments>
<CsScore>
i 1 0 1
i 1 2 5
e
</CsScore>
</CsoundSynthesizer>
