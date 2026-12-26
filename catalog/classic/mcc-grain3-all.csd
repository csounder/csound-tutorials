<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-grain3-all.csd: grain3 with Every Option
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; FLTK INTERFACE CODE
; LABEL | WIDTH | HEIGHT | X | Y
; BORDERS    TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

; SWITCHES                              ON | OFF | TYPE | WIDTH | HEIGHT | X | Y | OPCODE | INS | STARTTIM | IDUR
gkOnOff   init      1                                     ; On/Off(MIDI)
gkSyncCPS init      0                                     ; Sync Start Phase to CPS
gkIntegerLoc init      0                                  ; Start All Grains at Integer Location
gkLessZero init      0                                    ; Ignore Grains Starting at Phase<0
gkInterp  init      8                                     ; Interpolate Window
gkNoInterp init      0                                    ; No interpolate waveform
gkFreqCont init      0                                    ; Continual Freq. Modification
gkSkipInit init      0                                    ; Skip Initialisation
gkMIDIToPch init      0                                   ; MIDI to Pitch
gkMIDIToDens init      0                                  ; MIDI to Density
gkfreeze  init      0                                     ; Freeze

; NUMBER DISPLAY BOXES  WIDTH | HEIGHT | X | Y

; SLIDERS          MIN     |    MAX    | EXP | TYPE |   DISP   | WIDTH | HEIGHT | X   | Y
gkamp     init      0.25                                  ; Amplitude, 0 to 1
gkdur     init      .25                                   ; Grain: Duration ms., .001 to 1
gkpch     init      1                                     ; Pitch: Pitch, -4 to 2
gkfmd     init      0                                     ; Pitch: Offset, 0 to 2
gkdens    init      100                                   ; Density, 1 to 500
gkphs     init      0.45
gkspd     init      1                                     ; Speed, -2 to 2
gkpmd     init      0.0055                                ; Grain: Phase random offset, 0 to 1
gkfrpow   init      0.000001                              ; Distribution of Random Frequency Variation, -2 to 2
gkprpow   init      0                                     ; Distribution of Random Phase Variation, -2 to 2
gkseedL   init      0                                     ; , 0 to 2147483646
gkseedR   init      0                                     ; Seed value L/R, 0 to 2147483646
gkDensRnd init      0                                     ; Density randomize amount, 0 to 10
gkAtt     init      0.05                                  ; Attack time, 0.05 to 10
gkRel     init      0.05                                  ; Release, 0.05 to 10
; FLsetAlign ialign, ihandle

; COUNTERS           MIN | MAX | STEP1 | STEP2 | TYPE | WIDTH | HEIGHT | X | Y | OPCODE
gkmaxolap init      600                                   ; Maximum overlaps, 1 to 1000
gkwfn     init      1                                     ; Grain: Envelope, 1 to 6
gksfn     init      1                                     ; Sound file input, 1 to 3
; gkPhsMode, ihPhsMode FLcount  "Grain Phase Mode 0=Manual 1=Speed_Control",  1,      3,    1,     100,     2,    150,     25,    50,300,   -1
; GENERAL_TEXT_SETTINGS   isize, ifont, ialign, ired, igreen, iblue

; FLBUTBANK  TYPE | NUMX | NUMY | WIDTH | HEIGHT | X | Y | IOPCODE | P1 | P2 | P3
gkPhsMode init      0
; GENERAL_TEXT_SETTINGS   isize, ifont, ialign, ired, igreen, iblue
; TEXT BOXES      TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

; TEXT BOXES                                              TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

; INITIAL VALUES OF SLIDERS
; OPCODE  VALUE | HANDLE

; INSTRUCTIONS AND INFO PANEL

; TEXT BOXES            TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

; RECORD OUTPUT PANEL
; BUTTONS                         LABEL       | ON | OFF | TYPE | WIDTH | HEIGHT | X | Y | OPCODE | INS | STARTTIM | DUR
gkfileopen init      0                                    ; File open
gkrecord  init      0                                     ; Record

