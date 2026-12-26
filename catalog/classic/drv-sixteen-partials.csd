<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; drv-sixteen-partials.csd: Sixteen Partials to Set
; Fernandez Ortega. From The Csound Catalog: The External Drive: One Last Pass. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Initialize the global variables.
; FernÃÂ¡ndez Ortega PC 04
; instrument will be triggered by keyboard widget
          instr     04

; ;;;;;;;GENERADOR DE AUDIO
k1        init      1                   ; Switch
          if k1 == 0 then

          else

          endif
ipr1      =         1                   ; Partials 1 to 8: Partial 1, 0 to 20
ipr2      =         0                   ; Partials 1 to 8: Partial 2, 0 to 20
ipr3      =         0                   ; Partials 1 to 8: Partial 3, 0 to 20
ipr4      =         0                   ; Partials 1 to 8: Partial 4, 0 to 20
ipr5      =         0                   ; Partials 1 to 8: Partial 5, 0 to 20
ipr6      =         0                   ; Partials 1 to 8: Partial 6, 0 to 20
ipr7      =         0                   ; Partials 1 to 8: Partial 7, 0 to 20
ipr8      =         0                   ; Partials 1 to 8: Partial 8, 0 to 20
ipr9      =         0                   ; Partials 9 to 16: Partial 9, 0 to 20
ipr10     =         0                   ; Partials 9 to 16: Partial 10, 0 to 20
ipr11     =         0                   ; Partials 9 to 16: Partial 11, 0 to 20
ipr12     =         0                   ; Partials 9 to 16: Partial 12, 0 to 20
ipr13     =         0                   ; Partials 9 to 16: Partial 13, 0 to 20
ipr14     =         0                   ; Partials 9 to 16: Partial 14, 0 to 20
ipr15     =         0                   ; Partials 9 to 16: Partial 15, 0 to 20
ipr16     =         0                   ; Partials 9 to 16: Partial 16, 0 to 20
iamp1     =         1                   ; Partials 1 to 8: Volume 1, 0 to 1
iamp2     =         0                   ; Partials 1 to 8: Volume 2, 0 to 1
iamp3     =         0                   ; Partials 1 to 8: Volume 3, 0 to 1
iamp4     =         0                   ; Partials 1 to 8: Volume 4, 0 to 1
iamp5     =         0                   ; Partials 1 to 8: Volume 5, 0 to 1
iamp6     =         0                   ; Partials 1 to 8: Volume 6, 0 to 1
iamp7     =         0                   ; Partials 1 to 8: Volume 7, 0 to 1
iamp8     =         0                   ; Partials 1 to 8: Volume 8, 0 to 1
iamp9     =         0                   ; Partials 9 to 16: Volume 9, 0 to 1
iamp10    =         0                   ; Partials 9 to 16: Volume 10, 0 to 1
iamp11    =         0                   ; Partials 9 to 16: Volume 11, 0 to 1
iamp12    =         0                   ; Partials 9 to 16: Volume 12, 0 to 1
iamp13    =         0                   ; Partials 9 to 16: Volume 13, 0 to 1
iamp14    =         0                   ; Partials 9 to 16: Volume 14, 0 to 1
iamp15    =         0                   ; Partials 9 to 16: Volume 15, 0 to 1
iamp16    =         0                   ; Partials 9 to 16: Volume 16, 0 to 1

iTablaS   ftgen     1, 0, 16384, 10, 1  ; seno
iTablaP   ftgen     2, 0, 16, -2, ipr1, ipr2, ipr3, ipr4, ipr5, ipr6, ipr7, ipr8, ipr9, ipr10, ipr11, ipr12, ipr13, ipr14, ipr15, ipr16 ; lista de parciales
iTablaA   ftgen     3, 0, 16, -2, iamp1, iamp2, iamp3, iamp4, iamp5, iamp6, iamp7, iamp8, iamp9, iamp10, iamp11, \
                      iamp12, iamp13, iamp14, iamp15, iamp16 ; lista de amplitudes
; ;;;;; MAIN
kmaster   init      0.8                 ; Amplifier: Master, 0 to 1
kpan      init      0.5                 ; Amplifier: Pan, 0 to 1
; ;;;;;AFINADOR
kfi       init      0                   ; Tuner and pitch envelope: Fine, -1 to 1
kco       init      0                   ; Tuner and pitch envelope: Coarse, -12 to 12
kra       init      0                   ; Tuner and pitch envelope: Range, -2 to 2

kfine     pow       2, kfi / 12
kcoarse   pow       2, kco / 12
krange    pow       2, kra
; ;;;;;;AEG
kSwEG1    init      1                   ; Filter envelope: On
iA1       =         0.001               ; Filter envelope: Attack, 0.001 to 10
iD1       =         0.001               ; Filter envelope: Decay, 0.001 to 10
iS1       =         0.8                 ; Filter envelope: Sustain, 0 to 1
iR1       =         0.001               ; Filter envelope: Release, 0.001 to 10
kAEG      madsr     iA1, iD1, iS1, iR1

          if kSwEG1 == 0 then
