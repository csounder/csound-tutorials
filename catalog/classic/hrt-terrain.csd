<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; hrt-terrain.csd: Wave Terrain
; Iain McCurdy. From The Csound Catalog: Dr.B's Models: Triggers, Toggles and Tools. Classic style.

sr        =         44100
ksmps     =         16
nchnls    =         2
0dbfs     =         1

garvbL    init      0                     ; INITIALIZE GLOBAL AUDIO REVERB SEND SIGNALS
garvbR    init      0                     ; INITIALIZE GLOBAL AUDIO REVERB SEND SIGNALS

giKybdScaling ftgen     0, 0, 128, 5, 1, 32, 1, 96, 0.4 ; KEYBOARD SCALING WHICH WILL BE USED TO PREVENT EXCESSIVE SHRILLNESS IN THE UPPER REGISTER FOR MIDI TRIGGERED NOTES
giExp1    ftgen     0, 0, 129, -25, 0, 1.0, 128, 8000.0 ; TABLE FOR EXP SLIDER

          instr     10                    ; GUI
ktrig     metro     10
          if (ktrig == 1) then
; SLIDERS
kfreq     init      0.666606              ; Frequency, 0 to 1
gkfreq    tablei    kfreq, giExp1, 1

gkcx      init      0.2                   ; X center, 0 to 1
gkcy      init      0.7                   ; Y center, 0 to 1
gkrx      init      0.3                   ; X radius, 0 to 5
gkry      init      0.3                   ; Y radius, 0 to 5
gkamp     init      0.4                   ; Amplitude, 0 to 1
gkAtt     init      1.2                   ; Attack time, 0.01 to 10
gkRel     init      5                     ; Release, 0.01 to 10
gkRvbSnd  init      0.5                   ; Reverb amount, 0 to 1
gkJitX    init      0.05                  ; X radius jitter amount, 0 to 0.5
gkJitY    init      0.05                  ; Y radius jitter amount, 0 to 0.5
; X Wave
gk1_1     init      1                     ; 1_1, 0 to 1
gk1_2     init      0                     ; 1_2, 0 to 1
gk1_3     init      0.33                  ; 1_3, 0 to 1
gk1_4     init      0                     ; 1_4, 0 to 1
gk1_5     init      0.2                   ; 1_5, 0 to 1
gk1_6     init      0                     ; 1_6, 0 to 1
gk1_7     init      0.14                  ; 1_7, 0 to 1
gk1_8     init      0                     ; 1_8, 0 to 1
gk1_9     init      0.11                  ; 1_9, 0 to 1
gk1_10    init      0                     ; 1_10, 0 to 1
gk1_11    init      0                     ; 1_11, 0 to 1
gk1_12    init      0                     ; 1_12, 0 to 1
; Y Wave
gk2_1     init      1                     ; 2_1, 0 to 1
gk2_2     init      0                     ; 2_2, 0 to 1
gk2_3     init      0                     ; 2_3, 0 to 1
gk2_4     init      0                     ; 2_4, 0 to 1
gk2_5     init      0                     ; 2_5, 0 to 1
gk2_6     init      0                     ; 2_6, 0 to 1
gk2_7     init      0                     ; 2_7, 0 to 1
gk2_8     init      0                     ; 2_8, 0 to 1
gk2_9     init      0                     ; 2_9, 0 to 1
gk2_10    init      0                     ; 2_10, 0 to 1
gk2_11    init      0                     ; 2_11, 0 to 1
gk2_12    init      0                     ; 2_12, 0 to 1
          endif
          endin

          instr     11                    ; INIT

; PARTIAL VALUES

          endin

          instr     2                     ; UPDATE WAVEFORMS
ktrig     changed   gk1_1, gk1_2, gk1_3, gk1_4, gk1_5, gk1_6, gk1_7, gk1_8, gk1_9, gk1_10, gk1_11, gk1_12, gk2_1, \
                      gk2_2, gk2_3, gk2_4, gk2_5, gk2_6, gk2_7, gk2_8, gk2_9, gk2_10, gk2_11, \
                      gk2_12 ; IF ANY OF THE INPUT VARIABLES CHANGE OUTPUT A MOMENTARY '1' (BANG)
          if ktrig=1 then                 ; IF ANY OF THE TABLE PARTIAL AMPLITUDE SLIDERS HAS BEEN CHANGED...
          reinit    UPDATE                ; BEGIN A REINITIALIZATION PASS FROM LABEL 'UPDATE'
          endif                           ; END OPF THIS CONDITIONAL BRANCH
UPDATE:                                   ; A LABEL CALLED 'UPDATE'
; DEFINE THE TWO GEN 10 FUNCTION TABLES THAT WILL BE USED ON THE WAVE TERRAIN SYNTHESIS
giwave1   ftgen     1, 0, 8192, 10, i(gk1_1), i(gk1_2), i(gk1_3), i(gk1_4), i(gk1_5), i(gk1_6), i(gk1_7), i(gk1_8), \
                      i(gk1_9), i(gk1_10), i(gk1_11), i(gk1_12)
giwave2   ftgen     2, 0, 8192, 10, i(gk2_1), i(gk2_2), i(gk2_3), i(gk2_4), i(gk2_5), i(gk2_6), i(gk2_7), i(gk2_8), \
                      i(gk2_9), i(gk2_10), i(gk2_11), i(gk2_12)
          rireturn                        ; RETURN FROM REINITIALIZATION PASS
          endin

          instr     1
