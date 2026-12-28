<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; rst-boom-hit.csd: Boom
; Dr.B & Dr.C (co-designed by Richard Boulanger and Dr.C). From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          seed      0

gaReverb  init      0

; Deep boom hit
          instr     1
aNoise    rand      0.38
kEnv      expseg    0.0001, 0.005, 1, 0.08, 0.4, 0.3, 0.0001

; Very low frequencies
aVLow     butterbp  aNoise, 50, 40
aLow      butterbp  aNoise, 120, 90
aMid      butterbp  aNoise, 400, 300

; Sub bass tone
aSub      oscili    0.3, 45
kSubEnv   expseg    0.0001, 0.008, 1, 0.15, 0.3, 0.22, 0.0001
aSub      =         aSub * kSubEnv

aBoom     =         (aVLow + aLow * 0.8 + aMid * 0.4 + aSub) * kEnv * 0.4

gaReverb  =         gaReverb + aBoom * 0.35

          outs      aBoom*7.5, aBoom*7.5
          endin

          instr     99
aL, aR    reverbsc  gaReverb, gaReverb, 0.7, 4000
          outs      (aL*0.45)*7.5, (aR*0.45)*7.5
          clear     gaReverb
          endin
</CsInstruments>
<CsScore>
i 1  0 0.6
i 99 0 1.5
e
</CsScore>
</CsoundSynthesizer>