kAEG      =         1
          endif

; ;;;;;;;;;FILTRO

kRES      init      0.5                 ; Filter: Resonance, 0 to 1
kCUTOFF   init      20000               ; Filter: Cutoff, 0 to 20000
kFsw      init      0                   ; Filter: On
iA3       =         0.001               ; Amplitude envelope: Attack, 0.001 to 10
iD3       =         0.001               ; Amplitude envelope: Decay, 0.001 to 10
iS3       =         0.8                 ; Amplitude envelope: Sustain, 0 to 1
iR3       =         0.001               ; Amplitude envelope: Release, 0.001 to 10
kSwEG3    init      0                   ; Amplitude envelope: On
kLsw3     chnget    "Lsw3"
kLrate3   init      0.2                 ; LFO to filter: Rate, 0 to 20
kLamount3 init      0.5                 ; LFO to filter: Amount, 0 to 1
iLWF3     =         1                   ; LFO to filter: Off, 0 to 1: off | on

          if kFsw == 0 then
kCUTOFF   =         20000
kRES      =         0
          endif

kFilterEG madsr     iA3, iD3, iS3, iR3

          if kSwEG3 == 0 then
kFilterEG =         1
          endif

kLFOFilter lfo       kLamount3, kLrate3, iLWF3 -1 ; -1
kLFOFilter =         (kLFOFilter + 1) * 0.5 ; interpolo -1..1 = 0

          if iLWF3 == 0 then
kLFOFilter =         1
          endif

; ;;;;;; LFO ==> Ampli. TREMOLOS
kLsw1     init      0                   ; LFO to amplitude: On
iLWF1     =         1                   ; LFO to amplitude: Wave, 1 to 6: Sine | Tri | Sqr 1 | Sqr 2 | Saw Up | Saw Dwn
kLrate1   init      0.2                 ; LFO to amplitude: Rate, 0 to 20
kLamount1 init      0.5                 ; LFO to amplitude: Amount, 0 to 1
          if iLWF1 == 3 then
iLWF1     =         4
          endif
kLFOA     lfo       kLamount1, kLrate1, iLWF1 -1
          if kLsw1 == 0 then
kLFOA     =         1
          endif

; ;;;;;; Pitch EG
kSwEG2    init      0                   ; Tuner and pitch envelope: On
iA2       =         0.001               ; Tuner and pitch envelope: Attack, 0.001 to 10
iD2       =         0.001               ; Tuner and pitch envelope: Decay, 0.001 to 10
iS2       =         0.8                 ; Tuner and pitch envelope: Sustain, 0 to 1
iR2       =         0.001               ; Tuner and pitch envelope: Release, 0.001 to 10
kmax2     init      2                   ; Tuner and pitch envelope: Maximum, 0 to 100
kmin2     init      1                   ; Tuner and pitch envelope: Minimum, 0 to 1
kmax2     =         4
kmin2     =         1

kPEG      madsr     iA2, iD2, iS2, iR2  ; va de 0 a 1
kPEG      =         kmax2  - ( kmax2 - kmin2 ) * ( 1 - kPEG ) ; interpolo
          if kSwEG2 == 0 then
kPEG      =         1
          endif
; ;;;LFO ==> Pitch  "SIRENAS"
kLsw2     init      0                   ; LFO to pitch: On
iLWF2     =         1                   ; LFO to pitch: Wave, 1 to 6: Sine | Tri | Sqr Bi | Sqr Uni | Saw Up | Saw Dwn
kLrate2   init      2.04                ; LFO to pitch: Rate, 0 to 20
kLamount2 init      1                   ; LFO to pitch: Amount, 0 to 1

kLFOP     lfo       kLamount2, kLrate2, iLWF2 -1 ; sale bipolar
kLFOP     =         4 - 1.5 * (1 - kLFOP) ; Interpolacion lineal
          if kLsw2 == 0 then
kLFOP     =         1
          endif
; ;;;;;;;;;;; Boton Conmutable
k1        init      0                   ; AFI
          if k1 == 0 then

          else

          endif

a1        adsynt2   (p5/127*0dbfs) * kAEG * kLFOA, cpsmidinn(p4) * kfine * kcoarse * krange * kPEG * kLFOP, 1, 2, 3, 16
asig      moogladder a1, kCUTOFF * kFilterEG * kLFOFilter, kRES
          outs      asig * kmaster * ( 1 - kpan), asig * kmaster * kpan
          endin
</CsInstruments>
<CsScore>
; causes Csound to run for about 7000 years...

; f 1 0 16384 10 1;seno
; f 2 0 4     -2  1 2 3 4 ; lista de parciales
; f 3 0 4     -2  1 .5 .3 .25 ; lista de amplitudes
i 4 0 14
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
</CsScore>
</CsoundSynthesizer>
