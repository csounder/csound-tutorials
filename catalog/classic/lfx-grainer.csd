<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; lfx-grainer.csd: LiveFX 11: Grainer
; Richard Boulanger. From The Csound Catalog: CsoundMeta: Live Effects. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

gaGrainL  init      0
gaGrainR  init      0
gaVerbL   init      0
gaVerbR   init      0

          instr     Input
kInputGain init      1                       ; Input gain, 0 to 1
kGrainLvl init      0.95                     ; Grain, 0 to 1
aL        diskin2   "celloop1.wav", 1, 0, 1  ; in place of the live input
aR        =         aL

aL        =         aL * kInputGain
aR        =         aR * kInputGain

          vincr     gaGrainL, aL*kGrainLvl
          vincr     gaGrainR, aR*kGrainLvl

          endin

          instr     Grain
kDryWet   init      0.99                     ; Dry/wet, 0 to 1
kGrainRateL init      6                      ; Grain rate left, 2 to 86
kGrainRateR init      6                      ; Grain rate right, 2 to 86
kFilterCutL init      110                    ; Filter cutoff left, 100 to 200
kFilterCutR init      110                    ; Filter cutoff right, 100 to 200
          denorm    gaGrainL, gaGrainR

aModL     lfo       1, kGrainRateL, 3
aModL     butlp     aModL, kFilterCutL
aModLL    lfo       1, (kGrainRateL)*rnd(1), 3
aModLL    butlp     aModLL, (kFilterCutL)*rnd(10)

aModR     lfo       1, kGrainRateR, 3
aModR     butlp     aModR, kFilterCutR
aModRR    lfo       1, (kGrainRateR)*rnd(2), 3
aModRR    butlp     aModRR, (kFilterCutR)*rnd(10)

aL        =         gaGrainL * (aModL+aModLL)
aR        =         gaGrainR * (aModR+aModRR)

amixL     ntrpol    gaGrainL, aL, kDryWet
amixR     ntrpol    gaGrainR, aR, kDryWet

          outs      amixL*.44, amixR*.44

          clear     gaGrainL, gaGrainR
          endin
</CsInstruments>
<CsScore>
i "Input" 0 24
i "Grain" 0 24
e
</CsScore>
</CsoundSynthesizer>
