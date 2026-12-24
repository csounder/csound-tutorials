<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; floss-05d01.csd: One Echo
; Iain McCurdy. From The Csound Catalog: Csound FLOSS Manual. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Example by Iain McCurdy

giSine    ftgen     0, 0, 2^12, 10, 1  ; a sine wave

          instr     1
; create an input signal
kEnv      loopseg   0.5, 0, 0, 0, 0.0005, 1, 0.1, 0, 1.9, 0
kCps      randomh   400, 600, 0.5
aEnv      interp    kEnv
aSig      poscil    aEnv, kCps, giSine

; create a delay buffer
aBufOut   delayr    0.3
          delayw    aSig

; send audio to output (input and output to the buffer are mixed)
          outall    (aSig + (aBufOut*0.2))*.85
          endin
</CsInstruments>
<CsScore>
i 1 0 25
e
</CsScore>
</CsoundSynthesizer>
