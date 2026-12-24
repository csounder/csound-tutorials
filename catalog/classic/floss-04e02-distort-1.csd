<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; floss-04e02-distort-1.csd: Slowly into Distortion
; Csound FLOSS Manual. From The Csound Catalog: Csound FLOSS Manual. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

giSine    ftgen     1, 0, 1025, 10, 1              ; sine function
giTanh    ftgen     2, 0, 257, "tanh", -10, 10, 0  ; tanh function

          instr     1
aSig      poscil    1, 200, giSine                 ; a sine wave
kAmt      line      0, p3, 1                       ; rising distortion amount
aDst      distort   aSig, kAmt, giTanh             ; distort the sine tone
          outall    (aDst*0.1)*.85
          endin
</CsInstruments>
<CsScore>
i 1 0 4
</CsScore>
</CsoundSynthesizer>
