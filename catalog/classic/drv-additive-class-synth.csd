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

kRES      init      0.8    ; RES, 0 to 1
kCUTOFF   init      20000  ; CUTOFF, 0 to 20000
kFsw3     init      0      ; Fsw3

; ;;;;LFO -> A
kLsw1     init      0      ; Lsw1
iLWF1     =         1      ; LWF1
kLrate1   init      0.2    ; Lrate1, 0 to 20
kLamount1 init      0.5    ; Lamount1, 0 to 1

kLFOA     lfo       kLamount1, kLrate1, iLWF1 - 1

kLFOA     =         0+(1) * (kLFOA - - 1) / (2)
          if kLsw1 == 0 then
kLFOA     =         1
          endif

kLsw2     init      0      ; Lsw2
iLWF2     =         1      ; LWF2
kLrate2   init      0.2    ; Lrate2, 0 to 20
kLamount2 init      0.5    ; Lamount2, 0 to 1

kLFOP     lfo       kLamount2, kLrate2, iLWF2 - 1

kLFOP     =         1 + (3) * (kLFOP - - 1) / (2)
          if kLsw2 == 0 then
kLFOP     =         1
          endif

; ;;;;;;;;;; lfo filter
kLsw3     init      0      ; Lsw3
iLWF3     =         1      ; LWF3
kLrate3   init      0.2    ; Lrate3, 0 to 20
kLamount3 init      0.5    ; Lamount3, 0 to 1

kLFOFilter lfo       kLamount2, kLrate2, iLWF2 - 1

kLFOFilter =         0 + (1) * (kLFOP - - 1) / (2)
          if kLsw3 == 0 then
kLFOFilter =         1
          endif

k1        init      0      ; boton

          if k1 == 0 then

          else

          endif

; ;;;;;;;;;;;;TUNER - AFINADORES
kFINE     init      0      ; FINE, -1 to 1
kFINE     pow       2, kFINE/12

kCOARSE   init      0      ; COARSE, -12 to 12
kCOARSE   pow       2, kCOARSE/12

kRANGE    init      0      ; RANGE, -2 to 3
kRANGE    pow       2, kRANGE

; ;;;;;;PANEL AEG
iAtt1     =         0.001  ; ATT1, 0.001 to 3
iDecay1   =         0.001  ; DEC1, 0.001 to 3
iSus1     =         0.8    ; SUS1, 0 to 1
iRel1     =         0.001  ; REL1, 0.001 to 3
kSwEG1    init      0      ; SwEG1

; ;;;;;PANEL Pitch EG
iAtt2     =         0.001  ; ATT2, 0.001 to 3
iDecay2   =         0.001  ; DEC2, 0.001 to 3
iSus2     =         0.8    ; SUS2, 0 to 1
iRel2     =         0.001  ; REL2, 0.001 to 3
kSwEG2    init      1      ; SwEG2

; ;;;;;; PANEL FILTER EG3
iAtt3     =         0.001  ; ATT3, 0.001 to 3
iDecay3   =         0.001  ; DEC3, 0.001 to 3
iSus3     =         0.8    ; SUS3, 0 to 1
iRel3     =         0.001  ; REL3, 0.001 to 3
kSwEG3    init      0      ; SwEG3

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

iPAR1     =         1      ; PAR1, 0 to 100
iA1       =         1      ; A1, 0 to 1
iPAR2     =         0      ; PAR2, 0 to 100
iA2       =         0      ; A2, 0 to 1
iPAR3     =         0      ; PAR3, 0 to 100
iA3       =         0      ; A3, 0 to 1
iPAR4     =         0      ; PAR4, 0 to 100
iA4       =         0      ; A4, 0 to 1
iPAR5     =         0      ; PAR5, 0 to 100
iA5       =         0      ; A5, 0 to 1
iPAR6     =         0      ; PAR6, 0 to 100
iA6       =         0      ; A6, 0 to 1
iPAR7     =         0      ; PAR7, 0 to 100
iA7       =         0      ; A7, 0 to 1
iPAR8     =         0      ; PAR8, 0 to 100
iA8       =         0      ; A8, 0 to 1
iPAR9     =         0      ; PAR9, 0 to 100
iA9       =         0      ; A9, 0 to 1
iPAR10    =         0      ; PAR10, 0 to 100
iA10      =         0      ; A10, 0 to 1
iPAR11    =         0      ; PAR11, 0 to 100
iA11      =         0      ; A11, 0 to 1
iPAR12    =         0      ; PAR12, 0 to 100
iA12      =         0      ; A12, 0 to 1
iPAR13    =         0      ; PAR13, 0 to 100
iA13      =         0      ; A13, 0 to 1
iPAR14    =         0      ; PAR14, 0 to 100
iA14      =         0      ; A14, 0 to 1
iPAR15    =         0      ; PAR15, 0 to 100
iA15      =         0      ; A15, 0 to 1
iPAR16    =         0      ; PAR16, 0 to 100
iA16      =         0      ; A16, 0 to 1
iParc     ftgen     2, 0, 16, -2, iPAR1, iPAR2, iPAR3, iPAR4, iPAR5, iPAR6, iPAR7, iPAR8, iPAR9, iPAR10, iPAR11, \
                      iPAR12, iPAR13, iPAR14, iPAR15, iPAR16, 0 ; Lista de Parciales
iAmp      ftgen     3, 0, 16, -2, iA1, iA2, iA3, iA4, iA5, iA6, iA7, iA8, iA9, iA10, iA11, iA12, iA13, iA14, iA15, iA16, 0 ; Lista de Amplitudes

; ;;;;;;;;;;;;MASTER
kVol      init      0.8    ; VOL, 0 to 1
kPan      init      0.5    ; PAN, 0 to 1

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