; END OF FLTK INTERFACE CODE
; THE SOUND FILES USED IN THE GRANULATION
; NUM | INIT_TIME | SIZE | GEN_ROUTINE | FILE_PATH          | IN_SKIP | FORMAT | CHANNEL
gifile1L  ftgen     0, 0, 524288, 1, "AndItsAll.wav", 0, 4, 1
gifile2L  ftgen     0, 0, 524288, 1, "loop.wav", 0, 4, 1
gifile3L  ftgen     0, 0, 1048576, 1, "ClassicalGuitar.wav", 0, 4, 1
gifile1R  ftgen     0, 0, 524288, 1, "AndItsAll.wav", 0, 4, 1 ; MONO FILE SO USE LEFT CHANNEL AGAIN
gifile2R  ftgen     0, 0, 524288, 1, "loop.wav", 0, 4, 1  ; MONO FILE SO USE LEFT CHANNEL AGAIN
gifile3R  ftgen     0, 0, 1048576, 1, "ClassicalGuitar.wav", 0, 4, 2 ; STEREO FILE SO USE RIGHT CHANNEL
; GRAIN ENVELOPE WINDOW FUNCTION TABLES:
giwfn1    ftgen     0, 0, 512, 20, 2                      ; HANNING WINDOW
giwfn2    ftgen     0, 0, 512, 7, 0, 12, 1, 500, 0        ; PERCUSSIVE - STRAIGHT SEGMENTS
giwfn3    ftgen     0, 0, 512, 5, 0.001, 12, 1, 500, 0.001 ; PERCUSSIVE - EXPONENTIAL SEGMENTS
giwfn4    ftgen     0, 0, 512, 7, 0, 6, 1, 500, 1, 6, 0   ; GATE - WITH ANTI-CLICK RAMP UP AND RAMP DOWN SEGMENTS
giwfn5    ftgen     0, 0, 512, 7, 0, 500, 1, 12, 0        ; REVERSE PERCUSSIVE - STRAIGHT SEGMENTS
giwfn6    ftgen     0, 0, 512, 5, 0.001, 500, 1, 12, 0.001 ; REVERSE PERCUSSIVE - EXPONENTIAL SEGMENTS

          opcode    Grain3b, a, kkkkkkiiikkiiik
kpch, kphs, kfmd, kpmd, kdur, kdens, imaxovr, isfn, iwfn, kfrpow, kprpow, iseed, imode, iPhsMode, kDensRnd xin
kpch      =         (iPhsMode==1?kpch-kphs : kpch)          ; IF 'SPEED CONTROL' GRAIN PHASE MODE IS SELECTED COMPENSATE PITCH TO CORRECT FOR UNWANTED TRANSPOSITIONS
kpitch    =         (sr*(kpch))/ftlen(isfn)               ; MATHEMATICALLY REINTERPRET USER INPUTTED PITCH RATIO VALUE INTO A FORMAT THAT IS USABLE AS AN INPUT ARGUMENT BY THE grain3 OPCODE - ftlen(x) FUNCTION RETURNS THE LENGTH OF A FUNCTION TABLE (no. x), REFER TO MANUAL FOR MORE INFO.
kfmd      =         (sr*(kfmd*kpch))/ftlen(isfn)
; IF 'SPEED CONTROL' GRAIN PHASE MODE HAS BEEN CHOSEN CREATE A MOVING PHASE ACCORDING TO SPEED RATIO (gkspd)
          if iPhsMode==1 then
kphs      phasor    kphs/(nsamp(isfn)/sr)
          endif
kphs      =         kphs*(nsamp(isfn)/ftlen(isfn))        ; MATHEMATICALLY REINTERPRET USER INPUTTED PHASE VALUE INTO A FORMAT THAT IS USABLE AS AN INPUT ARGUMENT BY THE grain3 OPCODE
kDensRnd  exprand   kDensRnd                              ; CREATE A RANDOM OFFSET FACTOR THAT WILL BE APPLIED TO FOR DENSITY
kdens     =         kdens * (1 + kDensRnd)                ; DENSITY VALUE IS OFFSET BY RANDOM FACTOR
asig      grain3    kpitch, kphs, kfmd, kpmd, kdur, kdens, imaxovr, isfn, iwfn, kfrpow, kprpow, iseed, imode
          xout      asig
          endop
          instr     1
kporttime linseg    0, 0.001, 0.1                         ; CREATE A VARIABLE FUNCTION THAT RAPIDLY RAMPS UP TO A SET VALUE
iMIDIActiveValue =         1                              ; IF MIDI ACTIVATED
iMIDIflag =         (p4 > 0 ? 1 : 0)                      ; IF FLTK ACTIVATED
icps      =         (p4 > 0 ? cpsmidinn(p4) : 220)        ; READ MIDI PITCH VALUES - THIS VALUE CAN BE MAPPED TO GRAIN DENSITY AND/OR PITCH DEPENDING ON THE SETTING OF THE MIDI MAPPING SWITCHES
          if gkOnOff=0&&iMIDIflag=0 then                  ; SENSE FLTK ON/OFF SWITCH & WHETHER THIS IS A MIDI NOTE ITS STATUS WILL BE IGNORED
          turnoff                                         ; TURNOFF THIS INSTRUMENT IMMEDIATELY
          endif                                           ; END OF THIS CONDITIONAL BRANCH
          if iMIDIflag=1&&gkMIDIToPch=1 then              ; IF THIS IS A MIDI ACTIVATED NOTE AND MIDI-TO-PITCH SWITCH IS ON...
