<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-fog-grains.csd: FOG: Grains from a Recording
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; FLTK INTERFACE CODE
; LABEL | WIDTH | HEIGHT | X | Y
; BORDERS    TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

; TEXT BOXES                   TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

; COUNTERS       MIN | MAX | STEP1 | STEP2 | TYPE | WIDTH | HEIGHT | X | Y | OPCODE
gktransmode init      0                             ; Transposition mode, 0 to 1
; SWITCHES                             ON | OFF | TYPE | WIDTH | HEIGHT | X | Y | OPCODE | INS | STARTTIM | IDUR
gkOnOff   init      1                               ; On/Off(MIDI)
gkMIDIToTrans init      0                           ; MIDI to Transposition
gkMIDIToDens init      0                            ; MIDI to Density
gkTransToUnison init      0                         ; To unison

; GENERAL_TEXT_SETTINGS   SIZE | FONT |  ALIGN | RED | GREEN | BLUE
; BUTTON BANKS         TYPE | NUMX | NUMY | WIDTH | HEIGHT | X | Y | OPCODE
gkinput   init      0
; GENERAL_TEXT_SETTINGS   SIZE | FONT |  ALIGN | RED | GREEN | BLUE
; TEXT BOXES      TYPE | FONT | SIZE | WIDTH | HEIGHT | X  |  Y

; NUMBER DISPLAY BOXES  WIDTH | HEIGHT | X | Y

; SLIDERS                MIN | MAX | EXP | TYPE |     DISP   | WIDTH | HEIGHT | X   | Y
gkoct     init      0                               ; Octaviation index, 0 to 4
gktrans   init      1                               ; Transposition factor, -2 to 2
gkTransRnd init      0                              ; Transposition random, 0 to 1
gkdur     init      .1                              ; Grain duration, .01 to 2
gkris     init      .01                             ; Grain rise time, .001 to .2
gkdec     init      .01                             ; Grain decay time, .001 to .2
gkband    init      10                              ; Bandwidth (Grain Exponential Decay), 0 to 100
gkamp     init      0.2                             ; Amplitude, 0 to 1
gkporttime init      0.1                            ; Portamento amount, 0 to 1
gkPtrRnd  init      0                               ; Pointer randomness, 0 to 1
gkDensRnd init      0                               ; Density randomness, 0 to 3
gkBwRnd   init      0                               ; Bandwidth randomness, 0 to 3
gkAtt     init      0.05                            ; Attack time, 0.05 to 10
gkRel     init      0.05                            ; Release, 0.05 to 10
; NUMBER DISPLAY BOXES   WIDTH | HEIGHT | X | Y

; XY PANELS        MINX | MAXX | MINY | MAXY | EXPX | EXPY | DISPX | DISPY | WIDTH | HEIGHT | X | Y
gkptr     init      .3
gkdens    init      20

; INITIALISATION OF SLIDERS

; INSTRUCTIONS AND INFO PANEL

; TEXT BOXES            TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

; RECORD OUTPUT PANEL
; BUTTONS                         LABEL       | ON | OFF | TYPE | WIDTH | HEIGHT | X | Y | OPCODE | INS | STARTTIM | DUR
gkfileopen init      0                              ; File open
gkrecord  init      0                               ; Record

; END OF FLTK INTERFACE CODE
; THE SOUND FILES USED IN THE GRANULATION
; NUM | INIT_TIME | SIZE | GEN_ROUTINE | FILE_PATH          | IN_SKIP | FORMAT | CHANNEL
gifile1L  ftgen     0, 0, 524288, 1, "AndItsAll.wav", 0, 4, 1
gifile2L  ftgen     0, 0, 524288, 1, "loop.wav", 0, 4, 1
gifile3L  ftgen     0, 0, 1048576, 1, "ClassicalGuitar.wav", 0, 4, 1
gifile1R  ftgen     0, 0, 524288, 1, "AndItsAll.wav", 0, 4, 1 ; MONO FILE SO USE LEFT CHANNEL AGAIN
gifile2R  ftgen     0, 0, 524288, 1, "loop.wav", 0, 4, 1 ; MONO FILE SO USE LEFT CHANNEL AGAIN
gifile3R  ftgen     0, 0, 1048576, 1, "ClassicalGuitar.wav", 0, 4, 2 ; STEREO FILE SO USE RIGHT CHANNEL
; CURVE USED TO FORM ATTACK AND DECAY PORTIONS OF EACH GRAIN
; NUM | INIT_TIME | SIZE | GEN_ROUTINE |  PARTIAL_NUMBER_1 | STRENGTH_1 | PHASE_1 | DC_OFFSET_1
giattdec  ftgen     0, 0, 524288, 19, 0.5, 0.5, 270, 0.5 ; I.E. A RISING SIGMOID
          instr     1
kporttime linseg    0, 0.001, 1                     ; CREATE A VARIABLE FUNCTION THAT RAPIDLY RAMPS UP TO A SET VALUE
kporttime =         kporttime * gkporttime          ; FLTK SLIDER FOR PORTAMENTO TIME MULTIPLIED TO kporttime FUNCTION
iMIDIActiveValue =         1                        ; IF MIDI ACTIVATED
iMIDIflag =         (p4 > 0 ? 1 : 0)                ; IF FLTK ACTIVATED
icps      =         (p4 > 0 ? cpsmidinn(p4) : 220)  ; READ MIDI PITCH VALUES - THIS VALUE CAN BE MAPPED TO GRAIN DENSITY AND/OR PITCH DEPENDING ON THE SETTING OF THE MIDI MAPPING SWITCHES
          if gkOnOff=0&&iMIDIflag=0 then            ; SENSE FLTK ON/OFF SWITCH & WHETHER THIS IS A MIDI NOTE ITS STATUS WILL BE IGNORED
          turnoff                                   ; TURNOFF THIS INSTRUMENT IMMEDIATELY
          endif
          if iMIDIflag=1&&gkMIDIToTrans=1 then      ; IF THIS IS A MIDI ACTIVATED NOTE AND MIDI-TO-PITCH SWITCH IS ON...
