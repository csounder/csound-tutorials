<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; hrt-stereo-chorus.csd: Stereo Chorus
; Iain McCurdy. From The Csound Catalog: Dr.B's Models: Triggers, Toggles and Tools. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

gilfoshape ftgen     0, 0, 131072, 19, 0.5, 1, 180, 1 ; U-SHAPE PARABOLA
giExp3000 ftgen     0, 0, 129, -25, 0, 20.0, 128, 3000.0 ; TABLE FOR EXP SLIDER
giExp20000 ftgen     0, 0, 129, -25, 0, 20.0, 128, 20000.0 ; TABLE FOR EXP SLIDER

          instr     10                                ; GUI
gkOscGain init      0.26                              ; Oscillator gain, 0 to 1
kOscFrq   init      0.218                             ; Oscillator frequency, 0 to 1
gkOscFrq  tablei    kOscFrq, giExp3000, 1

kOscLPF   init      0.398                             ; Tone, 0 to 1
gkOscLPF  tablei    kOscLPF, giExp20000, 1

gkOscRes  init      0.714                             ; Resonance, 0 to 1
gkmix     init      0.562                             ; Dry wet mix, 0 to 1
gkChoDepth init      0.012                            ; Chorus modulation depth, 0 to 0.05
gkChoRate init      0.785                             ; Chorus modulation rate, 0.001 to 14
gkphs     init      0.854                             ; Right channel phase radians, 0 to 1
          endin

          instr     1                                 ; GENERATES AUDIO SIGNAL
asig      vco2      gkOscGain, gkOscFrq               ; GENERATE A SAWTOOTH WAVE AUDIO SIGNAL
gasig     moogladder asig, gkOscLPF, gkOscRes         ; LOW-PASS FILTER AUDIO SIGNAL (CREATE A GLOBAL VARIABLE OUTPUT TO BE USED IN INSTRUMENT 2)
          endin

          instr     2                                 ; CHORUS-DELAY INSTRUMENT
iporttime =         0.01                              ; I-RATE VARIABLE DEFINITION OF PORTAMENTO TIME
kporttime linseg    0, 0.01, iporttime, 1, iporttime  ; RAMPING UP FROM ZERO VERSION OF PORTAMENTO TIME VARIABLE
kChoDepth portk     gkChoDepth, kporttime             ; SMOOTH VARIABLE CHANGES WITH PORTK
aChoDepth interp    kChoDepth                         ; INTERPOLATE TO CREATE A-RATE VERSION OF K-RATE VARIABLE

amodL     osciliktp gkChoRate, gilfoshape, 0
amodL     =         (((amodL*aChoDepth)+aChoDepth)*.5)+.01

amodR     osciliktp gkChoRate, gilfoshape, gkphs      ; THE PHASE OF THE RIGHT CHANNEL IS ADJUSTABLE
amodR     =         (((amodR*kChoDepth)+kChoDepth)*.5)+.01

; REMEMBER THAT THE LENGTH OF THE DELAY BUFFER DEFINED WILL HAVE TO TAKE ACCOUNT OF THE SUMMED MAXIMUM OF THE STATIC CONSTANT VALUE AND MODULATING DELAY TIME

; ;;LEFT CHANNEL DELAY
abufferL  delayr    1.2                               ; CREATE A DELAY BUFFER OF 1.2 SECONDS DURATION (EQUIVALENT TO THE MAXIMUM DELAY TIME POSSIBLE USING THIS EXAMPLE)
adelsigL  deltap3   amodL                             ; TAP THE DELAY LINE AT gkdlt SECONDS
          delayw    gasig                             ; WRITE AUDIO SOURCE INTO THE BEGINNING OF THE BUFFER

; ;;RIGHT CHANNEL DELAY
abufferR  delayr    1.2                               ; CREATE A DELAY BUFFER OF 1.2 SECONDS DURATION (EQUIVALENT TO THE MAXIMUM DELAY TIME POSSIBLE USING THIS EXAMPLE)
adelsigR  deltap3   amodR                             ; TAP THE DELAY LINE AT gkdlt SECONDS
          delayw    gasig                             ; WRITE AUDIO SOURCE INTO THE BEGINNING OF THE BUFFER

aL        ntrpol    gasig, adelsigL, gkmix            ; CREATE DRY/WET MIX
aR        ntrpol    gasig, adelsigR, gkmix            ; CREATE DRY/WET MIX

          outs      aL*6, aR*6                        ; CREATE A MIX BETWEEN THE WET AND THE DRY SIGNALS AT THE OUTPUT
          clear     gasig                             ; CLEAR THE GLOBAL AUDIO SEND VARIABLE
          endin
</CsInstruments>
<CsScore>
; INSTR | START | DURATION
i 10 0 -1  ; GUI
i 2  0 -1  ; INSTRUMENT 2 PLAYS A HELD NOTE

i 1 0 12
</CsScore>
</CsoundSynthesizer>
