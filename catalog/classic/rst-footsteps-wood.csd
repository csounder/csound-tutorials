<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; rst-footsteps-wood.csd: Footsteps on Wood
; Dr.B & Dr.C (co-designed by Richard Boulanger and Dr.C). From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          seed      0

gaReverb  init      0

; Walking on wood floor/deck - hollow, resonant
          instr     1
kStepRate =         2.2
kTrig     metro     kStepRate

          if kTrig == 1 then
iDelay    =         rnd(0.015)
          event     "i", 2, iDelay, 0.3, 0.5
          endif
          endin

; Single wood step
          instr     2
iPan      =         p4

; Impact noise
aNoise    rand      0.2
kEnv      expseg    0.0001, 0.003, 1, 0.05, 0.4, 0.247, 0.0001

; Wood resonance - pitched component
iResonFreq =         180 + rnd(40)
aResonance oscili    0.18, iResonFreq
kResonEnv expseg    0.0001, 0.005, 1, 0.1, 0.3, 0.195, 0.0001
aResonance =         aResonance * kResonEnv

; Filtered impact
aImpact   butterbp  aNoise, 1200 + rnd(400), 800
aLow      butterbp  aNoise, 250, 150

; Wood creak
aCreak    butterbp  aNoise, 600 + rnd(200), 300
kCreakEnv linseg    0, 0.02, 0.15, 0.15, 0.1, 0.13, 0
aCreak    =         aCreak * kCreakEnv

aStep     =         (aResonance + aImpact * kEnv * 0.6 + aLow * kEnv + aCreak) * 0.4

gaReverb  =         gaReverb + aStep * 0.25

aL, aR    pan2      aStep, iPan
          outs      aL*14, aR*14
          endin

          instr     99
aL, aR    reverbsc  gaReverb, gaReverb, 0.65, 5500
          outs      (aL*0.3)*14, (aR*0.3)*14
          clear     gaReverb
          endin
</CsInstruments>
<CsScore>
i 1  0 10
i 99 0 10.5
e
</CsScore>
</CsoundSynthesizer>
