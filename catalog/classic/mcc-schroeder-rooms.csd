<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-schroeder-rooms.csd: Schroeder's Reverb, Four Rooms
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; FLTK INTERFACE CODE

; LABEL              | WIDTH | HEIGHT | X | Y
; SWITCHES                           ON | OFF | TYPE | WIDTH | HEIGHT | X | Y | OPCODE | INS | STARTTIM | IDUR
gkOnOff   init      1                        ; On/Off

; SLIDERS                  MIN |  MAX  | EXP | TYPE | DISP | WIDTH | HEIGHT | X | Y
gkingain  init      0                        ; Live Input Gain, 0 to 1
; BORDERS     TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

; SWITCHES                           ON | OFF | TYPE | WIDTH | HEIGHT | X | Y | OPCODE | INS | STARTTIM | IDUR,  LPT1   LPT2     LPT3    LPT4   RVT1  RVT2  RVT3  RVT4    LPT5      LPT6   RVT5  RVT6  MIX
gkLHall   init      0                        ; Large Hall
gkHall    init      0                        ; Med. Hall
gkRoom    init      0                        ; Med. Room
gkHall    init      0                        ; Sm. Room
; TEXT INPUT BOXES     MIN   | MAX  | STEP  | TYPE | WIDTH | HEIGHT | X   |  Y
gklpt1    init      p4                       ; Loop Time 1, 0.0001 to 0.5
gklpt2    init      p5                       ; Loop Time 2, 0.0001 to 0.5
gklpt3    init      p6                       ; Loop Time 3, 0.0001 to 0.5
gklpt4    init      p7                       ; Loop Time 4, 0.0001 to 0.5
gkrvt1    init      p8                       ; Reverb Time 1, 0.01 to 20
gkrvt2    init      p9                       ; Reverb Time 2, 0.01 to 20
gkrvt3    init      p10                      ; Reverb Time 3, 0.01 to 20
gkrvt4    init      p11                      ; Reverb Time 4, 0.01 to 20
gklpt5    init      p12                      ; Loop Time 5, 0.0001 to 0.5
gkrvt5    init      p14                      ; Reverb Time 5, 0.01 to 20
gklpt6    init      p13                      ; Loop Time 6, 0.0001 to 0.5
gkrvt6    init      p15                      ; Reverb Time 6, 0.01 to 20
; SLIDERS                MIN | MAX | EXP | TYPE |  DISP | WIDTH | HEIGHT | X   | Y
gkmix     init      p16                      ; Wet/Dry Mix, 0 to 1
; GENERAL_TEXT_SETTINGS   SIZE | FONT |  ALIGN | RED | GREEN | BLUE

; BUTTON BANKS     TYPE | NUMX | NUMY | WIDTH | HEIGHT | X | Y | OPCODE | INS | STARTTIM | DUR
gkinput   init      0
; GENERAL_TEXT_SETTINGS   SIZE | FONT |  ALIGN | RED | GREEN | BLUE

; TEXT BOXES      TYPE | FONT | SIZE | WIDTH | HEIGHT | X |  Y

; SET INITIAL VALUES OF FLTK VALUATORS  VALUE  | HANDLE

; INSTRUCTIONS AND INFO PANEL

; TEXT BOXES            TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

; END OF FLTK INTERFACE CODE
          instr     tables
gisine    ftgen     0, 0, 4096, 10, 1        ; SINE WAVE
gaRvbSend init      0                        ; GLOBAL AUDIO VARIABLE INITIALIZED TO ZERO
          endin

          instr     1                        ; SOUND GENERATING INSTRUMENT
          if gkOnOff=0 then                  ; IF ON/OFF SWITCH IS OFF...
          turnoff                            ; TURN THIS INSTRUMENT OFF
          endif                              ; END OF THIS CONDITIONAL BRANCH
; gaRvbSend diskin2 "808loopMono.wav", 1, 0, 1 ;READ IN STEREO SOUND FILE WITH LOOPING ON
          if gkinput==0 then                 ; IF INPUT 'Drum Loop' IS SELECTED...
gaRvbSend diskin2   "808loopMono.wav", 1, 0, 1 ; GENERATE 1 AUDIO SIGNALS FROM A MONO SOUND FILE (NOTE THE USE OF A GLOBAL VARIABLE)
          else                               ; OTHERWISE
gaRvbSend diskin2   "fox.wav", 1, 0, 1       ; the live input
gaRvbSend =         gaRvbSend * gkingain     ; SCALE USING 'Input Gain' SLIDER
          endif                              ; END OF CONDITIONAL BRANCHING
          endin

          instr     2                        ; REVERB - ALWAYS ON
ktrigger  changed   gklpt1, gklpt2, gklpt3, gklpt4, gklpt5, gklpt6 ; IF ANY OF THE INPUT ARGUMENTS CHANGES GENERATE A MOMENTARY '1' VALUE (BAND)
          if ktrigger=1 then                 ; IF QUERY IS TRUE...
          reinit    UPDATE                   ; BEGIN A REINITIALIZATION PASS FROM LABEL 'UPDATE' IN ORDER TO FORCE AN UPDATE OF I-RATE CONTROLLERS
          endif                              ; END OF THIS CONDITIONAL BRANCH
