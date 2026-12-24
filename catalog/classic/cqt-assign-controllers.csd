<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cqt-assign-controllers.csd: Assign Any Controller
; Joachim Heintz. From The Csound Catalog: CsoundQt Examples. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

gaOut     init      0.0

          instr     100        ; MIDI CONTROLLER RECEIVE INSTRUMENT
; Get information for MIDI Channel and Controller Numbers from the Widget Panel
kMidiChn_slider init      1    ; midichn_slider, -1e+12 to 1e+12
kCtrlNo_filt_freq init      1  ; ctrl filt_freq, -1e+12 to 1e+12
kCtrlNo_DelTime init      2    ; ctrl _time_delay, -1e+12 to 1e+12
kCtrlNo_Feedback init      3   ; ctrl _feedb_delay, -1e+12 to 1e+12
kCtrlNo_d_w_delay init      4  ; ctrl _d_w_delay, -1e+12 to 1e+12
kCtrlNo_d_w_reverb init      6 ; ctrl _d_w_reverb, -1e+12 to 1e+12
; Receive Values from the MIDI Sliders as global k-Variables
midivalues:                    ; begin of a possible reinit section
gkFilterCC1 init      2505     ; controller i(kCtrlNo_filt_freq), 10 to 5000
gkDelTime init      0.525      ; controller i(kCtrlNo_DelTime), 0.05 to 1
gkFeedback init      0.525     ; controller i(kCtrlNo_Feedback), 0.05 to 1
gkDryWetDelay init      0.5    ; controller i(kCtrlNo_d_w_delay), 0 to 1
gkDryWetReverb init      0.5   ; controller i(kCtrlNo_d_w_reverb), 0 to 1
          rireturn             ; end of a possible reinit section

; Reinit the label "midivalues" only, when a MIDI Channel or any of the CC Number assignments  have changed
kchanged  changed   kMidiChn_slider, kCtrlNo_filt_freq, kCtrlNo_DelTime, kCtrlNo_Feedback, kCtrlNo_d_w_delay, kCtrlNo_d_w_reverb
          if kchanged == 1 then
          reinit    midivalues
          endif
; Send the MIDI-Values to the Widget Panel

          endin

          instr     101        ; Sawthooth Oscillator triggered with notes on MIDI CH: 1
icps      =         cpsmidinn(p4)
iamp      =         p5/127
kFfreq    port      gkFilterCC1, 0.05
aSrc      oscili    iamp, icps, 1
aFiltered moogvcf   aSrc, kFfreq, 0.1
aEnv      madsr     0.01, 0.1, 0.9, 0.01
gaOut     =         gaOut + aFiltered*aEnv
          endin

          instr     102        ; Global Feedback Delay and Reverb
; DELAY Section
kDelTime  port      gkDelTime, 0.05
aDelTime  =         a(kDelTime)
aDelay    delayr    1
aWet      deltapi   aDelTime
          delayw    gaOut+(aWet*gkFeedback)
gaOut     =         (1-gkDryWetDelay) * gaOut + (gkDryWetDelay * aWet)

; REVERB Section
kroomsize init      0.4
khfdamp   init      0.8
aWetL, aWetR freeverb  gaOut, gaOut, kroomsize, khfdamp
aOutL     =         (1-gkDryWetReverb) * gaOut + (gkDryWetReverb * aWetL)
aOutR     =         (1-gkDryWetReverb) * gaOut + (gkDryWetReverb * aWetR)
          outs      aOutL, aOutR
gaOut     =         0.0
          endin
</CsInstruments>
<CsScore>
f 1 0 256 7 0 128 1 0 -1 128 0
i 100 0 14  ; the MIDI CCs will be received for one hour
i 102 0 14  ; feedback-delay and reverb run for one hour

; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 101 0   0.66 48 100
i 101 0.6 0.66 55 80
i 101 1.2 0.66 60 90
i 101 1.8 0.66 63 85
i 101 2.4 0.66 67 95
i 101 3   0.66 72 110
i 101 3.6 0.66 70 90
i 101 4.2 1.32 67 80
i 101 5.4 3    48 85
i 101 5.4 3    60 85
i 101 5.4 3    63 85
i 101 5.4 3    67 85
</CsScore>
</CsoundSynthesizer>
