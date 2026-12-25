<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; lfx-string.csd: LiveFX 16: String Resonators
; Richard Boulanger. From The Csound Catalog: CsoundMeta: Live Effects. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

gaStresL  init      0
gaStresR  init      0

          instr     LiveFX1
kStresLvl init      0.99     ; String resonator, 0 to 1
kInputGain init      1       ; Input gain, 0 to 1
aL        diskin2   "drumloop.aif", 1, 0, 1 ; in place of the live input
aR        =         aL

aL        =         aL * kInputGain
aR        =         aR * kInputGain

          vincr     gaStresL, aL*kStresLvl
          vincr     gaStresR, aR*kStresLvl
          endin

          instr     Streson  ; 'Streson' resonator bank after Steven Cook
kFeedback init      0.95     ; Feedback, 0.8 to 0.97
kPitch1LKnob init      2     ; Pitch 1 left, 0.25 to 4
kPitch2LKnob init      3     ; Pitch 2 left, 0.25 to 5
kPitch3LKnob init      5     ; Pitch 3 left, 0.25 to 6
kPitch1RKnob init      0.5   ; Pitch 1 right, 0.25 to 2
kPitch2RKnob init      1.1   ; Pitch 2 right, 0.25 to 4
kPitch3RKnob init      4.6   ; Pitch 3 right, 0.25 to 8
kRandRateL init      0.2     ; Random rate left, 0.1 to 1
kRandRateR init      0.3     ; Random rate right, 0.1 to 1
kRandDepthL init      0.01   ; Random depth left, 0 to 1
kRandDepthR init      0.01   ; Random depth right, 0 to 1
kDryWetKnob init      0.6    ; Dry/wet, 0 to 1
          denorm    gaStresL, gaStresR

kFbk      =         kFeedback

kPitch1L  =         kPitch1LKnob
kPitch2L  =         kPitch2LKnob
kPitch3L  =         kPitch3LKnob

kRndL1    jitter    kRandDepthL, kRandRateL, kRandRateR
kRndL2    jitter    kRandDepthL, kRandRateL, kRandRateR
kRndL3    jitter    kRandDepthL, kRandRateL, kRandRateR

ares1L    streson   gaStresL, 155*kPitch1L*kRndL1, kFbk
ares2L    streson   gaStresL, 164*kPitch2L*kRndL2, kFbk
ares3L    streson   gaStresL, 175*kPitch3L*kRndL3, kFbk

aL        =         (ares1L + ares2L + ares3L) * .3

kPitch1R  =         kPitch1RKnob
kPitch2R  =         kPitch2RKnob
kPitch3R  =         kPitch3RKnob

kRndR1    jitter    kRandDepthR, kRandRateR, kRandRateL
kRndR2    jitter    kRandDepthR, kRandRateR, kRandRateL
kRndR3    jitter    kRandDepthR, kRandRateR, kRandRateL

ares1R    streson   gaStresR, 105*kPitch1R*kRndR1, kFbk
ares2R    streson   gaStresR, 167*kPitch2R*kRndR2, kFbk
ares3R    streson   gaStresR, 206*kPitch3R*kRndR3, kFbk

aR        =         (ares1R + ares2R + ares3R) * .3

kDryWet   =         kDryWetKnob

amixL     ntrpol    gaStresL, aL, kDryWet
amixR     ntrpol    gaStresR, aR, kDryWet

          outs      amixL, amixR

          clear     gaStresL, gaStresR
          endin
</CsInstruments>
<CsScore>
i "LiveFX1" 0 24
i "Streson" 0 24
e
</CsScore>
</CsoundSynthesizer>
