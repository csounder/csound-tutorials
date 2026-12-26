<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; drv-wavetable-class-synth.csd: Wavetable Synthesizer of a Class
; Vargas. From The Csound Catalog: The External Drive: One Last Pass. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Initialize the global variables.

; instrument will be triggered by keyboard widget
          instr     15

iwf       =         1                   ; Oscillator wave, 1 to 17: Sine | Saw 5x | Square 5x | EP1 DeFuria | EP1 GEN9 | EP2 DeFuria | Vib DeFuria | Timpani DeFuria | TingShaw Sethares | ChacoRock Sethares | BellTone Risset | Saw Asc | Saw Dsc | Tri1 | Tri2 | Square Line | Pulse 25

; ;;;;;;;;;;;; MAIN

kPan      init      0.5                 ; Amplitude: Pan, 0 to 1
kMas      init      0.8                 ; Amplitude: Master, 0 to 1

; ;;;;;;;;;;;; AFINADOR

kFINE     init      0                   ; Tuner: Fine, -1 to 1
kCOARSE   init      0                   ; Tuner: Coarse, -12 to 12
kRANGE    init      0                   ; Tuner: Range, -2 to 2
kCOARSE1  pow       2, kCOARSE / 12
kFINE1    pow       2, kFINE / 12
kRANGE1   pow       2, kRANGE

; ;;;;;;;;;;;;; AEG

kSwEG1    init      0                   ; EG 1 on
iA1       =         0.001               ; Amplitude envelope: Attack, 0.001 to 10
iD1       =         0.001               ; Amplitude envelope: Decay, 0.001 to 10
iS1       =         0.8                 ; Amplitude envelope: Sustain, 0 to 1
iR1       =         0.001               ; Amplitude envelope: Release, 0.001 to 10
kAEG      madsr     iA1, iD1, iS1, iR1

          if kSwEG1 == 0 then
kAEG      =         1
          endif

; ;;;;;;;;;;;; LFO TO FILTRO

kRES      init      0.5                 ; Filter: Resonance, 0 to 1
kCUTOFF   init      20000               ; Filter: Cutoff, 0 to 20000
kFsw      init      0                   ; Filter on
iA3       =         0                   ; Filter envelope: Attack, 0.001 to 10
iD3       =         0.001               ; Filter envelope: Decay, 0.001 to 10
iS3       =         0.8                 ; Filter envelope: Sustain, 0 to 1
iR3       =         0.001               ; Filter envelope: Release, 0.001 to 10
kSwEG3    init      0                   ; EG 3 on
kLsw3     init      0                   ; LFO 3 on
kLrate3   init      0.2                 ; LFO to filter: Rate, 0 to 20
kLamount3 init      0.5                 ; LFO to filter: Amount, 0 to 1
iLWF3     =         1                   ; LFO to filter: Wave, 1 to 6: Sine | Tri | Sqr Bi | Sqr Uni | Saw Up | Saw Down

          if kFsw == 0 then
kCUTOFF   =         20000
kRES      =         0
          endif

kFilterEG madsr     iA3, iD3, iS3, iR3

          if kSwEG3 == 0 then
kFilterEG =         1
          endif

kLFOFilter lfo       kLamount3, kLrate3, iLWF3 - 1
kLFOFilter =         (kLFOFilter + 1) * .5 ; interpolo

          if kLsw3 == 0 then
kLFOFilter =         1
          endif

; ;;;;;;;;; LFO => Amplificador - TREMOLOS

kLsw1     init      0                   ; LFO to amplitude: On
iLWF1     =         1                   ; LFO to amplitude: Wave, 1 to 6: Sine | Tri | Sqr 1 | Sqr 2 | Saw Up | Saw Down
kLrate1   init      0.2                 ; LFO to amplitude: Rate, 0 to 20
kLamount1 init      0.5                 ; LFO to amplitude: Amount, 0 to 1

          if iLWF1 == 3 then
iLWF1     =         4
          endif

kLFOA     lfo       kLamount1, kLrate1, iLWF1 -1

          if kLsw1 == 0 then
kLFOA     =         1
          endif

; ;;;;;;;;;; Pitch EG

