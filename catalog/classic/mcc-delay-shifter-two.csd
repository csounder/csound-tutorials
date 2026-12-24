<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-delay-shifter-two.csd: The Delay as Pitch Shifter, Finished
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; FLTK INTERFACE CODE
; LABEL             | WIDTH | HEIGHT | X | Y

; SWITCHES                                               ON | OFF | TYPE | WIDTH | HEIGHT | X | Y | OPCODE | INS | STARTTIM | DUR
gkOnOff   init      1                          ; On/Off

; GENERAL_TEXT_SETTINGS   SIZE | FONT |  ALIGN | RED | GREEN | BLUE

; BUTTON BANKS     TYPE | NUMX | NUMY | WIDTH | HEIGHT | X | Y | OPCODE
gkinput   init      0
; GENERAL_TEXT_SETTINGS   SIZE | FONT |  ALIGN | RED | GREEN | BLUE

; TEXT BOXES      TYPE | FONT | SIZE | WIDTH | HEIGHT | X |  Y

; VALUE_DISPLAY_BOXES  WIDTH | HEIGHT | X | Y

; SLIDERS                    MIN | MAX | EXP | TYPE |   DISP    | WIDTH | HEIGHT | X | Y
gktrans   init      0                          ; Transposition (semitones), -24 to 24
gkdlt     init      0.05                       ; Delay Time, 0.01 to 2
gkFB      init      0                          ; Feedback (Type 1), 0 to 0.99
gkFB2     init      0                          ; Feedback (Type 2), 0 to 0.99
gkDryGain init      0                          ; Dry Gain, 0 to 1
gkWetGain init      1                          ; Wet Gain, 0 to 1
; COUNTERS      MIN | MAX | STEP1 | STEP2 | TYPE | WIDTH | HEIGHT | X | Y | OPCODE
gktrans   init      0                          ; Transposition, -24 to 24
; SET_INITIAL_VALUES  VALUE | HANDLE

; INSTRUCTIONS AND INFO PANEL
; TEXT BOXES            TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

; END OF FLTK INTERFACE CODE
gihalfsine ftgen     0, 0, 1025, 9, 0.5, 1, 0  ; HALF SINE WINDOW FUNCTION USED FOR AMPLITUDE ENVELOPING
gasigL, gasigR init      0
          opcode    PitchShifterDelay, a, akkkki
; setksmps 1   ;UDO ksmps CAN BE SET INDEPENDENTLY OF GLOBAL ksmps
ain, ktrans, kdlt, kFB, kFB2, imaxdlt xin
ihalfsine ftgen     0, 0, 1025, 9, 0.5, 1, 0   ; HALF SINE WINDOW FUNCTION USED FOR AMPLITUDE ENVELOPING
koctfract =         ktrans/12                  ; TRANSPOSITION AS FRACTION OF AN OCTAVE
kratio    =         octave(koctfract)          ; RATIO TO PRODUCE PITCH SHIFT
krate     =         (kratio-1)/kdlt            ; SUBTRACT 1/1 SPEED
aphase1   phasor    -krate                     ; MOVING PHASE 1-0
aphase2   phasor    -krate, .5                 ; MOVING PHASE 1-0 - PHASE OFFSET BY 180 DEGREES (.5 RADIANS)
agate1    tablei    aphase1, ihalfsine, 1, 0, 1 ; WINDOW FUNC =HALF SINE
agate2    tablei    aphase2, ihalfsine, 1, 0, 1 ; WINDOW FUNC =HALF SINE
adlt      interp    kdlt                       ; CREATE A RATE (INTERPOLATED FROM K-RATE) VERSION OF kdlt
aout      init      0                          ; INITIALISE OUTPUT AUDIO SIGNAL (NEEDED FOR FEEDBACK SIGNAL (METHOD 2))
abuffer   delayr    imaxdlt                    ; DECLARE DELAY BUFFER
adelsig1  deltap3   aphase1 * adlt             ; VARIABLE TAP
aGatedSig1 =         adelsig1 * agate1
          delayw    ain + (aGatedSig1*kFB) + (aout*kFB2) ; WRITE AUDIO TO THE BEGINNING OF THE DELAY BUFFER, MIX IN FEEDBACK SIGNAL - PROPORTION DEFINED BY gkFB
