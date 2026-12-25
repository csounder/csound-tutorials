<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; lfx-flanger.csd: LiveFX 7: Flanger
; Richard Boulanger. From The Csound Catalog: CsoundMeta: Live Effects. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

gaFlangeL init      0
gaFlangeR init      0

          instr     Input
kInputGain init      1                       ; Input gain, 0 to 1
kFlangeLvl init      0.95                    ; Flanger, 0 to 1
aL        diskin2   "drumloop.aif", 1, 0, 1  ; in place of the live input
aR        =         aL

aL        =         aL * kInputGain
aR        =         aR * kInputGain

          vincr     gaFlangeL, aL*kFlangeLvl
          vincr     gaFlangeR, aR*kFlangeLvl
          endin

          instr     Flanger
kDryWet   init      0.7                      ; Dry/wet, 0 to 0.9
kFeedback init      0.97                     ; Feedback, 0.1 to 0.99
kFlangeDepthL init      0.02                 ; Flange depth left, 0.01 to 0.025
kFlangeRateR init      0.002                 ; Flange rate left, 0.001 to 0.03
kFlangeDepthR init      0.02                 ; Flange depth right, 0.01 to 0.025
kFlangeRateL init      0.002                 ; Flange rate right, 0.001 to 0.03
          denorm    gaFlangeL, gaFlangeR

adelL     oscil     kFlangeDepthL, kFlangeRateL
adelR     oscil     kFlangeDepthR, kFlangeRateR

aflgL     flanger   gaFlangeL, adelL, kFeedback
aflgR     flanger   gaFlangeR, adelR, kFeedback

asigL     clip      aflgL, 1, 1
asigR     clip      aflgR, 1, 1

aL        =         asigL+gaFlangeL
aR        =         asigR+gaFlangeR

amixL     ntrpol    gaFlangeL, aL, kDryWet
amixR     ntrpol    gaFlangeR, aR, kDryWet

          outs      amixL*.59, amixR*.59

          clear     gaFlangeL, gaFlangeR
          endin
</CsInstruments>
<CsScore>
i "Input"   0 24
i "Flanger" 0 24
e
</CsScore>
</CsoundSynthesizer>
