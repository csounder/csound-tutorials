<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; man-tanh.csd: Tanh
; Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1

asig1     vco       1, 440, 2, 0.4, 1
asig2     vco       1, 800, 3, 0.5, 1
asig      =         asig1+asig2                         ; will go out of range
          outs      (tanh(asig))*.85, (tanh(asig))*.85  ; but tanh is a limiter

          endin
</CsInstruments>
<CsScore>
f 1 0 65536 10 1  ; sine

i 1 0 1
e
</CsScore>
</CsoundSynthesizer>
