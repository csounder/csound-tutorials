<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; lfx-waveset.csd: LiveFX 12: Waveset Distortion
; Richard Boulanger. From The Csound Catalog: CsoundMeta: Live Effects. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

gaWavesetL init      0
gaWavesetR init      0

          instr     LiveFX1
kWavesetLvl init      0.96                                    ; Waveset, 0 to 1
kInputGain init      1                                        ; Input gain, 0 to 1
aL        diskin2   "sing.wav", 1, 0, 1                       ; in place of the live input
aR        =         aL

aL        =         aL * kInputGain
aR        =         aR * kInputGain

          vincr     gaWavesetL, aL*kWavesetLvl
          vincr     gaWavesetR, aR*kWavesetLvl
          endin

          instr     Waveset
kWavesetModL init      3                                      ; Waveset change left, 1.1 to 14
kWavesetModR init      14                                     ; Waveset change right, 1.2 to 24
kDryWetKnob init      0.99                                    ; Dry/wet, 0 to 1
          denorm    gaWavesetL, gaWavesetR
kMovedL   changed2  kWavesetModL
          if kMovedL=1 then
          reinit    UPDATE
kMovedL   =         0
          endif

kMovedR   changed2  kWavesetModR
          if kMovedR=1 then
          reinit    UPDATE
kMovedR   =         0
          endif

UPDATE:
kGate     adsr      .1, .1, 1, .1

aL        waveset   gaWavesetL*kGate, kWavesetModL, 44100*12  ; memory for twelve seconds
aR        waveset   gaWavesetR*kGate, kWavesetModR, 44100*12  ; memory for twelve seconds

kDryWet   =         kDryWetKnob

amixL     ntrpol    gaWavesetL, aL, kDryWet
amixR     ntrpol    gaWavesetR, aR, kDryWet

          outs      amixL, amixR

          clear     gaWavesetL, gaWavesetR
          endin
</CsInstruments>
<CsScore>
i "LiveFX1" 0 24
i "Waveset" 0 24
e
</CsScore>
</CsoundSynthesizer>
