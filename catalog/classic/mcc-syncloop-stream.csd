<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-syncloop-stream.csd: syncloop
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; FLTK INTERFACE CODE
; LABEL       | WIDTH | HEIGHT | X | Y
; BORDERS    TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

; TEXT BOXES                 TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y
; SWITCHES                            ON | OFF | TYPE | WIDTH | HEIGHT | X | Y | OPCODE
gkMIDItoDensity init      0                                 ; Density
gkMIDItoPitch init      1                                   ; Pitch: On

; SWITCHES                           ON | OFF | TYPE | WIDTH | HEIGHT | X | Y | OPCODE | INS | STARTTIM | DUR
gkOnOff   init      1                                       ; On/Off(MIDI)
gkfreeze  init      1                                       ; Freeze

; VALUE DISPLAY BOXES   LABEL | WIDTH | HEIGHT | X |  Y

; SLIDERS                    MIN |   MAX  | EXP | TYPE |  DISP    | WIDTH | HEIGHT | X | Y
gkamp     init      0.5                                     ; Amplitude, 0 to 1
gkfreq    init      40                                      ; Density grain per sec., 1 to 200
gkpitch   init      1                                       ; Pitch: Pitch, -2 to 2
gkprate   init      0.5                                     ; Progress rate, -2 to 2
gkgrsize  init      .05                                     ; Grain: Size, .001 to 1
gklstart  init      0                                       ; Loop start, 0 to 1
gklend    init      1                                       ; Loop end, 0 to 1
gkfreqOS  init      0                                       ; Grain: Density offset, 0 to 1
gksizeOS  init      0                                       ; Grain: Size random offset, 0 to 1
gknoloop  init      0                                       ; Loop Start & End, 0 to 1
gkAtt     init      0.05                                    ; Attack time, 0.05 to 10
gkRel     init      0.05                                    ; Release, 0.05 to 10
; COUNTERS     MIN | MAX | STEP1 | STEP2 | TYPE | WIDTH | HEIGHT | X |  Y  | OPCODE P1 P2  P3
gkwfn     init      1                                       ; Grain: Envelope, 1 to 6
gksfn     init      3                                       ; Source sound, 1 to 3
; TEXT BOXES                       TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

; INSTRUCTIONS AND INFO PANEL
; TEXT BOXES            TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

; RECORD OUTPUT PANEL
; BUTTONS                         LABEL       | ON | OFF | TYPE | WIDTH | HEIGHT | X | Y | OPCODE | INS | STARTTIM | DUR
gkfileopen init      0                                      ; File open
gkrecord  init      0                                       ; Record

; END OF FLTK INTERFACE CODE
; THE SOUND FILE USED IN THE GRANULATION
; NUM | INIT_TIME |  SIZE   | GEN_ROUTINE | FILE_PATH            | IN_SKIP | FORMAT | CHANNEL
gisfn1L   ftgen     0, 0, 0, 1, "AndItsAll.wav", 0, 4, 1    ; SYNCLOOP ACCEPTS DEFERRED SIZE (SIZE=0) FUNCTION TABLES
gisfn2L   ftgen     0, 0, 0, 1, "808loop.wav", 0, 4, 1
gisfn3L   ftgen     0, 0, 0, 1, "ClassicalGuitar.wav", 0, 4, 1
gisfn1R   ftgen     0, 0, 0, 1, "AndItsAll.wav", 0, 4, 1    ; MONO FILE SO USE LEFT CHANNEL AGAIN
gisfn2R   ftgen     0, 0, 0, 1, "808loop.wav", 0, 4, 1      ; MONO FILE SO USE LEFT CHANNEL AGAIN
gisfn3R   ftgen     0, 0, 0, 1, "ClassicalGuitar.wav", 0, 4, 2 ; STEREO FILE SO USE RIGHT CHANNEL
; WINDOWING FUNCTIONS USED TO DYNAMICALLY SHAPE THE GRAINS
; NUM | INIT_TIME | SIZE | GEN_ROUTINE | PARTIAL_NUM | STRENGTH | PHASE
; GRAIN ENVELOPE WINDOW FUNCTION TABLES:
giwfn1    ftgen     0, 0, 131072, 9, .5, 1, 0               ; HALF SINE
giwfn2    ftgen     0, 0, 131072, 7, 0, 3072, 1, 128000, 0  ; PERCUSSIVE - STRAIGHT SEGMENTS
giwfn3    ftgen     0, 0, 131072, 5, .001, 3072, 1, 128000, .001 ; PERCUSSIVE - EXPONENTIAL SEGMENTS
giwfn4    ftgen     0, 0, 131072, 7, 0, 1536, 1, 128000, 1, 1536, 0 ; GATE - WITH DE-CLICKING RAMP UP AND RAMP DOWN SEGMENTS
giwfn5    ftgen     0, 0, 131072, 7, 0, 128000, 1, 3072, 0  ; REVERSE PERCUSSIVE - STRAIGHT SEGMENTS
giwfn6    ftgen     0, 0, 131072, 5, .001, 128000, 1, 3072, .001 ; REVERSE PERCUSSIVE - EXPONENTIAL SEGMENTS
          instr     1
iporttime =         0.1
kporttime linseg    0, 0.01, iporttime, 1, iporttime
iMIDIActiveValue =         1                                ; IF MIDI ACTIVATED
iMIDIflag =         (p4 > 0 ? 1 : 0)                        ; IF FLTK ACTIVATED

