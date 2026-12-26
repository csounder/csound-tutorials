<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; lfx-compressor.csd: LiveFX 33: Compressor
; Richard Boulanger. From The Csound Catalog: CsoundMeta: Live Effects. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

gaCompressorL init      0
gaCompressorR init      0

          instr     Input
kInGainKnob init      0                      ; In gain, -36 to 36
aL        diskin2   "drumloop.aif", 1, 0, 1  ; in place of the live input
aR        =         aL
kInGain   =         kInGainKnob
aL        *=        ampdbfs(kInGain)
aR        *=        ampdbfs(kInGain)
          vincr     gaCompressorL, aL
          vincr     gaCompressorR, aR
          endin

          instr     Compressor               ; after Iain McCurdy from Cabbage
kThreshKnob init      -90                    ; Threshold, -90 to 0
kAttKnob  init      0.01                     ; Attack, 0 to 1
kRelKnob  init      0.05                     ; Release, 0 to 1
kRatioKnob init      5                       ; Ratio, 1 to 300
kLookKnob init      0.01                     ; Lookahead, 0 to 1
kGainKnob init      0                        ; Out gain, -36 to 36
kLowKneeKnob init      -36                   ; Low knee, -90 to 0
kHighKneeKnob init      -36                  ; High knee, -90 to 0
kAutogainKnob init      0                    ; Auto gain, 0 to 1
kthresh   =         kThreshKnob
kLowKnee  =         kLowKneeKnob
kHighKnee =         kHighKneeKnob
katt      =         kAttKnob
krel      =         kRelKnob
kratio    =         kRatioKnob
kgain     =         kGainKnob
klook     =         kLookKnob                ; look-ahead time (this will have to be cast as an i-time variable)
klook     init      0.01

          if changed(klook)==1 then          ; if slider is moved...
          reinit    REINIT                   ; ... reinit
          endif
REINIT:
aC_L      compress2 gaCompressorL, gaCompressorL, kthresh, kLowKnee, kHighKnee, kratio, katt, krel, i(klook) ; compress both channels
aC_R      compress2 gaCompressorR, gaCompressorR, kthresh, kLowKnee, kHighKnee, kratio, katt, krel, i(klook)
aC_L      *=        ampdb(kgain)             ; apply make up gain
aC_R      *=        ampdb(kgain)
          rireturn

kAutogain =         kAutogainKnob
kBP       =         kHighKnee - ((kHighKnee - kLowKnee) * 0.5)
kFinal    =         kBP + abs(kBP)/kratio
kMakeUpGain =         ampdbfs(-kFinal)
          if kAutogain==1 then
          else
kMakeUpGain =         1
          endif
aC_L      *=        kMakeUpGain
aC_R      *=        kMakeUpGain
          outs      aC_L, aC_R
          clear     gaCompressorL, gaCompressorR
          endin
</CsInstruments>
<CsScore>
i "Input"      0 24
i "Compressor" 0 24
e
</CsScore>
</CsoundSynthesizer>
