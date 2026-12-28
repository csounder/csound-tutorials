<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; rst-riser.csd: Riser
; Dr.B & Dr.C (co-designed by Richard Boulanger and Dr.C). From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          seed      0

gaReverb  init      0

; Epic cinematic riser
          instr     1
kFreq     expseg    80, p3, 3500
kEnv      linseg    0, p3*0.4, 0.18, p3*0.6, 0.3

; Main sweep
aNoise    rand      kEnv
aRise     butterbp  aNoise, kFreq, 800

; Low rumble
aRumble   butterbp  aNoise, kFreq*0.3, 150

; High shimmer
kShimFreq expseg    4000, p3, 10000
aShimmer  butterbp  aNoise, kShimFreq, 3000

; Pitched element
aOsc1     oscili    kEnv*0.3, kFreq*0.5
aOsc2     oscili    kEnv*0.2, kFreq*0.75

aOut      =         (aRise + aRumble * 0.7 + aShimmer * 0.6 + aOsc1 + aOsc2) * 0.4

gaReverb  =         gaReverb + aOut * 0.35

          outs      aOut*6.5, aOut*6.5
          endin

          instr     99
aL, aR    reverbsc  gaReverb, gaReverb, 0.8, 8000
          outs      (aL*0.5)*6.5, (aR*0.5)*6.5
          clear     gaReverb
          endin
</CsInstruments>
<CsScore>
i 1  0 3.5
i 99 0 4
e
</CsScore>
</CsoundSynthesizer>
