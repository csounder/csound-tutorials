<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-freeverb-room.csd: freeverb
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; FLTK INTERFACE CODE
; LABEL    | WIDTH | HEIGHT | X | Y

; ON | OFF | TYPE | WIDTH | HEIGHT | X | Y | OPCODE | INS | STARTTIM | DUR
gkOnOff   init      1                     ; On/Off

; GENERAL_TEXT_SETTINGS   SIZE | FONT |  ALIGN | RED | GREEN | BLUE

; BUTTON BANKS     TYPE | NUMX | NUMY | WIDTH | HEIGHT | X | Y | OPCODE | INS | STARTTIM | DUR
gkinput   init      0
; GENERAL_TEXT_SETTINGS   SIZE | FONT |  ALIGN | RED | GREEN | BLUE

; TEXT BOXES      TYPE | FONT | SIZE | WIDTH | HEIGHT | X |  Y

; VALUE DISPLAY BOXES   LABEL  | WIDTH | HEIGHT | X | Y

; VALUE_DISPLAY_BOXES     WIDTH | HEIGHT | X | Y

; COUNTERS        MIN | MAX | STEP1 | STEP2 | TYPE | WIDTH | HEIGHT | X | Y | OPCODE
gkskip    init      0                     ; Initialisation 0-On 1-Off, 0 to 1
; SLIDERS                    MIN | MAX | EXP | TYPE | DISP   | WIDTH | HEIGHT | X | Y
gkRoomSize init      .5                   ; Room Size, 0 to 1
gkHFDamp  init      .5                    ; High Frequency Damping, 0 to 1
gkmix     init      .5                    ; Dry/Wet Mix, 0 to 1
gkingain  init      0                     ; Live Input Gain, 0 to 1
; SET_INITIAL_VALUES  VALUE | HANDLE

; INSTRUCTIONS AND INFO PANEL
; TEXT BOXES            TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

; END OF FLTK INTERFACE CODE
gaSigL, gaSigR init      0
          instr     1                     ; PLAYS FILE AND OUTPUTS GLOBAL VARIABLES
          if gkOnOff==0 then
          turnoff                         ; TURN THIS INSTRUMENT OFF IMMEDIATELY
          endif
          if gkinput==0 then              ; IF INPUT 'Drum Loop' IS SELECTED...
gaSigL, gaSigR diskin2   "808loop.wav", 1, 0, 1 ; GENERATE 2 AUDIO SIGNALS FROM A STEREO SOUND FILE (NOTE THE USE OF GLOBAL VARIABLES)
          else                            ; OTHERWISE
aSigL     diskin2   "fox.wav", 1, 0, 1    ; the live input
aSigR     =         aSigL
gaSigL    =         aSigL * gkingain      ; SCALE USING 'Input Gain' SLIDER
gaSigR    =         aSigR * gkingain      ; SCALE USING 'Input Gain' SLIDER
          endif                           ; END OF CONDITIONAL BRANCHING
          endin

          instr     2                     ; REVERB - ALWAYS ON
kSwitch   changed   gkskip                ; GENERATE A MOMENTARY '1' PULSE IN OUTPUT 'kSwitch' IF ANY OF THE SCANNED INPUT VARIABLES CHANGE. (OUTPUT 'kSwitch' IS NORMALLY ZERO)
          if kSwitch=1 then               ; IF kSwitch=1 THEN
          reinit    UPDATE                ; BEGIN A REINITIALIZATION PASS FROM LABEL 'UPDATE'
          endif                           ; END OF CONDITIONAL BRANCHING
UPDATE:                                   ; A LABEL
          denorm    gaSigL, gaSigR        ; DENORMALIZE BOTH CHANNELS OF AUDIO SIGNAL
arvbL, arvbR freeverb  gaSigL, gaSigR, gkRoomSize, gkHFDamp, sr, i(gkskip)
          rireturn                        ; RETURN TO PERFORMANCE TIME PASSES
amixL     ntrpol    gaSigL, arvbL, gkmix  ; CREATE A DRY/WET MIX BETWEEN THE DRY AND THE REVERBERATED SIGNAL
amixR     ntrpol    gaSigR, arvbR, gkmix  ; CREATE A DRY/WET MIX BETWEEN THE DRY AND THE REVERBERATED SIGNAL
          outs      amixL, amixR
gaSigL    =         0                     ; CLEAR THE GLOBAL AUDIO SEND VARIABLES
gaSigR    =         0                     ; CLEAR THE GLOBAL AUDIO SEND VARIABLES
          clear     gaSigL, gaSigR        ; CLEAR GLOBAL AUDIO VARIABLES
          endin
</CsInstruments>
<CsScore>
; INSTR | START | DURATION
i 2 0 36  ; INSTRUMENT 2 PLAYS A HELD NOTE AND KEEPS REALTIME PERFORMANCE GOING FOR 1 HOUR
i 1 0 14
</CsScore>
</CsoundSynthesizer>
