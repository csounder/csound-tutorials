<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; csm-square-chopper.csd: COSMO: Square Modulator
; Bernt Isak Wærstad. From The Csound Catalog: COSMO: Csound On Stage Musical Operator. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          opcode    MykLinExp, k, kiiii
kInValue, iInLow, iInHigh, iOutLow, iOutHigh xin
kBase     =         (iOutHigh/iOutLow)
kPow      =         ((kInValue-iInLow)/(iInHigh-iInLow))
kOutputExpValue pow       kBase, kPow
          xout      kOutputExpValue*iOutLow
          endop
          opcode    SquareMod, aa, aakk
ainL, ainR, kFreq, kMix0 xin
kMix      =         kMix0
kRate     MykLinExp kFreq, 0, 1, 0.5, 45
kMix      scale     kMix, 1, 0

aMod      lfo       1, kRate, 3
aMod      butlp     aMod, 300
aFXL      =         ainL * aMod
aFXR      =         ainR * aMod
aoutL     =         (ainL * (1-kMix)) + (aFXL * kMix)
aoutR     =         (ainR * (1-kMix)) + (aFXR * kMix)
          xout      aoutL, aoutR
          endop

          instr     1
kFreq     init      0.4                    ; Frequency, 0 to 1
kMix      init      0.9                    ; Mix, 0 to 1
ain       diskin2   "guitar.wav", 1, 0, 1  ; the live input
aL, aR    SquareMod ain, ain, kFreq, kMix
          outs      aL, aR
          endin
</CsInstruments>
<CsScore>
i 1 0 12
e
</CsScore>
</CsoundSynthesizer>
