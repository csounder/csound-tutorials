<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-delay-feedback.csd: Delay with Feedback
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; FLTK INTERFACE CODE
; LABEL                 | WIDTH | HEIGHT | X | Y

; ON | OFF | TYPE | WIDTH | HEIGHT | X | Y | OPCODE | INS | STARTTIM | DUR
gkOnOff   init      1                            ; Input On/Off

; GENERAL_TEXT_SETTINGS   SIZE | FONT |  ALIGN | RED | GREEN | BLUE

; BUTTON BANKS     TYPE | NUMX | NUMY | WIDTH | HEIGHT | X | Y | OPCODE | INS | STARTTIM | DUR
gkinput   init      0
; GENERAL_TEXT_SETTINGS   SIZE | FONT |  ALIGN | RED | GREEN | BLUE

; TEXT BOXES      TYPE | FONT | SIZE | WIDTH | HEIGHT | X |  Y

; VALUE_DISPLAY_BOXES     WIDTH | HEIGHT | X | Y

; SLIDERS                    MIN |  MAX | EXP | TYPE |      DISP    | WIDTH | HEIGHT | X | Y
gkdlt     init      .5                           ; Delay Time (sec), .001 to 1
gkmix     init      0.5                          ; Dry/Wet Mix, 0 to 1
gkfeedamt init      0.7                          ; Feedback Ratio, -1 to 1
gkamp     init      .7                           ; Output Amplitude Rescaling, 0 to 1
gkporttime init      0.3                         ; Portamento Time, 0 to 2
gkingain  init      0                            ; Live Input Gain, 0 to 1
; SET_INITIAL_VALUES  VALUE | HANDLE

; INSTRUCTIONS AND INFO PANEL
; TEXT BOXES            TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

; END OF FLTK INTERFACE CODE
          instr     1                            ; PLAYS FILE
          if gkOnOff=0 then                      ; SENSE FLTK ON/OFF SWITCH
          turnoff                                ; TURN THIS INSTRUMENT OFF IMMEDIATELY
          endif
          if gkinput==0 then                     ; IF INPUT '808loop.wav' IS SELECTED...
gasigL, gasigR diskin2   "808loop.wav", 1, 0, 1  ; GENERATE 2 AUDIO SIGNALS FROM A STEREO SOUND FILE (NOTE THE USE OF GLOBAL VARIABLES)
          else                                   ; OTHERWISE
asigL     diskin2   "fox.wav", 1, 0, 1           ; the live input
asigR     =         asigL
gasigL    =         asigL * gkingain             ; SCALE USING 'Input Gain' SLIDER
gasigR    =         asigR * gkingain             ; SCALE USING 'Input Gain' SLIDER
          endif                                  ; END OF CONDITIONAL BRANCHING
          endin

          instr     2                            ; DELAY INSTRUMENT
kporttime linseg    0, .001, 1, 1, 1             ; USE OF AN ENVELOPE VALUE THAT QUICKLY RAMPS UP FROM ZERO TO 1. THIS PREVENTS VARIABLES GLIDING TO THEIR REQUIRED VALUES EACH TIME THE INSTRUMENT IS STARTED.
kporttime =         kporttime * gkporttime       ; SCALE PORTAMENTO FUNCTION WITH FLTK SLIDER VALUE
kdlt      portk     gkdlt, kporttime             ; PORTAMENTO IS APPLIED TO THE VARIABLE 'gkdlt'. A NEW VARIABLE 'kdlt' IS CREATED.
adlt      interp    kdlt                         ; A NEW A-RATE VARIABLE 'adlt' IS CREATED BY INTERPOLATING THE K-RATE VARIABLE 'kdlt'
; ;;LEFT CHANNEL DELAY
abufferL  delayr    1                            ; CREATE A DELAY BUFFER OF 5 SECONDS DURATION (EQUIVALENT TO THE MAXIMUM DELAY TIME POSSIBLE USING THIS EXAMPLE)
adelsigL  deltap3   adlt                         ; TAP THE DELAY LINE AT gkdlt SECONDS
          delayw    gasigL + (adelsigL * gkfeedamt) ; WRITE AUDIO SOURCE AND FEEDBACK SIGNAL INTO THE BEGINNING OF THE BUFFER
; ;;RIGHT CHANNEL DELAY
abufferR  delayr    1                            ; CREATE A DELAY BUFFER OF 5 SECONDS DURATION (EQUIVALENT TO THE MAXIMUM DELAY TIME POSSIBLE USING THIS EXAMPLE)
adelsigR  deltap3   adlt                         ; TAP THE DELAY LINE AT gkdlt SECONDS
          delayw    gasigR + (adelsigR * gkfeedamt) ; WRITE AUDIO SOURCE AND FEEDBACK SIGNAL INTO THE BEGINNING OF THE BUFFER
aL        ntrpol    gasigL, adelsigL, gkmix
aR        ntrpol    gasigR, adelsigR, gkmix
          outs      aL * gkamp, aR * gkamp       ; CREATE A MIX BETWEEN THE WET AND THE DRY SIGNALS AT THE OUTPUT
          clear     gasigL, gasigR               ; CLEAR THE GLOBAL AUDIO SEND VARIABLES
          endin
</CsInstruments>
<CsScore>
; INSTR | START | DURATION
i 2 0 -1  ; INSTRUMENT 2 (DELAY INSTRUMENT) PLAYS A HELD NOTE

i 1 0 14
</CsScore>
</CsoundSynthesizer>
