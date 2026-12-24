<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-comb-and-inverse.csd: A Comb and Its Inverse
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; FLTK INTERFACE CODE
; LABEL   | WIDTH | HEIGHT | X | Y

; SWITCHES                           ON | OFF | TYPE | WIDTH | HEIGHT | X | Y | OPCODE | INS | STARTTIM | IDUR
gkOnOff   init      1                   ; On/Off

; GENERAL_TEXT_SETTINGS   SIZE | FONT |  ALIGN | RED | GREEN | BLUE

; BUTTON BANKS     TYPE | NUMX | NUMY | WIDTH | HEIGHT | X | Y | OPCODE | INS | STARTTIM | DUR
gkinput   init      0
gkopcode  init      0
; GENERAL_TEXT_SETTINGS   SIZE | FONT |  ALIGN | RED | GREEN | BLUE

; TEXT BOXES      TYPE | FONT | SIZE | WIDTH | HEIGHT | X |  Y

; VALUE DISPLAY BOXES   LABEL  | WIDTH | HEIGHT | X | Y

; SLIDERS                    MIN | MAX | EXP | TYPE |  DISP   | WIDTH | HEIGHT | X   | Y
gklpt     init      .0025               ; Loop Time (i-rate), .0001 to .1
gkrvt     init      .2                  ; Reverb Time, .0001 to 10
gkdrywet  init      1                   ; Dry/Wet Mix, 0 to 1
gkamp     init      .7                  ; Output Amplitude Scaling, 0 to 1
gkingain  init      0                   ; Live Input Gain, 0 to 1
; SET INITIAL VALUES OF FLTK VALUATORS
; VALUE | HANDLE

; INSTRUCTIONS AND INFO PANEL
; TEXT BOXES            TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

; END OF FLTK INTERFACE CODE
          instr     1                   ; PLAYS FILE AND OUTPUTS GLOBAL VARIABLES
          if gkOnOff=0 then
          turnoff                       ; TURN THIS INSTRUMENT OFF IMMEDIATELY
          endif
          if gkinput==0 then            ; IF INPUT 'Seashore' IS SELECTED...
gaSigL, gaSigR diskin2   "Seashore.wav", 1, 0, 1 ; GENERATE 2 AUDIO SIGNALS FROM A STEREO SOUND FILE (NOTE THE USE OF GLOBAL VARIABLES)
          else                          ; OTHERWISE
asigL     diskin2   "fox.wav", 1, 0, 1  ; the live input
asigR     =         asigL
gaSigL    =         asigL * gkingain    ; SCALE USING 'Input Gain' SLIDER
gaSigR    =         asigR * gkingain    ; SCALE USING 'Input Gain' SLIDER
          endif                         ; END OF CONDITIONAL BRANCHING
          endin

          instr     2                   ; REVERB - ALWAYS ON
kSwitch   changed   gklpt               ; GENERATE A MOMENTARY '1' PULSE IN OUTPUT 'kSwitch' IF ANY OF THE SCANNED INPUT VARIABLES CHANGE. (OUTPUT 'kSwitch' IS NORMALLY ZERO)
          if kSwitch=1 then             ; IF kSwitch=1 THEN
          reinit    UPDATE              ; BEGIN A REINITIALIZATION PASS FROM LABEL 'UPDATE'
          endif                         ; END OF CONDITIONAL BRANCHING
UPDATE:                                 ; A LABEL
          if gkopcode=0 then
; OUTPUT OPCODE          | INPUT | REVERB_TIME | LOOP_TIME_(DELAY_TIME)
aresL     comb      gaSigL, gkrvt, i(gklpt)
aresR     comb      gaSigR, gkrvt, i(gklpt)
          else
aresL     combinv   gaSigL, gkrvt, i(gklpt)
aresR     combinv   gaSigR, gkrvt, i(gklpt)
          endif
          rireturn                      ; RETURN TO PERFORMANCE TIME PASSES
amixL     ntrpol    gaSigL, aresL, gkdrywet
amixR     ntrpol    gaSigR, aresR, gkdrywet
          outs      (amixL*gkamp)*.48, (amixR*gkamp)*.48 ; SEND comb/combinv OUTPUT TO THE AUDIO OUTPUTS AND SCALE USING THE FLTK SLIDER VARIABLE gkamp
          clear     gaSigL, gaSigR      ; CLEAR GLOBAL AUDIO VARIABLES
          endin
</CsInstruments>
<CsScore>
; INSTR | START | DURATION
i 2 0 36  ; INSTRUMENT 1 PLAYS FOR 1 HOUR
i 1 0 14
</CsScore>
</CsoundSynthesizer>