icps      =         (p4 > 0 ? cpsmidinn(p4) : 220)          ; READ MIDI PITCH VALUES - THIS VALUE CAN BE MAPPED TO GRAIN DENSITY AND/OR PITCH DEPENDING ON THE SETTING OF THE MIDI MAPPING SWITCHES
          if gkOnOff=0&&iMIDIflag=0 then                    ; SENSE FLTK ON/OFF SWITCH & WHETHER THIS IS A MIDI NOTE ITS STATUS WILL BE IGNORED
          turnoff                                           ; TURNOFF THIS INSTRUMENT IMMEDIATELY
          endif
          if iMIDIflag=1&&gkMIDItoDensity=1 then            ; IF THIS IS A MIDI ACTIVATED NOTE AND MIDI-TO-DENSITY SWITCH IS ON...
kfreq     =         icps                                    ; MAP TO MIDI NOTE VALUE TO DENSITY
          else                                              ; OTHERWISE...
kfreq     portk     gkfreq, kporttime                       ; USE THE FLTK SLIDER VALUE
          endif                                             ; END OF THIS CONDITIONAL BRANCH
          if iMIDIflag=1&&gkMIDItoPitch=1 then              ; IF THIS IS A MIDI ACTIVATED NOTE AND MIDI-TO-PITCH SWITCH IS ON...
kpitch    =         icps/cpsoct(8)                          ; MAP TO MIDI NOTE VALUE TO PITCH (CONVERT TO RATIO: MIDDLE C IS POINT OF UNISON)
          else                                              ; OTHERWISE...
kpitch    portk     gkpitch, kporttime                      ; USE THE FLTK SLIDER VALUE
          endif                                             ; END OF THIS CONDITIONAL BRANCH
kSwitch   changed   gksfn, gkwfn                            ; GENERATE A MOMENTARY '1' PULSE IN OUTPUT 'kSwitch' IF ANY OF THE SCANNED INPUT VARIABLES CHANGE. (OUTPUT 'kSwitch' IS NORMALLY ZERO)
          if kSwitch=1 then                                 ; IF I-RATE VARIABLE IS CHANGED...
          reinit    UPDATE                                  ; BEGIN A REINITIALISATION PASS IN ORDER TO EFFECT THIS CHANGE. BEGIN THIS PASS AT LABEL ENTITLED 'UPDATE' AND CONTINUE UNTIL rireturn OPCODE
          endif                                             ; END OF CONDITIONAL BRANCHING
UPDATE:                                                     ; LABEL
ktrigloop changed   gknoloop                                ; IF FLTK SLIDER 'Loop Start & End' IS MOVED GENERATE A MOMENTARY '1'

isfnL     =         gisfn1L + i(gksfn) - 1                  ; FUNCTION TABLE NUMBER FOR SOURCE SOUND FILE IS DERIVED
isfnR     =         gisfn1R + i(gksfn) - 1                  ; FUNCTION TABLE NUMBER FOR SOURCE SOUND FILE IS DERIVED
iwfn      =         giwfn1 + i(gkwfn) - 1                   ; FUNCTION TABLE NUMBER FOR WINDOWING FUNCTION IS DERIVED
ilen      =         nsamp(isfnL)/sr                         ; LENGTH OF THE SOURCE SOUND FILE
iolaps    =         1000                                    ; NUMBER OF ALLOWED OVERLAPS - BEST JUST TO GIVE THIS A LARGE CONSTANT VALUE
kfreqOS   rand      gkfreqOS                                ; kfreqOS IS A K-RATE RANDOM NUMBER WITHIN THE RANGE -gkfreqOS TO gkfreqOS
kfreqOS   =         kfreqOS * gkfreq                        ; kfreqOS IS REDEFINED RELATIVE TO THE CURRENT VALUE OF gkfreq
kgrsizeOS gauss     gksizeOS                                ; kgrsizeOS IS A K-RATE GAUSSIAN RANDOM NUMBER WITHIN THE RANGE -gksizeOS TO gksizeOS
kgrsizeOS =         kgrsizeOS * gkgrsize                    ; kgrsizeOS IS REDEFINED RELATIVE TO THE CURRENT VALUE OF gkgrsize
asigL     syncloop  gkamp, kfreq+kfreqOS, kpitch, gkgrsize+kgrsizeOS, gkprate*gkfreeze, gklstart*ilen, gklend*ilen, isfnL, iwfn, iolaps ; LEFT CHANNEL GRANULAR SYNTHESIS
asigR     syncloop  gkamp, kfreq+kfreqOS, kpitch, gkgrsize+kgrsizeOS, gkprate*gkfreeze, gklstart*ilen, gklend*ilen, isfnR, iwfn, iolaps ; RIGHT CHANNEL GRANULAR SYNTHESIS
aenv      expsegr   0.0001, i(gkAtt), 1, i(gkRel), 0.0001   ; CLOUD AMPLITUDE ENVELOPE
          outs      asigL*aenv, asigR*aenv                  ; SEND AUDIO TO OUTPUTS
          rireturn                                          ; DENOTES THE END OF A REINITIALISATION PASS
          endin

          instr     99                                      ; RECORDING INSTRUMENT
          if gkrecord=1 then                                ; IF 'Record' switch is on...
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
