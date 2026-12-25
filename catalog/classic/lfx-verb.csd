<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; lfx-verb.csd: LiveFX 6: Reverb
; Richard Boulanger. From The Csound Catalog: CsoundMeta: Live Effects. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

gaVerbL   init      0
gaVerbR   init      0

          instr     Input
kInputGain init      1                       ; Input gain, 0 to 1
kVerbLvl  init      0.9                      ; Reverb, 0 to 1

; audio input
aL        diskin2   "drumloop.aif", 1, 0, 1  ; in place of the live input
aR        =         aL

aL        =         aL * kInputGain
aR        =         aR * kInputGain

          vincr     gaVerbL, aL*kVerbLvl
          vincr     gaVerbR, aR*kVerbLvl
          endin

          instr     Reverb
kDryWet   init      0.95                     ; Dry/wet, 0 to 1
kVerbSize init      0.9                      ; Reverb size, 0.1 to 0.98
kVerbDamp init      10000                    ; Reverb damp, 20 to 20000
          denorm    gaVerbL, gaVerbR
aL, aR    reverbsc  gaVerbL, gaVerbR, kVerbSize, kVerbDamp
amixL     ntrpol    gaVerbL, aL, kDryWet
amixR     ntrpol    gaVerbR, aR, kDryWet
          outs      amixL, amixR
          clear     gaVerbL, gaVerbR
          endin
</CsInstruments>
<CsScore>
i "Input"  0 24
i "Reverb" 0 24
e
</CsScore>
</CsoundSynthesizer>
