<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mta-chopped-square.csd: Chopped by Two Squares
; Richard Boulanger. From The Csound Catalog: CsoundMeta: Worlds and Instruments. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; THE KNOBS
gkInputGain init      1     ; Input gain, 0 to 1
gkGrainLvl init      0.95   ; Grain: Grain, 0 to 1
gkGrainRateL init      6    ; Grain: Rate L, 2 to 86
gkFilterCutL init      110  ; Filter: Cut L, 100 to 200
gkGrainRateR init      6    ; Grain: Rate R, 2 to 86
gkFilterCutR init      110  ; Filter: Cut R, 100 to 200
gkDryWet  init      0.99    ; Dry/wet, 0 to 1
gkVerbLvl init      0.9     ; Reverb: Reverb, 0 to 1
gkVerbSize init      0.9    ; Reverb: Size, 0.2 to 1
gkVerbDamp init      8000   ; Reverb: Damp, 20 to 12000
gaGrainL  init      0
gaGrainR  init      0
gaVerbL   init      0
gaVerbR   init      0

          instr     Input

; audio input
aL        diskin2   "drumloop.aif", 1, 0, 1 ; THE LIVE INPUT
aR        =         aL

aL        =         aL * gkInputGain
aR        =         aR * gkInputGain

          vincr     gaGrainL, aL*gkGrainLvl
          vincr     gaGrainR, aR*gkGrainLvl

          endin

          instr     Grain
          denorm    gaGrainL, gaGrainR

aModL     lfo       1, gkGrainRateL, 3
aModL     butlp     aModL, gkFilterCutL
aModLL    lfo       1, (gkGrainRateL)*rnd(1), 3
aModLL    butlp     aModLL, (gkFilterCutL)*rnd(10)

aModR     lfo       1, gkGrainRateR, 3
aModR     butlp     aModR, gkFilterCutR
aModRR    lfo       1, (gkGrainRateR)*rnd(2), 3
aModRR    butlp     aModRR, (gkFilterCutR)*rnd(10)

aL        =         gaGrainL * (aModL+aModLL)
aR        =         gaGrainR * (aModR+aModRR)

aL        clip      aL, 1, .99
aR        clip      aR, 1, .99

amixL     ntrpol    gaGrainL, aL, gkDryWet
amixR     ntrpol    gaGrainR, aR, gkDryWet

          vincr     gaVerbL, amixL*gkVerbLvl
          vincr     gaVerbR, amixR*gkVerbLvl

          outs      amixL*.6, amixR*.6

          clear     gaGrainL, gaGrainR
          endin

          instr     Reverb
          denorm    gaVerbL, gaVerbR
aL, aR    reverbsc  gaVerbL, gaVerbR, gkVerbSize, gkVerbDamp
amixL     ntrpol    gaVerbL, aL, gkDryWet
amixR     ntrpol    gaVerbR, aR, gkDryWet
          outs      amixL*.6, amixR*.6
          clear     gaVerbL, gaVerbR
          endin
</CsInstruments>
<CsScore>
i "Input"  0 14
i "Grain"  0 14
i "Reverb" 0 14
e
</CsScore>
</CsoundSynthesizer>
