<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; floss-06a02.csd: Eight Notes for a Recording
; Iain McCurdy. From The Csound Catalog: Csound FLOSS Manual. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; example written by Iain McCurdy

giSine    ftgen     0, 0, 4096, 10, 1            ; a sine wave

          instr     1                            ; a simple tone generator
aEnv      expon     0.2, p3, 0.001               ; a percussive amplitude envelope
aSig      poscil    aEnv, cpsmidinn(p4), giSine  ; audio oscillator
          outall    aSig                         ; send audio to output
          endin
</CsInstruments>
<CsScore>
; two chords
i 1 0   5 60
i 1 0.1 5 65
i 1 0.2 5 67
i 1 0.3 5 71

i 1 3   5 65
i 1 3.1 5 67
i 1 3.2 5 73
i 1 3.3 5 78
e
</CsScore>
</CsoundSynthesizer>
