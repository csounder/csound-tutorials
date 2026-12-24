<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; floss-05a09.csd: An Envelope in a Table
; Iain McCurdy. From The Csound Catalog: Csound FLOSS Manual. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Example by Iain McCurdy

giSine    ftgen     0, 0, 2^12, 10, 1         ; a sine wave
giEnv     ftgen     0, 0, 2^12, 9, 0.5, 1, 0  ; the envelope shape: a half sine

          instr     1
aEnv      poscil    1, 1/p3, giEnv            ; read the envelope once during the note
aSig      poscil    aEnv, 500, giSine         ; audio oscillator
          outall    aSig*.85                  ; audio sent to output
          endin
</CsInstruments>
<CsScore>
; 7 notes, increasingly short
i 1 0 2
i 1 2 1
i 1 3 0.5
i 1 4 0.25
i 1 5 0.125
i 1 6 0.0625
i 1 7 0.03125
f 0 7.1
e
</CsScore>
</CsoundSynthesizer>