ktrans    =         icps/cpsoct(8)                  ; MAP TO MIDI NOTE VALUE TO PITCH (CONVERT TO RATIO: MIDDLE C IS POINT OF UNISON)
          else                                      ; OTHERWISE...
ktrans    portk     gktrans, kporttime              ; USE THE FLTK SLIDER VALUE
          endif                                     ; END OF THIS CONDITIONAL BRANCH
          if iMIDIflag=1&&gkMIDIToDens=1 then       ; IF THIS IS A MIDI ACTIVATED NOTE AND MIDI-TO-PITCH SWITCH IS ON...
kdens     =         icps                            ; MAP TO MIDI NOTE VALUE TO GRAIN DENSITY
          else                                      ; OTHERWISE...
kdens     portk     gkdens, kporttime               ; PORTAMENTO IS APPLIED TO SMOOTH VALUE CHANGES VIA THE FLTK SLIDERS
          endif                                     ; END OF THIS CONDITIONAL BRANCH
kDensRnd  random    0, gkDensRnd                    ; DENSITY RANDOMNESS FUNCTION
kdens     =         kdens * (1 + kDensRnd)          ; APPLY RANDOMNESS
kTransRnd random    -gkTransRnd, gkTransRnd
ktrans    =         ktrans * (cpsoct(8+kTransRnd)/cpsoct(8))
kSwitch   changed   gktransmode, gkinput            ; GENERATE A MOMENTARY '1' PULSE IN OUTPUT 'kSwitch' IF ANY OF THE SCANNED INPUT VARIABLES CHANGE. (OUTPUT 'kSwitch' IS NORMALLY ZERO)
          if kSwitch=1 then                         ; IF I-RATE VARIABLE CHANGE TRIGGER IS '1'...
          reinit    START                           ; BEGIN A REINITIALISATION PASS FROM LABEL 'START'
          endif
START:
ifnSoundFileL =         gifile1L+i(gkinput)         ; FUNCTION TABLE NUMBER OF THE SOUND FILE THAT WILL BE GRANULATED
ifnSoundFileR =         gifile1R+i(gkinput)         ; FUNCTION TABLE NUMBER OF THE SOUND FILE THAT WILL BE GRANULATED
ifnRiseDecayShape =         giattdec                ; FUNCTION TABLE THAT DEFINES THE SHAPE OF THE ATTACK AND DECAY OF EACH GRAIN
kPtrRnd   random    -gkPtrRnd, gkPtrRnd             ; DETERMINE POINTER RANDOM FACTOR
kptr      =         gkptr + kPtrRnd                 ; ADD POINTER RANDOM FACTOR
kptr      wrap      kptr, 0, 1                      ; WRAP AROUND OUT OF RANGE POINTER VALUES
kptr      =         kptr * (nsamp(ifnSoundFileL)/ftlen(ifnSoundFileL)) ; KPTR VALUE IS RESCALED TO ACCOUNT FOR UNUSED SAMPLES
; IN THE FUNCTION TABLE
kBwRnd    random    0, gkBwRnd                      ; DETERMINE BANDWIDTH EANDOM FACTOR
kband     =         gkband * (1 + kBwRnd)           ; BANDWIDTH RANDOM FACTOR IS APPLIED
iNumOverLaps =         2000                         ; MAXIMUM NUMBER OF OVERLAPS (OVERESTIMATATION IS A GOOD IDEA HERE TO PREVENT CRASHES)
itotdur   =         3600                            ; JUST PUT A LARGE NUMBER HERE FOR REAL TIME - FOR NON-REAL TIME GIVE IT p3
kptr      portk     kptr, kporttime                 ; PORTAMENTO IS APPLIED TO SMOOTH VALUE CHANGES VIA THE FLTK SLIDERS
aptr      interp    kptr                            ; A NEW A-RATE VARIABLE (aptr) IS CREATED BASE ON kptr
; OPTIONAL->
aL        fog       gkamp, kdens, ktrans, aptr, gkoct, kband, gkris, gkdur, gkdec, iNumOverLaps, ifnSoundFileL, \
                      ifnRiseDecayShape, itotdur, 0, i(gktransmode), 1
aR        fog       gkamp, kdens, ktrans, aptr, gkoct, kband, gkris, gkdur, gkdec, iNumOverLaps, ifnSoundFileR, \
                      ifnRiseDecayShape, itotdur, 0, i(gktransmode), 1
aenv      expsegr   0.0001, i(gkAtt), 1, i(gkRel), 0.0001 ; CLOUD AMPLITUDE ENVELOPE
          rireturn                                  ; RETURN TO PERFORMANCE TIME PASSES
          outs      (aL * aenv)*7.1, (aR * aenv)*7.1
          endin

          instr     2                               ; SETS TRANSPOSITION SLIDER TO UNISON
          endin

          instr     99                              ; RECORDING INSTRUMENT
          if gkrecord=1 then                        ; IF 'Record' switch is on...
aL, aR    monitor
; OPCODE FILENAME               | FORMAT | OUT1  | OUT2 etc...
          endif
          endin
</CsInstruments>
<CsScore>
; a MIDI keyboard can play instrument 1: p4 = MIDI key, p5 = velocity
i 1 0 14 0 0
</CsScore>
</CsoundSynthesizer>
