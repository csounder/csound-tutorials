<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; lfx-shimmer.csd: LiveFX 3: Shimmer Reverb
; Richard Boulanger. From The Csound Catalog: CsoundMeta: Live Effects. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

gaShimmerL init      0
gaShimmerR init      0

          instr     LiveFX1
kShimmerLvl init      0.95               ; Shimmer reverb, 0 to 1
kInputGainKnob init      1               ; Input gain, 0 to 1

; audio input
aL        diskin2   "sing.wav", 1, 0, 1  ; in place of the live input
aR        =         aL

kInputGain =         kInputGainKnob

aL        =         aL * kInputGain
aR        =         aR * kInputGain

          vincr     gaShimmerL, aL*kShimmerLvl
          vincr     gaShimmerR, aR*kShimmerLvl

          endin

          instr     Shimmer              ; from Steven Yi
kShimmerMod init      0.95               ; Shimmer change, 0.6 to 0.995
kDryWetKnob init      0.93               ; Dry/wet, 0 to 1

          denorm    gaShimmerL, gaShimmerR

aL        =         gaShimmerL
aR        =         gaShimmerR

; pre-delay
aL        =         vdelay3(aL, 100, 100)
aR        =         vdelay3(aR, 100, 100)

afbl      init      0
afbr      init      0
ifblvl    =         0.45

aL        =         aL + (afbl * ifblvl)
aR        =         aR + (afbr * ifblvl)

; important, or signal bias grows rapidly
aL        =         dcblock2(aL)
aR        =         dcblock2(aR)

aL        =         tanh(aL)
aR        =         tanh(aR)

kFBlvl    =         kShimmerMod
aL, aR    reverbsc  aL, aR, .98*kFBlvl, 16000

iratio    =         1.5
ideltime  =         100

ifftsize  =         2048
ioverlap  =         ifftsize / 4
iwinsize  =         ifftsize
iwinshape =         1                    ; von-Hann window

fftin     pvsanal   aL, ifftsize, ioverlap, iwinsize, iwinshape
fftscale  pvscale   fftin, iratio, 0, 1
atransL   pvsynth   fftscale

fftin2    pvsanal   aR, ifftsize, ioverlap, iwinsize, iwinshape
fftscale2 pvscale   fftin2, iratio, 0, 1
atransR   pvsynth   fftscale2

; ; delay the feedback to let it build up over time
afbl      =         vdelay3(atransL, ideltime, ideltime)
afbr      =         vdelay3(atransR, ideltime, ideltime)

kDryWet   =         kDryWetKnob

amixL     ntrpol    gaShimmerL, aL, kDryWet
amixR     ntrpol    gaShimmerR, aR, kDryWet

          outs      amixL*.73, amixR*.73

          clear     gaShimmerL, gaShimmerR

          endin
</CsInstruments>
<CsScore>
i "LiveFX1" 0 24
i "Shimmer" 0 24
e
</CsScore>
</CsoundSynthesizer>
