<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; lfx-eq-parametric.csd: LiveFX 36: Parametric Equalizer
; Richard Boulanger. From The Csound Catalog: CsoundMeta: Live Effects. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

gaParEqL  init      0
gaParEqR  init      0

; gaMixInput init 0

          instr     Input
kInputLvl init      1          ; Input level, 0 to 1
aL        diskin2   "drumloop.aif", 1, 0, 1 ; in place of the live input
aR        =         aL
          vincr     gaParEqL, aL * kInputLvl
          vincr     gaParEqR, aR * kInputLvl
          endin

          instr     EQpar3
kDryWetMixKnob init      0.99  ; Dry/wet, 0 to 1
kLowCutKnob init      80       ; Low cutoff, 20 to 300
kMidCutKnob init      400      ; Mid: Cutoff, 300 to 1250
kHiCutKnob init      2000      ; Hi cutoff, 1000 to 15000
kSweepCutKnob init      900    ; Sweep: Cutoff, 40 to 12000
kMidQKnob init      0          ; Mid: Q, -0.6 to 40
kHiQKnob  init      0          ; High Q, -0.6 to 2
kSweepQKnob init      0        ; Sweep: Q, -0.6 to 40
kLowGainKnob init      -3      ; Low gain, -32 to 12
kMidGainKnob init      -3      ; Mid: Gain, -32 to 18
kHiGainKnob init      -3       ; Hi gain, -32 to 12
kSweepGainKnob init      -3    ; Sweep: Gain, -32 to 18
          denorm    gaParEqL, gaParEqR
gaMixIn   =         (gaParEqL+gaParEqR) * .5

kLowCut   =         kLowCutKnob
kMidCut   =         kMidCutKnob
kSweepCut =         kSweepCutKnob
kHiCut    =         kHiCutKnob
kLowGain  =         ampdbfs(kLowGainKnob)
kMidGain  =         ampdbfs(kMidGainKnob)
kSweepGain =         ampdbfs(kSweepGainKnob)
kHiGain   =         ampdbfs(kHiGainKnob)
kLowQ     =         chnget:k("lowQ")
kMidQ     =         kMidQKnob
kSweepQ   =         kSweepQKnob
kHiQ      =         kHiQKnob

; Mode 0=Peaking EQ, 1=Low Shelf, 2=High Shelf
aLow      pareq     gaMixIn, kLowCut, kLowGain, .707+kLowQ, 1
aMid      pareq     gaMixIn, kMidCut, kMidGain, .707+kMidQ, 0
aSweep    pareq     gaMixIn, kSweepCut, kSweepGain, .707+kSweepQ, 0
aHi       pareq     gaMixIn, kHiCut, kHiGain, .707+kHiQ, 2

aEqMix    =         aLow + aMid + aHi + aSweep

kDryWetMix =         kDryWetMixKnob

aMixL     ntrpol    gaParEqL, aEqMix, kDryWetMix
aMixR     ntrpol    gaParEqR, aEqMix, kDryWetMix

          outs      aMixL*.27, aMixR*.27

          clear     gaParEqL, gaParEqR
          endin
</CsInstruments>
<CsScore>
i "Input"  0 24
i "EQpar3" 0 24
e
</CsScore>
</CsoundSynthesizer>
