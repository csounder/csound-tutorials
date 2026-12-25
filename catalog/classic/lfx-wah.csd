<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; lfx-wah.csd: LiveFX 8: Wah-Wah
; Richard Boulanger. From The Csound Catalog: CsoundMeta: Live Effects. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

gaMoogL   init      0
gaMoogR   init      0
gaVerbL   init      0
gaVerbR   init      0

          instr     Input
kInputGain init      1    ; Input gain, 0 to 1
kMoogLvl  init      0.99  ; Moog VCF, 0 to 1
aL        diskin2   "celloop1.wav", 1, 0, 1 ; in place of the live input
aR        =         aL

aL        =         aL * kInputGain
aR        =         aR * kInputGain

          vincr     gaMoogL, aL*kMoogLvl
          vincr     gaMoogR, aR*kMoogLvl

          endin

          instr     MoogVCF
kDryWet   init      0.9   ; Dry/wet, 0 to 1
kMoogCutL init      600   ; Moog cutoff left, 200 to 1500
kMoogRezL init      0.8   ; Moog resonance left, 0 to 0.86
kMoogCutR init      500   ; Moog cutoff right, 20 to 1500
kMoogRezR init      0.86  ; Moog resonance right, 0 to 0.86
kLfoDepthL init      0.3  ; LFO depth left, 0 to 0.9
kLfoRateL init      1     ; LFO rate left, 0.1 to 8
kLfoDepthR init      0.3  ; LFO depth right, 0.2 to 0.9
kLfoRateR init      1     ; LFO rate right, 0 to 8
          denorm    gaMoogL, gaMoogR
kLfoL     lfo       (kMoogCutL)*(kLfoDepthL), kLfoRateL
kLfoR     lfo       (kMoogCutR)*(kLfoDepthR), kLfoRateR
aL        moogvcf2  gaMoogL, kMoogCutL+kLfoL, kMoogRezL
aR        moogvcf2  gaMoogR, kMoogCutR+kLfoR, kMoogRezR

amixL     ntrpol    gaMoogL, aL, kDryWet
amixR     ntrpol    gaMoogR, aR, kDryWet

          outs      amixL, amixR

          clear     gaMoogL, gaMoogR
          endin
</CsInstruments>
<CsScore>
i "Input"   0 24
i "MoogVCF" 0 24
e
</CsScore>
</CsoundSynthesizer>