UPDATE:                                      ; LABEL CALLED 'UPDATE'
ilpt1     limit     i(gklpt1), 0.0001, 0.5   ; LIMIT LOOP TIME PARAMETER - ESSENTIALLY TO PREVENT VALUES OF ZERO BEING GIVEN TO THE OPCODE WHICH WOULD BE BAD
ilpt2     limit     i(gklpt2), 0.0001, 0.5   ; LIMIT LOOP TIME PARAMETER - ESSENTIALLY TO PREVENT VALUES OF ZERO BEING GIVEN TO THE OPCODE WHICH WOULD BE BAD
ilpt3     limit     i(gklpt3), 0.0001, 0.5   ; LIMIT LOOP TIME PARAMETER - ESSENTIALLY TO PREVENT VALUES OF ZERO BEING GIVEN TO THE OPCODE WHICH WOULD BE BAD
ilpt4     limit     i(gklpt4), 0.0001, 0.5   ; LIMIT LOOP TIME PARAMETER - ESSENTIALLY TO PREVENT VALUES OF ZERO BEING GIVEN TO THE OPCODE WHICH WOULD BE BAD
ilpt5     limit     i(gklpt5), 0.0001, 0.5   ; LIMIT LOOP TIME PARAMETER - ESSENTIALLY TO PREVENT VALUES OF ZERO BEING GIVEN TO THE OPCODE WHICH WOULD BE BAD
ilpt6     limit     i(gklpt6), 0.0001, 0.5   ; LIMIT LOOP TIME PARAMETER - ESSENTIALLY TO PREVENT VALUES OF ZERO BEING GIVEN TO THE OPCODE WHICH WOULD BE BAD
krvt1     limit     gkrvt1, 0.01, 20         ; LIMIT REVERB TIME PARAMETER - ESSENTIALLY TO PREVENT VALUES OF ZERO BEING GIVEN TO THE OPCODE WHICH WOULD BE BAD
krvt2     limit     gkrvt2, 0.01, 20         ; LIMIT REVERB TIME PARAMETER - ESSENTIALLY TO PREVENT VALUES OF ZERO BEING GIVEN TO THE OPCODE WHICH WOULD BE BAD
krvt3     limit     gkrvt3, 0.01, 20         ; LIMIT REVERB TIME PARAMETER - ESSENTIALLY TO PREVENT VALUES OF ZERO BEING GIVEN TO THE OPCODE WHICH WOULD BE BAD
krvt4     limit     gkrvt4, 0.01, 20         ; LIMIT REVERB TIME PARAMETER - ESSENTIALLY TO PREVENT VALUES OF ZERO BEING GIVEN TO THE OPCODE WHICH WOULD BE BAD
krvt5     limit     gkrvt5, 0.01, 20         ; LIMIT REVERB TIME PARAMETER - ESSENTIALLY TO PREVENT VALUES OF ZERO BEING GIVEN TO THE OPCODE WHICH WOULD BE BAD
krvt6     limit     gkrvt6, 0.01, 20         ; LIMIT REVERB TIME PARAMETER - ESSENTIALLY TO PREVENT VALUES OF ZERO BEING GIVEN TO THE OPCODE WHICH WOULD BE BAD
a1        comb      gaRvbSend, krvt1, ilpt1  ; COMB FILTER 1
a2        comb      gaRvbSend, krvt2, ilpt2  ; COMB FILTER 2
a3        comb      gaRvbSend, krvt3, ilpt3  ; COMB FILTER 3
a4        comb      gaRvbSend, krvt4, ilpt4  ; COMB FILTER 4
aSum      sum       a1, a2, a3, a4           ; MIX THE OUTPUT FROM THE FOUR COMB FILTERS
a5        alpass    aSum, krvt5, ilpt5       ; SEND THE MIXED OUTPUT INTO THE FIRST ALLPASS FILTER
aRvb      alpass    a5, krvt6, ilpt6         ; SEND THE OUTPUT OF THE FIRST ALLPASS FILTER INTO THE SECOND ALLPASS FILTER
          rireturn                           ; RETURN FROM REINITIALIZATION PASS (IF APPLICABLE)
amix      ntrpol    aRvb, gaRvbSend, gkmix   ; CREATE A MIX BETWEEN THE WET AND DRY SIGNALS. CONTROLLABLE BY THE USER FROM AN ON SCREEN SLIDER
          outs      (amix*0.7)*.03, (amix*0.7)*.03 ; SEND WET/DRY MIX AUDIO TO OUTPUTS
          clear     gaRvbSend                ; CLEAR GLOBAL AUDIO VARIABLES
          endin

          instr     3                        ; ACTIVATE PRESETS
; UPDATE FLTK VALUATORS WITH VALUES RECEIVED VIA P-FIELDS

          endin
</CsInstruments>
<CsScore>
i "tables" 0    36
i 2        0.01 36  ; REVERB INSTRUMENT

i 1 0 14
</CsScore>
</CsoundSynthesizer>
