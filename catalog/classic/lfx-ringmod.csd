<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; lfx-ringmod.csd: LiveFX 4: Ring Modulator
; Richard Boulanger. From The Csound Catalog: CsoundMeta: Live Effects. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

gaRingModL init      0
gaRingModR init      0

          instr     LiveFX1
kRingModLvl init      0.96              ; Ring change, 0 to 1
kInputGainKnob init      1              ; Input gain, 0 to 1
; audio input
aL        diskin2   "fox.wav", 1, 0, 1  ; in place of the live input
aR        =         aL

kInputGain =         kInputGainKnob

aL        =         aL * kInputGain
aR        =         aR * kInputGain

          vincr     gaRingModL, aL*kRingModLvl
          vincr     gaRingModR, aR*kRingModLvl
          endin

          instr     RingMod             ; from Heintz
kRingModFrqLKnob init      500          ; Ring change frequency left, 10 to 1800
kRingModFrqRKnob init      400          ; Ring change frequency right, 10 to 1800
kDryWetKnob init      0.94              ; Dry/wet, 0 to 1

kRingModFrqL =         kRingModFrqLKnob
kRingModFrqR =         kRingModFrqRKnob

aL        poscil    gaRingModL, kRingModFrqL
aR        poscil    gaRingModR, kRingModFrqR

kDryWet   =         kDryWetKnob

amixL     ntrpol    gaRingModL, aL, kDryWet
amixR     ntrpol    gaRingModR, aR, kDryWet

          outs      amixL*.89, amixR*.89

          clear     gaRingModL, gaRingModR

          endin
</CsInstruments>
<CsScore>
i "LiveFX1" 0 24
i "RingMod" 0 24
e
</CsScore>
</CsoundSynthesizer>
