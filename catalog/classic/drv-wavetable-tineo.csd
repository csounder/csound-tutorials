<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; drv-wavetable-tineo.csd: Wavetable Synthesizer, Final Project
; Jose Tineo. From The Csound Catalog: The External Drive: One Last Pass. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Initialize the global variables.
; Jose Tineo
; instrument will be triggered by keyboard widget

          instr     4

; Filter
kRES      init      0.74   ; Filter: Resonance, 0 to 1
kCUTOFF   init      20000  ; Filter: Cutoff, 0 to 20000
kFsw3     init      0      ; Fsw 3
          if kFsw3 == 0 then
kCUTOFF   =         20000
kRES      =         0
          endif

; PANEL AEG
iAtt1     =         0.001  ; Envelope: Attack 1, 0.001 to 3
iDecay1   =         0.001  ; Envelope: Decay 1, 0.001 to 3
iSus1     =         0.8    ; Envelope: Sustain 1, 0.001 to 3
iRel1     =         0.001  ; Envelope: Release 1, 0.001 to 3
kSwEG1    init      0      ; EG 1 on
kAEG      madsr     iAtt1, iDecay1, iSus1, iRel1
          if kSwEG1 == 0 then
kAEG      madsr     .001, .001, 1, .001
          endif
; Panel Pitch Eg

iAtt2     =         0.001  ; Envelope: Attack 2, 0.001 to 3
iDecay2   =         0.001  ; Envelope: Decay 2, 0.001 to 3
iSus2     =         0.8    ; Envelope: Sustain 2, 0.001 to 3
iRel2     =         0.001  ; Envelope: Release 2, 0.001 to 3
kSwEG2    init      0      ; EG 2 on
kPEG      madsr     iAtt2, iDecay2, iSus2, iRel2
kPEG      =         1 +  3  *  kPEG
          if kSwEG2 == 0 then
kPAEG     madsr     .001, .001, 1, .001
          endif

; FILTER AEG    (EG3)
iAtt3     =         0.001  ; Envelope: Attack 3, 0.001 to 3
iDecay3   =         0.001  ; Envelope: Decay 3, 0.001 to 3
iSus3     =         0.8    ; Envelope: Sustain 3, 0.001 to 3
iRel3     =         0.001  ; Envelope: Release 3, 0.001 to 3
kSwEG3    init      0      ; EG 3 on
kFILTEREG madsr     iAtt3, iDecay3, iSus3, iRel3
          if kSwEG3 == 0 then
kFILTEREG madsr     .001, .001, 1, .001
          endif

; MASTER
kVol      init      0.8    ; Volume, 0 to 1
kPan      init      0.5    ; Pan, 0 to 1

; AFINADORES
kWF       init      1      ; Oscillator wave
kFINE     init      0      ; Fine, -1 to 1
kFINE     pow       2, kFINE/12
kCOARSE   init      0      ; Coarse, -12 to 12
kCOARSE   pow       2, kCOARSE/12
kRANGE    init      0      ; Range, -2 to 3
kRANGE    pow       2, kRANGE

; LFOA
kLsw1     init      0      ; LFO: LFO 1 on
iLWF1     =         1      ; LWF1
kLrate1   init      0.2    ; LFO: Rate, 0 to 20
kLamount1 init      0.452  ; LFO: Amount, 0 to 1
kLFOA     lfo       kLamount1, kLrate1, iLWF1 - 1
kLFOA     =         0 + (1) * ( kLFOA - - 1 ) / (2)
          if kLsw1 == 0 then
kLFOA     =         1
          endif

; LFOP
kLsw2     init      0      ; LFO: LFO 2 on
iLWF2     =         1      ; LWF2
kLrate2   init      0.2    ; LFO: Rate 2, 0 to 20
kLamount2 init      0.452  ; LFO: Amount 2, 0 to 1
kLFOP     lfo       kLamount2, kLrate2, iLWF2 - 1
kLFOP     =         1 + (3) *  (kLFOP - - 1 ) / (2)
          if kLsw2 == 0 then
kLFOP     =         1
          endif

; LFOFILTER
kLsw3     chnget    "Lsw3 "
iLWF3     =         1      ; LWF3
kLrate3   init      0.2    ; LFO: Rate 3, 0 to 20
kLamount3 init      0.452  ; LFO: Amount 3, 0 to 1
kLFOFILTER lfo       kLamount3, kLrate3, iLWF3 - 1
kLFOFILTER =         0 + (1) *  (kLFOFILTER - - 1 ) / (2)
          if kLsw3 == 0 then
kLFOFILTER =         1
          endif

a1        oscilikt  (p5/127*0dbfs)*kLFOA*kAEG * kVol, cpsmidinn(p4)*kLFOP*kPEG*kFINE*kCOARSE*kRANGE, kWF

aout      moogvcf2  a1, kCUTOFF * kFILTEREG * kLFOFILTER, kRES

          outs      (aout * (1-kPan))*.83, (aout  *kPan)*.83
          endin
</CsInstruments>
<CsScore>
; causes Csound to run for about 7000 years...

f 1 0 16384 10 1  ; Seno
f 2 0 16384 10 1 .5 .33 .25 .2 .17  ; Sawtooth Rampa 5x
f 3 0 16384 10 1 0 .33 0 .2 0 .14 0 .11  ; sqr 5x
f 4 0 16384 10 1 0 0 0 0 0 0 0 0 0 0 0 .2  ; EP 1 Steve Da Furia
f 5 0 16384 9 1 1 0 13 .2 0  ; EP1 Da Furia2
f 6 0 16384 9 1 1 0 6.25 .2 0 17.4 .1 0  ; EP2 Da Furia
f 7 0 16384 9 1 1 0 2.7 .5 0 6.75 .2 0  ; Vibrafono Da Furia
f 8 0 16384 9 1 1 0 1.42 0.8 0 1.53 0.4 0 1.77 0.2 0 1.94 0.1 0  ; Timpani_DeFuria
f 9 0 16384 9 1 1 0 2.02 0.5 0 2.35 1 0 3.35 0.6 0 4.27 0.5 0  ; TingShaw_Sethares
f 10 0 16384 9 1 0.2 0 1.51 0.9 0 1.6 0.9 0 3.01 1 0 3.75 0.5 0 5.67 0.5 0  ; ChacoRock_Sethares
f 11 0 16384 9 0.92 0.51 0 1.19 0.37 0 1.71 0.65 0 2.74 0.33 0 3.76 0.68 0 4.07 0.34 0  ; BellTone_Risset
f 12 0 16384 7 -1 16384 1  ; Saw_Asc
f 13 0 16384 7 1 16384 -1  ; Saw_Dsc
f 14 0 16384 7 -1 8192 1 8192 - 1  ; Tri_1
f 15 0 16384 7 0 4096 1 8192 - 1 4096 0  ; Tri_2
f 16 0 16384 7 1 8192 1 0 -1 8192 -1  ; Square_Line
f 17 0 16384 7 1 4096 1 0 -1 12288 -1  ; Pulse_25
; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 4 0   0.66 48 100
i 4 0.6 0.66 55 80
i 4 1.2 0.66 60 90
i 4 1.8 0.66 63 85
i 4 2.4 0.66 67 95
i 4 3   0.66 72 110
i 4 3.6 0.66 70 90
i 4 4.2 1.32 67 80
i 4 5.4 3    48 85
i 4 5.4 3    60 85
i 4 5.4 3    63 85
i 4 5.4 3    67 85
e
</CsScore>
</CsoundSynthesizer>
