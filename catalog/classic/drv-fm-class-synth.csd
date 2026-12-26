<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; drv-fm-class-synth.csd: FM Synthesizer of a Class
; Felipe Guevara Laura. From The Csound Catalog: The External Drive: One Last Pass. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Initialize the global variables.
; Felipe Guevara Laura
; instrument will be triggered by keyboard widget
          instr     1

; ;;;;;;;; AEG

kC        init      1      ; Simple FM: Carrier, 0 to 10
kM        init      1      ; Simple FM: Modulator, 0 to 10
kI        init      1      ; Simple FM: Index, 0 to 50
iA1       =         0.001  ; Amplitude envelope: Attack, 0.001 to 10
iD1       =         0.001  ; Amplitude envelope: Decay, 0.001 to 10
iS1       =         0.8    ; Amplitude envelope: Sustain, 0 to 1
iR1       =         0.001  ; Amplitude envelope: Release, 0.001 to 10
kAEG      madsr     iA1, iD1, iS1, iR1

; ;;;;;;;; LFO To A

kamount1  init      0      ; LFO to amplitude envelope: Amount, 0 to 1
krate1    init      0      ; LFO to amplitude envelope: Rate, 0 to 20
iwf1      =         1      ; LFO to amplitude envelope: Wave, 1 to 6: Sine | Triangle | Square Bi | Square Uni | Saw Up | Saw Down
ksw1      init      0      ; LFO to amplitude envelope: On
          if ksw1 == 0 then
kLFOA     =         1
          else
kLFOA     lfo       1, krate1, iwf1 - 1
kLFOA     =         1 - (kamount1 - kLFOA) * .5 * kamount1
          endif

; ;;;;;;; Master

kvol      init      0.8    ; Master: Master, 0 to 1
kpan      init      0.5    ; Master: Pan, 0 to 1

; ;;;;;;; Tuner

kfine     init      0      ; Tuner: Fine, -1 to 1
kcoarse   init      0      ; Tuner: Coarse, -12 to 12
krange    init      0      ; Tuner: Range, -2 to 3
kfine     pow       2, kfine/12
kcoarse   pow       2, kcoarse/12
krange    pow       2, krange

; ;;;;;;; Pitch EG

iA2       =         0.001  ; Pitch envelope: Attack, 0.001 to 10
iD2       =         0.001  ; Pitch envelope: Decay, 0.001 to 10
iS2       =         0.8    ; Pitch envelope: Sustain, 0 to 1
iR2       =         0.001  ; Pitch envelope: Release, 0.001 to 10
kmax2     init      2      ; Pitch envelope: Maximum, 0.5 to 4
kmin2     init      1      ; Pitch envelope: Minimum, 0.5 to 4
kSwEG2    init      0      ; Pitch envelope: On

kPEG      madsr     iA2, iD2, iS2, iR2
kPEG      =         kmax2 - (kmax2 - kmin2) * (1-kPEG) * .5
          if kSwEG2 == 0 then
kPEG      =         1
          endif

; ;;;;;;;;; LFO To Pitch EG

kamount2  init      0      ; LFO to pitch: Amount, 0 to 1
krate2    init      0      ; LFO to pitch: Rate, 0 to 20
kmin2     init      0      ; LFO to pitch: Minimum, 0 to 4
kmax2     init      2      ; LFO to pitch: Maximum, 0 to 4
iwf2      =         1      ; LFO to pitch: Wave, 1 to 6: Sine | Triangle | Square Bi | Square Uni | Saw Up | Saw Down
ksw2      init      0      ; LFO to pitch: On
          if ksw2 == 0 then
kLFOP     =         1
          else
kLFOP     lfo       1, krate2, iwf2 - 1
kLFOP     =         kmax2 - (kmax2 - kmin2) * (kamount2 - kLFOP) * .5 * kamount2
          endif

; ;;;;;;;; Filter EG

kcuto     init      20000  ; Filter: Cutoff, 20 to 20000
kres      init      1      ; Filter: Resonance, 0 to 1
kFsw      init      0      ; Filter: On

iA3       =         0.001  ; Filter amplitude envelope: Attack, 0.001 to 1
iD3       =         0.001  ; Filter amplitude envelope: Decay, 0.001 to 1
iS3       =         0.8    ; Filter amplitude envelope: Sustain, 0 to 1
iR3       =         0.001  ; Filter amplitude envelope: Release, 0.001 to 1
kSwEG3    init      0      ; Filter amplitude envelope: On
kFilterEG madsr     iA3, iD3, iS3, iR3
          if kSwEG3 == 0 then
kFilterEG =         1
          endif

; ;;;;;;;;; LFO To Filter

kamount3  init      0      ; LFO to filter: Amount, 0 to 1
krate3    init      0      ; LFO to filter: Rate, 0 to 20
iwf3      =         1      ; LFO to filter: Wave, 1 to 6: Sine | Triangle | Square Bi | Square Uni | Saw Up | Saw Down
ksw3      init      0      ; LFO to filter: On
          if ksw3 == 0 then
kLFOFilter =         1
          else
kLFOFilter lfo       1, krate3, iwf3 - 1
kLFOFilter =         1 - (kamount3 - kLFOFilter) * .5 * kamount3
          endif

a1        foscili   (p5/127*0dbfs) * kAEG * kLFOA, cpsmidinn(p4) * kfine * kcoarse * krange * kPEG * kLFOP, kC, kM, kI

; ;; mÃÂ³dulo de filtro

          if kFsw == 0 then
a2        =         a1
          else
a2        moogladder a1, kcuto * kFilterEG * kLFOFilter, kres
          endif

          outs      a2 * kvol * (1 - kpan), a2 * kvol * kpan
          endin
</CsInstruments>
<CsScore>
; causes Csound to run for about 7000 years...

; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.66 48 100
i 1 0.6 0.66 55 80
i 1 1.2 0.66 60 90
i 1 1.8 0.66 63 85
i 1 2.4 0.66 67 95
i 1 3   0.66 72 110
i 1 3.6 0.66 70 90
i 1 4.2 1.32 67 80
i 1 5.4 3    48 85
i 1 5.4 3    60 85
i 1 5.4 3    63 85
i 1 5.4 3    67 85
e
</CsScore>
</CsoundSynthesizer>
