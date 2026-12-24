<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; floss-05a01.csd: The First Envelope
; Iain McCurdy. From The Csound Catalog: Csound FLOSS Manual. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Example by Iain McCurdy

giSine    ftgen     0, 0, 2^12, 10, 1  ; a sine wave

          instr     1
aEnv      line      0.5, 2, 0          ; amplitude envelope
aSig      poscil    aEnv, 500, giSine  ; audio oscillator
          outall    aSig               ; audio sent to output
          endin
</CsInstruments>
<CsScore>
i 1 0 2  ; instrument 1 plays a note for 2 seconds
e
</CsScore>
</CsoundSynthesizer>
