<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; lfx-reverse.csd: LiveFX 10: Reverse
; Richard Boulanger. From The Csound Catalog: CsoundMeta: Live Effects. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

gaReverseL init      0
gaReverseR init      0

          instr     Input
kInputGain init      1                  ; Input gain, 0 to 1
kReverseLvl init      0.97              ; Reverse, 0 to 1
aL        diskin2   "fox.wav", 1, 0, 1  ; in place of the live input
aR        =         aL

aL        =         aL * kInputGain
aR        =         aR * kInputGain

          vincr     gaReverseL, aL*kReverseLvl
          vincr     gaReverseR, aR*kReverseLvl

          endin

          instr     Reverse
kDryWet   init      0.9                 ; Dry/wet, 0 to 1
kReverseTimeLKnob init      2           ; Reverse time left, 0.618 to 6
kReverseTimeRKnob init      2           ; Reverse time right, 0.618 to 6
          denorm    gaReverseL, gaReverseR

kReverseTimeL init      .5
ktrigL    changed   kReverseTimeLKnob
          if ktrigL=1 then
kReverseTimeL =         kReverseTimeLKnob
          reinit    UPDATE
          endif

kReverseTimeR init      .5
ktrigR    changed   kReverseTimeRKnob
          if ktrigR=1 then
kReverseTimeR =         kReverseTimeRKnob
          reinit    UPDATE
          endif

UPDATE:

itimeL    =         i(kReverseTimeL)
aptrL     phasor    2/itimeL
aptrL     =         aptrL*itimeL
ienvL     ftgentmp  0, 0, 1024, 7, 0, (1024*0.01), 1, (1024*0.98), 1, (0.01*1024), 0
aenvL     poscil    1, 2/itimeL, ienvL
abufferL  delayr    itimeL
atapL1    deltap3   aptrL
          delayw    gaReverseL
abuffer1  delayr    itimeL
atapR1    deltap3   aptrL
          delayw    gaReverseR
          rireturn

aL1       =         atapL1*aenvL
aR1       =         atapR1*aenvL

itimeR    =         i(kReverseTimeR)
aptrR     phasor    2/itimeR
aptrR     =         aptrR*itimeR
ienvR     ftgentmp  0, 0, 1024, 7, 0, (1024*0.01), 1, (1024*0.98), 1, (0.01*1024), 0
aenvR     poscil    1, 2/itimeR, ienvR
abufferR  delayr    itimeR
atapL2    deltap3   aptrR
          delayw    gaReverseL
abufferR  delayr    itimeR
atapR2    deltap3   aptrR
          delayw    gaReverseR
          rireturn
aL2       =         atapL2*aenvR
aR2       =         atapR2*aenvR

aL        =         (aL1 + aL2) * .5
aR        =         (aR1 + aR2) * .5

amixL     ntrpol    gaReverseL, aL, kDryWet
amixR     ntrpol    gaReverseR, aR, kDryWet

          outs      amixL, amixR

          clear     gaReverseL, gaReverseR
          endin
</CsInstruments>
<CsScore>
i "Input"   0 24
i "Reverse" 0 24
e
</CsScore>
</CsoundSynthesizer>
