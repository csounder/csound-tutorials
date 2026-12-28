<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; rst-footsteps-gravel.csd: Footsteps on Gravel
; Dr.B & Dr.C (co-designed by Richard Boulanger and Dr.C). From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          seed      0

gaReverb  init      0

; Walking on gravel - crunchy, sharp
          instr     1
kStepRate =         1.8
kTrig     metro     kStepRate

          if kTrig == 1 then
iDelay    =         rnd(0.03)
          event     "i", 2, iDelay, 0.35, 0.5
          endif
          endin

; Single gravel step
          instr     2
iPan      =         p4

aNoise    rand      0.25

; Sharp attack for crunch
kEnv      expseg    0.0001, 0.005, 1, 0.15, 0.4, 0.195, 0.0001

; Multiple frequency bands for crunch texture
aHigh     butterbp  aNoise, 4500 + rnd(2000), 2500
aMidHigh  butterbp  aNoise, 2000 + rnd(800), 1200
aMid      butterbp  aNoise, 800 + rnd(300), 600
aLow      butterbp  aNoise, 200 + rnd(80), 150

; Crunchy overlay with fast modulation
kCrunch   lfo       1, 120 + rnd(80)
aCrunchNoise rand      0.12 * abs(kCrunch)
aCrunch   butterbp  aCrunchNoise, 3000, 2000

aStep     =         (aHigh * 0.6 + aMidHigh * 0.7 + aMid * 0.8 + aLow + aCrunch * 0.5) * kEnv * 0.35

gaReverb  =         gaReverb + aStep * 0.15

aL, aR    pan2      aStep, iPan
          outs      aL*16, aR*16
          endin

          instr     99
aL, aR    reverbsc  gaReverb, gaReverb, 0.6, 6000
          outs      (aL*0.25)*16, (aR*0.25)*16
          clear     gaReverb
          endin
</CsInstruments>
<CsScore>
i 1  0 10
i 99 0 10.5
e
</CsScore>
</CsoundSynthesizer>