kSWEG2    init      0                   ; Pitch envelope: On
iA2       =         0.001               ; Pitch envelope: Attack, 0.001 to 10
iD2       =         0.001               ; Pitch envelope: Decay, 0.001 to 10
iS2       =         1                   ; Pitch envelope: Sustain, 0 to 1
iR2       =         0.001               ; Pitch envelope: Release, 0.001 to 10

kmax2     chnget    "max2"
kmin2     chnget    "min2"
kmax2     =         8
kmin2     =         1

kPEG      madsr     iA2, iD2, iS2, iR2  ; va de 0 a 1
kPEG      =         kmax2  - (kmax2  - kmin2) * (1 - kPEG) ; interpolo a min max

          if kSWEG2 == 0 then
kPEG      =         1

          endif

; ;;;;;;;LFO ==> Pitch "SIRENAS"

kLsw2     init      0                   ; LFO to pitch: On
iLWF2     =         1                   ; LFO to pitch: Wave, 1 to 6: Sine | Tri | Sqr Bi | Sqr Uni | Saw Up | Saw Down
kLrate2   init      0.2                 ; LFO to pitch: Rate, 0 to 20
kLamount2 init      0.5                 ; LFO to pitch: Amount, 0 to 1

kLFOP     lfo       kLamount2, kLrate2, iLWF2 - 1 ; sale bipolar
kLFOP     =         4 - 1.5 * ( 1 - kLFOP) ; interpolacion lineal

          if kLsw2 == 0 then
kLFOP     =         1
          endif

a1        oscili    (p5/127*0dbfs) * kAEG * kLFOA, cpsmidinn(p4) * kCOARSE1 * kFINE1 * kRANGE1 * kPEG * kLFOP, iwf

asig      moogladder a1, kCUTOFF * kFilterEG * kLFOFilter, kRES
          outs      (asig * kMas * (1 - kPan))*.85, (asig  * kMas * kPan)*.85
          endin
</CsInstruments>
<CsScore>
; causes Csound to run for about 7000 years...

f 1 0 16384 10 1  ; Sine
f 2 0 16384 10 1 .5 .33 .25 .24  ; Saw 5x
f 3 0 16384 10 1 0 .33 0 .24 0 .14 0 .11  ; Square 5x
f 4 0 16384 10 1 0 0 0 0 0 0 0 0 0 0 0 .2  ; EP1 DeFuria
f 5 0 16384 9 1 1 0 13 .2 0  ; EP1 GEN9
f 6 0 16384 9 1 1 0 6.25 .2 0 17.4 .1 0  ; EP2 DeFuria
f 7 0 16384 9 1 1 0 2.7 .5 0 6.75 .2 0  ; Vib DeFuria
f 8 0 16384 9 1 1 0 1.42 .8 0 1.53 .4 0 1.77 .2 0 1.94 .1 0  ; Timpani DeFuria
f 9 0 16384 9 1 1 0 2.02 .5 0 2.35 1 0 3.35 0.6 0 4.27 .5 0  ; TingShaw Sethares
f 10 0 16384 9 1 .2 0 1.51 .9 0 1.6 .9 0 3.01 1 0 3.75 .5 0 5.67 .5 0  ; ChacoRock Sethares
f 11 0 16384 9 .92 .51 0 1.19 .37 0 1.71 .65 0 2.74 .33 0 3.76 0.68 0 4.07 0.34 0  ; BellTone Risset
f 12 0 16384 7 -1 16384 1  ; Saw Asc
f 13 0 16384 7 1 16384 -1  ; Saw Dsc
f 14 0 16384 7 -1 8192 1 8192 -1  ; Tri1
f 15 0 16384 7 0 4096 1 8192 -1 4096 0  ; Tri2
f 16 0 16384 7 1 8192 1 0 -1 8192 -1  ; Square Line
f 17 0 16384 7 1 4096 1 0 -1 12288 -1  ; Pulse 25
; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 15 0   0.66 48 100
i 15 0.6 0.66 55 80
i 15 1.2 0.66 60 90
i 15 1.8 0.66 63 85
i 15 2.4 0.66 67 95
i 15 3   0.66 72 110
i 15 3.6 0.66 70 90
i 15 4.2 1.32 67 80
i 15 5.4 3    48 85
i 15 5.4 3    60 85
i 15 5.4 3    63 85
i 15 5.4 3    67 85
e
</CsScore>
</CsoundSynthesizer>