kpch      =         icps/cpsoct(8)                        ; MAP TO MIDI NOTE VALUE TO PITCH (CONVERT TO RATIO: MIDDLE C IS POINT OF UNISON)
          else                                            ; OTHERWISE...
kpch      portk     gkpch, kporttime                      ; USE THE FLTK SLIDER VALUE
          endif                                           ; END OF THIS CONDITIONAL BRANCH
          if iMIDIflag=1&&gkMIDIToDens=1 then             ; IF THIS IS A MIDI ACTIVATED NOTE AND MIDI-TO-PITCH SWITCH IS ON...
kdens     =         icps                                  ; MAP TO MIDI NOTE VALUE TO GRAIN DENSITY
          else                                            ; OTHERWISE...
kdens     portk     gkdens, kporttime                     ; PORTAMENTO IS APPLIED TO SMOOTH VALUE CHANGES VIA THE FLTK SLIDERS
          endif                                           ; END OF THIS CONDITIONAL BRANCH
kSwitch   changed   gkPhsMode, gkmaxolap, gkseedL, gkseedR, gkSyncCPS, gkIntegerLoc, gkLessZero, gkInterp, gkNoInterp, \
                      gkFreqCont, gkFreqCont, gkSkipInit, gkwfn, gksfn
          if kSwitch=1 then                               ; IF I-RATE VARIABLE CHANGE TRIGGER IS '1'...
          reinit    START                                 ; BEGIN A REINITIALISATION PASS FROM LABEL 'START'
          endif
START:
isfnL     =         gifile1L + i(gksfn) - 1               ; SOURCE SOUND/WAVEFORM FUNCTION TABLE
isfnR     =         gifile1R + i(gksfn) - 1               ; SOURCE SOUND/WAVEFORM FUNCTION TABLE
iwfn      =         giwfn1 + i(gkwfn) - 1
kphs      =         (gkPhsMode==1?gkspd*(1-gkfreeze) : gkphs) ; CHOOSE 'MANUAL PHASE' OR 'SPEED' ACCORDING TO GRAIN PHASE MODE SELECTED
aSigL     Grain3b   kpch, kphs, gkfmd, gkpmd, gkdur, kdens, i(gkmaxolap), isfnR, iwfn, gkfrpow, gkprpow, i(gkseedR), \
                      i(gkSyncCPS) + i(gkIntegerLoc) + i(gkLessZero) + i(gkInterp) + i(gkNoInterp) + i(gkFreqCont) + i(gkFreqCont) + i(gkSkipInit), i(gkPhsMode), gkDensRnd
aSigR     Grain3b   kpch, kphs, gkfmd, gkpmd, gkdur, kdens, i(gkmaxolap), isfnR, iwfn, gkfrpow, gkprpow, i(gkseedR), \
                      i(gkSyncCPS) + i(gkIntegerLoc) + i(gkLessZero) + i(gkInterp) + i(gkNoInterp) + i(gkFreqCont) + i(gkFreqCont) + i(gkSkipInit), i(gkPhsMode), gkDensRnd
          rireturn                                        ; RETURN TO PERFORMANCE TIME PASSES
aenv      expsegr   0.0001, i(gkAtt), 1, i(gkRel), 0.0001 ; CLOUD AMPLITUDE ENVELOPE
          outs      (aSigL  * gkamp * aenv)*1.6, (aSigR  * gkamp * aenv)*1.6 ; SEND AUDIO TO OUTPUTS
          endin

          instr     2                                     ; UPDATE FLTK SLIDERS FROM MIDI CONTROLLER VALUES
; MIDI CONTROLLER SYNCHRONISATION

; NAME    NUM MIN MAX
kphs      ctrl7     1, 1, 0, 1
ktrigphs  changed   kphs
kphs      scale     kphs, 1, 0
          endin

          instr     99                                    ; RECORDING INSTRUMENT
          if gkrecord=1 then                              ; IF 'Record' SWITCH IS ON...
aL, aR    monitor
; OPCODE FILENAME         | FORMAT | OUT1  | OUT2 etc...
          endif                                           ; END OF THIS CONDITIONAL BRANCH
          endin
</CsInstruments>
<CsScore>
i 2 0 36  ; UPDATE FLTK SLIDERS FROM MIDI CONTROLLER VALUES
; a MIDI keyboard can play instrument 1: p4 = MIDI key, p5 = velocity
i 1 0 14 0 0
</CsScore>
</CsoundSynthesizer>
