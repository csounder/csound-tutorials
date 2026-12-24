<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; floss-04e03-distort-2.csd: Two Sines into One Distortion
; Csound FLOSS Manual. From The Csound Catalog: Csound FLOSS Manual. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

giSine    ftgen     1, 0, 1025, 10, 1
giTanh    ftgen     2, 0, 257, "tanh", -10, 10, 0

          instr     1
kAmt      line      0, p3, 1                  ; rising distortion amount
aSig      poscil    1, 200, giSine            ; a sine
aSig2     poscil    kAmt*0.8, 400, giSine     ; a sine an octave above
aDst      distort   aSig+aSig2, kAmt, giTanh  ; distort a mixture of the two sines
          outall    (aDst*0.1)*.85
          endin
</CsInstruments>
<CsScore>
i 1 0 4
</CsScore>
</CsoundSynthesizer>