abuffer   delayr    imaxdlt                    ; DECLARE DELAY BUFFER
adelsig2  deltap3   aphase2 * adlt             ; VARIABLE TAP
aGatedSig2 =         adelsig2 * agate2
          delayw    ain + (aGatedSig2*kFB) + (aout*kFB2) ; WRITE AUDIO TO THE BEGINNING OF THE DELAY BUFFER, MIX IN FEEDBACK SIGNAL - PROPORTION DEFINED BY gkFB
aout      =         (aGatedSig1 + aGatedSig2) * 0.5
aout      dcblock2  aout                       ; REMOVE DC OFFSET (DC OFFSET CAN SOMETIMES BE A PROBLEM WHEN BOTH FEEDBACKS ARE COMBINED)
          xout      aout                       ; SUM AND RESCALE PITCH SHIFTER OUTPUTS (LEFT CHANNEL)
          endop
          instr     SourceSound
          if gkinput=0 then                    ; ...IF INPUT IS SOUND FILE
; ENSURE SOUND FILE ALWAYS BEGINS AT THE BEGINNING EACH TIME A NEW CHORD IS BEGUN
kactive   active    1                          ; SENSE NUMBER OF ACTIVE MIDI NOTES
kreset    trigger   kactive, 0.5, 0            ; IF THIS IS THE FIRST NOTE OF A CHORD...
          if kreset==1 then                    ;
          reinit    reset                      ; ...REINIT
          endif                                ;
reset:                                         ;
gasigL, gasigR diskin2   "ClassicalGuitar.wav", 1, 0, 1 ; ...READ SOUND FILE
          rireturn
          else                                 ; OTHERWISE...
gasigL    diskin2   "fox.wav", 1, 0, 1         ; the live input
gasigR    =         gasigL
          endif
          endin

          instr     1                          ; PITCH SHIFTER
kporttime linseg    0, 0.001, 0.005            ; CREATE A VARIABLE FUNCTION THAT RAPIDLY RAMPS UP TO A SET VALUE
iMIDIActiveValue =         1                   ; IF MIDI ACTIVATED
iMIDIflag =         (p4 > 0 ? 1 : 0)           ; IF FLTK ACTIVATED

          if iMIDIflag==1 then                 ; IF MIDI ACTIVATED...
inum      =         (p4 > 0 ? p4 : 57)         ; ...READ IN MIDI NOTE NUMBER
ktrans    =         inum-60                    ; TRANSPOSITION IN SEMITONES ABOUT MIDDLE C (NOTE NUMBER 60)
          else                                 ; OTHERWISE THIS MUST HAVE BEEN FLTK ACTIVATED AND THEREFORE...
ktrans    portk     gktrans, kporttime         ; ...SMOOTH CHANGES IN SLIDER VARIABLE
          endif
aenv      linsegr   0, 0.02, 1, 0.1, 0         ; ANTI-CLICK ENVELOPE
asigL     =         gasigL*aenv                ; APPLY ANTI CLICK ENVELOPE AND CREATE LOCAL AUDIO VARIABLE FOR THIS INSTRUMENT INSTANCE
asigR     =         gasigR*aenv                ; " " " ...
kdlt      portk     gkdlt, kporttime*100       ; SMOOTH CHANGES IN SLIDER VARIABLE
; CALL THE UDO - ONCE FOR EACH CHANNEL
aPSL      PitchShifterDelay asigL, ktrans, kdlt, gkFB, gkFB2, 2
aPSR      PitchShifterDelay asigR, ktrans, kdlt, gkFB, gkFB2, 2
aoutL     =         ((aPSL*gkWetGain)+(asigL*gkDryGain))*aenv
aoutR     =         ((aPSR*gkWetGain)+(asigR*gkDryGain))*aenv
          outs      aoutL, aoutR               ; SEND AUDIO TO OUTPUTS
          if gkOnOff=0&&iMIDIflag=0 then       ; SENSE FLTK ON/OFF SWITCH
          turnoff                              ; TURN THIS INSTRUMENT OFF IMMEDIATELY
          endif                                ; END OF CONDITIONAL BRANCHING
          endin
</CsInstruments>
<CsScore>
i "SourceSound" 0 36
; a MIDI keyboard can play instrument 1: p4 = MIDI key, p5 = velocity
i 1 0 14 0 0
</CsScore>
</CsoundSynthesizer>
