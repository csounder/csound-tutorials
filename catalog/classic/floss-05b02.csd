<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; floss-05b02.csd: Three Laws of pan2
; Iain McCurdy. From The Csound Catalog: Csound FLOSS Manual. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Example by Iain McCurdy

          instr     1
imethod   =         p4                      ; read panning method variable from score (p4)
; generate a source sound
aSig      pinkish   0.5                     ; pink noise
aSig      reson     aSig, 500, 30, 1        ; bandpass filtered
aPan      lfo       0.5, 1, 1               ; panning controlled by an lfo
aPan      =         aPan + 0.5              ; offset shifted +0.5

aSigL, aSigR pan2      aSig, aPan, imethod  ; create stereo panned output

          outs      aSigL*23, aSigR*23      ; audio sent to outputs
          endin
</CsInstruments>
<CsScore>
; 3 notes one after the other to demonstrate 3 methods used by pan2
; p1 p2 p3  p4
i 1  0  4.5 0  ; equal power (harmonic)
i 1  5  4.5 1  ; square root method
i 1  10 4.5 2  ; linear
e
</CsScore>
</CsoundSynthesizer>
