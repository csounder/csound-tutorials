<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; drv-additive-class-synth.csd: Additive Synthesizer with Filter
; Luis Rios. From The Csound Catalog: The External Drive: One Last Pass. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Initialize the global variables.
; Luis RÃÂ­os
; instrument will be triggered by keyboard widget

gif1      ftgen     1, 0, 16384, 10, 1 ; seno

          instr     3

; ;;;;;;;FILTRO

kRES      init      0.8    ; Filter: Resonance, 0 to 1
kCUTOFF   init      20000  ; Filter: Cutoff, 0 to 20000
kFsw3     init      0      ; Fsw 3

; ;;;;LFO -> A
kLsw1     init      0      ; LFO: LFO 1 on
iLWF1     =         1      ; LWF1
kLrate1   init      0.2    ; LFO: Rate, 0 to 20
kLamount1 init      0.5    ; LFO: Amount, 0 to 1

kLFOA     lfo       kLamount1, kLrate1, iLWF1 - 1

kLFOA     =         0+(1) * (kLFOA - - 1) / (2)
          if kLsw1 == 0 then
kLFOA     =         1
          endif

kLsw2     init      0      ; LFO: LFO 2 on
iLWF2     =         1      ; LWF2
kLrate2   init      0.2    ; LFO: Rate 2, 0 to 20
kLamount2 init      0.5    ; LFO: Amount 2, 0 to 1

kLFOP     lfo       kLamount2, kLrate2, iLWF2 - 1

kLFOP     =         1 + (3) * (kLFOP - - 1) / (2)
          if kLsw2 == 0 then
kLFOP     =         1
          endif

; ;;;;;;;;;; lfo filter
kLsw3     init      0      ; LFO: LFO 3 on
iLWF3     =         1      ; LWF3
kLrate3   init      0.2    ; LFO: Rate 3, 0 to 20
kLamount3 init      0.5    ; LFO: Amount 3, 0 to 1

kLFOFilter lfo       kLamount2, kLrate2, iLWF2 - 1

kLFOFilter =         0 + (1) * (kLFOP - - 1) / (2)
          if kLsw3 == 0 then
kLFOFilter =         1
          endif

k1        init      0      ; Button

          if k1 == 0 then

          else

          endif

; ;;;;;;;;;;;;TUNER - AFINADORES
kFINE     init      0      ; Fine, -1 to 1
kFINE     pow       2, kFINE/12

kCOARSE   init      0      ; Coarse, -12 to 12
kCOARSE   pow       2, kCOARSE/12

kRANGE    init      0      ; Range, -2 to 3
kRANGE    pow       2, kRANGE

; ;;;;;;PANEL AEG
iAtt1     =         0.001  ; Envelope: Attack 1, 0.001 to 3
iDecay1   =         0.001  ; Envelope: Decay 1, 0.001 to 3
iSus1     =         0.8    ; Envelope: Sustain 1, 0 to 1
iRel1     =         0.001  ; Envelope: Release 1, 0.001 to 3
kSwEG1    init      0      ; EG 1 on

; ;;;;;PANEL Pitch EG
iAtt2     =         0.001  ; Envelope: Attack 2, 0.001 to 3
iDecay2   =         0.001  ; Envelope: Decay 2, 0.001 to 3
iSus2     =         0.8    ; Envelope: Sustain 2, 0 to 1
iRel2     =         0.001  ; Envelope: Release 2, 0.001 to 3
kSwEG2    init      1      ; EG 2 on

; ;;;;;; PANEL FILTER EG3
iAtt3     =         0.001  ; Envelope: Attack 3, 0.001 to 3
iDecay3   =         0.001  ; Envelope: Decay 3, 0.001 to 3
iSus3     =         0.8    ; Envelope: Sustain 3, 0 to 1
iRel3     =         0.001  ; Envelope: Release 3, 0.001 to 3
kSwEG3    init      0      ; EG 3 on

; ;;;;;;;;;;;AEG

kAEG      madsr     iAtt1, iDecay1, iSus1, iRel1

          if kSwEG1 == 0 then
kAEG      madsr     .001, .001, 1, 0.001
          endif

; ;;;;;;PITCH EG

kPEG      madsr     iAtt2, iDecay2, iSus2, iRel2
kPEG      =         1 + 3 * kPEG
          if kSwEG2 == 0 then
kPEG      madsr     .001, .001, 1, 0.001
          endif