iporttime =         0.05                  ; CREATE A VARIABLE THAT WILL BE USED FOR PORTAMENTO TIME
kporttime linseg    0, 0.01, iporttime    ; CREATE A VARIABLE THAT WILL BE USED FOR PORTAMENTO TIME

iMIDIActiveValue =         1              ; IF MIDI ACTIVATED
iMIDIflag =         0                     ; IF GUI ACTIVATED
          mididefault iMIDIActiveValue, iMIDIflag ; IF NOTE IS MIDI ACTIVATED REPLACE iMIDIflag WITH iMIDIActiveValue

          if iMIDIflag=1 then             ; IF THIS IS A MIDI ACTIVATED NOTE AND MIDI-TO-PITCH SWITCH IS ON...
icps      =         cpsmidinn(p4)         ; READ MIDI PITCH VALUES - THIS VALUE CAN BE MAPPED TO GRAIN DENSITY AND/OR PITCH DEPENDING ON THE SETTING OF THE MIDI MAPPING SWITCHES
inum      =         p4                    ; READ IN MIDI NOTE NUMBER (0-127) - WILL BE USED IN KEYBOARD SCALING
iamp      =         1*p5/127              ; READ MIDI AMPLITUDE VALUES
kfreq     =         icps                  ; MAP TO MIDI NOTE VALUE TO PITCH (CONVERT TO RATIO: MIDDLE C IS POINT OF UNISON)
iKybdScale table     inum, giKybdScaling  ; READ IN KEYBOARD SCALING VALUE FROM FUNCTION TABLE - INDEX IS DERIVED FROM MIDI NOTE NUMBER
iamp      =         iamp * iKybdScale     ; APPLY KEYBOARD SCALING TO AMPLITUDE VALUE - THIS IS DONE TO PREVERN EXCESSIVE SHRILLNESS IN THE UPPER REGISTER
          else                            ; OTHERWISE...
kfreq     portk     gkfreq, kporttime     ; USE THE GUI SLIDER VALUE
iamp      =         1                     ; AS THERE IS NO MIDI AMPLITUDE IN AN GUI ACTUATED NOTE IT WILL IN THIS CASE BE JUST GIVEN A VALUE OF '1'
          endif                           ; END OF THIS CONDITIONAL BRANCH

kRadEnv   linsegr   0, i(gkAtt), iamp, i(gkRel), 0 ; RADIUS ENVELOPE

kcx       portk     gkcx, kporttime       ; APPLY PORTAMENTO SMOOTHING TO GUI SLIDER VARIABLE
kcy       portk     gkcy, kporttime       ; APPLY PORTAMENTO SMOOTHING TO GUI SLIDER VARIABLE
krx       portk     gkrx, kporttime       ; APPLY PORTAMENTO SMOOTHING TO GUI SLIDER VARIABLE
kry       portk     gkry, kporttime       ; APPLY PORTAMENTO SMOOTHING TO GUI SLIDER VARIABLE

krxJit    jspline   gkJitX, 1, 10         ; JITTER SIGNAL
kryJit    jspline   gkJitY, 1, 10         ; JITTER SIGNAL

asigL     wterrain  gkamp, kfreq, kcx, kcy, krx*kRadEnv*(1+krxJit), kry*kRadEnv*(1+kryJit), giwave1, giwave2
asigR     wterrain  gkamp, -kfreq, kcx, kcy, krx*kRadEnv*(1+krxJit), kry*kRadEnv*(1+kryJit), giwave1, giwave2 ; RIGHT CHANNEL FREQUENCY IS INVERTED TO CREAT A STEREO EFFECT
asigL     dcblock   asigL                 ; BLOCK DC OFFSETS
asigR     dcblock   asigR                 ; BLOCK DC OFFSETS

aenv      expseg    0.001, 0.01, 1, 1, 1  ; DECLICKING AMPLITUDE ENVELOPE
asigL     =         asigL * aenv          ; SCALE AUDIO SIGNAL WITH AMPLITUDE ENVELOPE
asigR     =         asigR * aenv          ; SCALE AUDIO SIGNAL WITH AMPLITUDE ENVELOPE
          outs      asigL, asigR          ; SEND AUDIO TO OUTPUTS
garvbL    =         garvbL + (asigL * gkRvbSnd) ; ADD TO GLOBAL AUDIO REVERB CHANNEL (LEFT)
garvbR    =         garvbR + (asigR * gkRvbSnd) ; ADD TO GLOBAL AUDIO REVERB CHANNEL (RIGHT)
          endin

          instr     4                     ; REVERB
asigL, asigR reverbsc  garvbL, garvbR, 0.8, 7000
          outs      asigL, asigR
          clear     garvbL, garvbR        ; CLEAR GLOBAL AUDIO VARIABLES
          endin
</CsInstruments>
<CsScore>
; INSTR | START | DURATION
i 10 0.0 14  ; GUI
i 11 0.0 0.01  ; INIT

i 2 0 14  ; UPDATE FUNCTION TABLES
i 4 0 14  ; REVERB
; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.57 48 100
i 1 0.6 0.57 55 80
i 1 1.2 0.57 60 90
i 1 1.8 0.57 63 85
i 1 2.4 0.57 67 95
i 1 3   0.57 72 110
i 1 3.6 0.57 70 90
i 1 4.2 1.14 67 80
</CsScore>
</CsoundSynthesizer>
