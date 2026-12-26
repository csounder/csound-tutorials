<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; fxm-pitch-keys.csd: Play a Voice on the Keyboard
; Iain McCurdy. From The Csound Catalog: Dr.B's Models: Effects and Space. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

giExp10   ftgen     0, 0, 129, -25, 0, 0.001, 128, 10.0 ; TABLE FOR EXP SLIDER

          instr     10                                  ; GUI
ktrig     metro     10
          if (ktrig == 1) then

gkdlt     init      0.394                               ; Grain size, 0.001 to 1
gkfeedback init      0.386                              ; Feedback, 0 to 1
kdry      init      0                                   ; Dry signal level, 0 to 1
gkwet     init      1                                   ; Wet signal level, 0 to 1
katt      init      0.5                                 ; Attack time, 0 to 1
gkatt     tablei    katt, giExp10, 1

krel      init      0.5                                 ; Release time, 0 to 1
gkrel     tablei    krel, giExp10, 1

gkamp     init      1                                   ; Output amplitude, 0 to 2
          endif

; AUDIO INPUT
gasigL    diskin2   "fox.wav", 1, 0, 1                  ; the live input
gasigR    =         gasigL
          outs      gasigL * kdry, gasigR * kdry
          endin

          instr     1                                   ; PITCH SHIFTER
ioct      =         octmidinn(p4)

; PITCH BEND
iSemitoneBendRange =         2                          ; PITCH BEND RANGE IN SEMITONES (WILL BE DEFINED FURTHER LATER) - SUGGESTION - THIS COULD BE CONTROLLED BY AN FLTK COUNTER
imin      =         0                                   ; EQUILIBRIUM POSITION
imax      =         iSemitoneBendRange * .0833333       ; MAX PITCH DISPLACEMENT (IN oct FORMAT)
kbend     init      0                                   ; PITCH BEND VARIABLE (IN oct FORMAT)
koct      =         ioct + kbend

; MIDI INPUT
; OUTPUT        OPCODE  CHANNEL | CC.NUMBER | MIN | MAX
kdlt      =         0                                   ; controller 1, 0 to 1
ktrig     changed   kdlt                                ; IF THE VARIABLE 'kptr' CHANGES FROM ITS PREVIOUS VALUE,
; I.E. IF THE MIDI SLIDER IS MOVED THEN THE VARIABLE ktrig WILL ASSUME THE VALUE '1', OTHERWISE IT WILL BE ZERO.
kdlt      scale     kdlt, 1, 0.001                      ; RESCALE VARIABLE

          if ktrig = 1 then

          endif

; SET UP FUNCTION TO MODULATE DELAY TIME VARIABLE AND ENVELOPING FUNCTION
iporttime =         0.1                                 ; PORTAMENTO TIME
kporttime linseg    0, 0.001, iporttime, 1, iporttime   ; CREATE A RAMPING UP FUNCTION THAT WILL BE USED FOR PORTAMENTO TIME
kdlt      portk     gkdlt, kporttime                    ; APPLY PORTAMENTO
adlt      interp    kdlt                                ; CREATE AN INTEROLATED A-RATE VERSION OF K-RATE VARIABLE
kratio    =         cpsoct(koct)/cpsoct(8)              ; RATIO OF NEW FREQ TO A DECLARED BASE FREQUENCY (MIDDLE C)
krate     =         (kratio-1)/kdlt                     ; SUBTRACT 1/1 SPEED
aphase1   phasor    -krate                              ; MOVING PHASE 1-0
aphase2   phasor    -krate, 0.5                         ; MOVING PHASE 1-0 - PHASE OFFSET BY 180 DEGREES (.5 RADIANS)
agate1    tablei    aphase1, 1, 1, 0, 1                 ; WINDOW FUNC =HALF SINE
agate2    tablei    aphase2, 1, 1, 0, 1                 ; WINDOW FUNC =HALF SINE

; LEFT CHANNEL
aignore   delayr    1                                   ; ALLOC DELAY LINE
adelsig1  deltap3   aphase1 * adlt                      ; VARIABLE TAP
aGatedSig1 =         adelsig1 * agate1                  ; GATE 1ST SIGNAL
          delayw    gasigL + (aGatedSig1 * gkfeedback)  ; WRITE AUDIO TO THE BEGINNING OF THE DELAY BUFFER

aignore   delayr    1                                   ; ALLOC DELAY LINE
adelsig2  deltap3   aphase2 * adlt                      ; VARIABLE TAP
aGatedSig2 =         adelsig2 * agate2                  ; GATE 2ND SIGNAL
          delayw    gasigL + (aGatedSig2 * gkfeedback)  ; WRITE AUDIO TO THE BEGINNING OF THE DELAY BUFFER

aGatedMixL =         (aGatedSig1 + aGatedSig2) * .5     ; MIX AND ATTENUATE

; RIGHT CHANNEL
aignore   delayr    1                                   ; ALLOC DELAY LINE
adelsig3  deltap3   aphase1 * adlt                      ; VARIABLE TAP
aGatedSig3 =         adelsig3 * agate1                  ; GATE 1ST SIGNAL
          delayw    gasigR + (aGatedSig3 * gkfeedback)  ; WRITE AUDIO TO THE BEGINNING OF THE DELAY BUFFER

aignore   delayr    1                                   ; ALLOC DELAY LINE
adelsig4  deltap3   aphase2 * adlt                      ; VARIABLE TAP
aGatedSig4 =         adelsig4 * agate2                  ; GATE 2ND SIGNAL
          delayw    gasigR + (aGatedSig4 * gkfeedback)  ; WRITE AUDIO TO THE BEGINNING OF THE DELAY BUFFER

aGatedMixR =         (aGatedSig3 + aGatedSig4) * .5     ; MIX AND ATTENUATE

iatt      init      i(gkatt)                            ; CONVERT ATTACK AND RELEASE CONTROLS TO I-RATE AND MAKE AVAILABLE AT I-TIME BY USING INIT
irel      init      i(gkrel)                            ; CONVERT ATTACK AND RELEASE CONTROLS TO I-RATE AND MAKE AVAILABLE AT I-TIME BY USING INIT

kenv      expsegr   0.001, iatt, 1, irel, 0.001         ; AMPLITUDE ENVELOPE IS CREATED
          outs      aGatedMixL * kenv * gkwet * gkamp, aGatedMixR * kenv *gkwet * gkamp
          endin
</CsInstruments>
<CsScore>
f 1 0 1025 9 0.5 1 0  ; HALF SINE WINDOW FUNCTION USED FOR AMPLITUDE ENVELOPING

; INSTR | START | DURATION
i 10 0 14  ; GUI AND AUDIO INPUTS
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