; ;;;;;;FILTER EG

kFilterEG madsr     iAtt3, iDecay3, iSus3, iRel3

          if kSwEG1 == 0 then
kFilterEG madsr     .001, .001, 1, 0.001
          endif

iPAR1     =         1      ; Partial numbers: 1, 0 to 100
iA1       =         1      ; Amplitudes: 1, 0 to 1
iPAR2     =         0      ; Partial numbers: 2, 0 to 100
iA2       =         0      ; Amplitudes: 2, 0 to 1
iPAR3     =         0      ; Partial numbers: 3, 0 to 100
iA3       =         0      ; Amplitudes: 3, 0 to 1
iPAR4     =         0      ; Partial numbers: 4, 0 to 100
iA4       =         0      ; Amplitudes: 4, 0 to 1
iPAR5     =         0      ; Partial numbers: 5, 0 to 100
iA5       =         0      ; Amplitudes: 5, 0 to 1
iPAR6     =         0      ; Partial numbers: 6, 0 to 100
iA6       =         0      ; Amplitudes: 6, 0 to 1
iPAR7     =         0      ; Partial numbers: 7, 0 to 100
iA7       =         0      ; Amplitudes: 7, 0 to 1
iPAR8     =         0      ; Partial numbers: 8, 0 to 100
iA8       =         0      ; Amplitudes: 8, 0 to 1
iPAR9     =         0      ; Partial numbers: 9, 0 to 100
iA9       =         0      ; Amplitudes: 9, 0 to 1
iPAR10    =         0      ; Partial numbers: 10, 0 to 100
iA10      =         0      ; Amplitudes: 10, 0 to 1
iPAR11    =         0      ; Partial numbers: 11, 0 to 100
iA11      =         0      ; Amplitudes: 11, 0 to 1
iPAR12    =         0      ; Partial numbers: 12, 0 to 100
iA12      =         0      ; Amplitudes: 12, 0 to 1
iPAR13    =         0      ; Partial numbers: 13, 0 to 100
iA13      =         0      ; Amplitudes: 13, 0 to 1
iPAR14    =         0      ; Partial numbers: 14, 0 to 100
iA14      =         0      ; Amplitudes: 14, 0 to 1
iPAR15    =         0      ; Partial numbers: 15, 0 to 100
iA15      =         0      ; Amplitudes: 15, 0 to 1
iPAR16    =         0      ; Partial numbers: 16, 0 to 100
iA16      =         0      ; Amplitudes: 16, 0 to 1
iParc     ftgen     2, 0, 16, -2, iPAR1, iPAR2, iPAR3, iPAR4, iPAR5, iPAR6, iPAR7, iPAR8, iPAR9, iPAR10, iPAR11, \
                      iPAR12, iPAR13, iPAR14, iPAR15, iPAR16, 0 ; Lista de Parciales
iAmp      ftgen     3, 0, 16, -2, iA1, iA2, iA3, iA4, iA5, iA6, iA7, iA8, iA9, iA10, iA11, iA12, iA13, iA14, iA15, iA16, 0 ; Lista de Amplitudes

; ;;;;;;;;;;;;MASTER
kVol      init      0.8    ; Volume, 0 to 1
kPan      init      0.5    ; Pan, 0 to 1

a1        adsynt2   (p5/127*0dbfs) * kLFOA *kAEG * kVol, cpsmidinn(p4)*kFINE*kCOARSE*kRANGE * kLFOP *kPEG, gif1, iParc, iAmp, 16 ; Aditiva c tabla

; ;;;FILTRO

          if kFsw3 == 0 then
kCUTOFF   =         20000
kRES      =         0
          endif

aOut      moogvcf2  a1, kCUTOFF * kFilterEG * kLFOFilter, kRES

          outs      (aOut * (1-kPan))*.76, (aOut *kPan)*.76
          endin
</CsInstruments>
<CsScore>
; causes Csound to run for about 7000 years...

; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 3 0   0.66 48 100
i 3 0.6 0.66 55 80
i 3 1.2 0.66 60 90
i 3 1.8 0.66 63 85
i 3 2.4 0.66 67 95
i 3 3   0.66 72 110
i 3 3.6 0.66 70 90
i 3 4.2 1.32 67 80
i 3 5.4 3    48 85
i 3 5.4 3    60 85
i 3 5.4 3    63 85
i 3 5.4 3    67 85
e
</CsScore>
</CsoundSynthesizer>
