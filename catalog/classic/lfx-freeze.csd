<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; lfx-freeze.csd: LiveFX 14: Spectral Freeze
; Richard Boulanger. From The Csound Catalog: CsoundMeta: Live Effects. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

gaPVSfreezeL init      0
gaPVSfreezeR init      0
gaRevL    init      0
gaRevR    init      0

          instr     LiveFX1
kInputGainKnob init      1                              ; Input gain, 0 to 1
kFreezeLvl init      0.96                               ; Freeze, 0 to 1
aL        diskin2   "sing.wav", 1, 0, 1                 ; in place of the live input
aR        =         aL

kInputGain =         kInputGainKnob

aL        =         aL * kInputGain
aR        =         aR * kInputGain

          vincr     gaPVSfreezeL, aL*kFreezeLvl
          vincr     gaPVSfreezeR, aR*kFreezeLvl
          endin

          instr     PVSfreeze                           ; from Heintz
kDryWetKnob init      0.96                              ; Dry/wet, 0 to 1
kFreezeFrqRate init      1.1                            ; Freeze frequency rate, 0.3 to 2
kFreezeAmpRate init      1.5                            ; Freeze amplitude rate, 0.3 to 2
kProbMin  init      0.6                                 ; Freeze probability min, 0.4 to 3
kProbMax  init      1.5                                 ; Freeze probability max, 0.4 to 3
          denorm    gaPVSfreezeL, gaPVSfreezeR

aIn       =         (gaPVSfreezeL+gaPVSfreezeR) * .5

ifftsize  =         256
ioverlap  =         ifftsize / 2
iwinsize  =         ifftsize
iwinshape =         1                                   ; von-Hann window

kfrq      randomh   kProbMin, kProbMax, kFreezeFrqRate  ; probability of freezing freqs:
kamp      randomh   kProbMin, kProbMax, kFreezeAmpRate  ; probability of freezing amps:
fftin     pvsanal   aIn, ifftsize, ioverlap, iwinsize, iwinshape ; fft-analysis of file
freeze    pvsfreeze fftin, kamp, kfrq                   ; freeze amps or freqs independently
aOut      pvsynth   freeze

kDryWet   =         kDryWetKnob

amixL     ntrpol    aIn, aOut, kDryWet
amixR     ntrpol    aIn, aOut, kDryWet

          outs      amixL*2.5, amixR*2.5

          clear     gaPVSfreezeL, gaPVSfreezeR

          endin
</CsInstruments>
<CsScore>
i "LiveFX1"   0 24
i "PVSfreeze" 0 24
e
</CsScore>
</CsoundSynthesizer>
