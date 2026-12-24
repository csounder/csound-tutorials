<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-sndwarp-table.csd: sndwarp
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         16
nchnls    =         2
0dbfs     =         1

; FLTK INTERFACE CODE
; LABEL     | WIDTH | HEIGHT | X | Y

; BORDERS    TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

; BORDERS    TYPE | FONT | SIZE | WIDTH | HEIGHT | X |  Y
; TEXT BOXES                 TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y
; SWITCHES                            ON | OFF | TYPE | WIDTH | HEIGHT | X | Y | OPCODE
gkMIDItoWindow init      0                                  ; Window
gkMIDItoPitch init      1                                   ; Pitch

; NUMBER DISPLAY BOXES  WIDTH | HEIGHT | X | Y

; SWITCHES                                               ON | OFF | TYPE | WIDTH | HEIGHT | X | Y | OPCODE | INS | STARTTIM | DUR
gkOnOff   init      1                                       ; On/Off(MIDI)

; COUNTERS       MIN | MAX | STEP1 | STEP2 | TYPE | WIDTH | HEIGHT | X  |  Y | OPCODE
gkolap    init      8                                       ; Number of Overlaps, 1 to 200
gkmode    init      0                                       ; 0-Warp 1-Pointer, 0 to 1
gkwfn     init      1                                       ; Grain Envelope, 1 to 6
gkinput   init      3                                       ; Sound File Input, 1 to 3
; TEXT BOXES                       TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

; SLIDERS                MIN | MAX | EXP | TYPE |   DISP   | WIDTH | HEIGHT | X   | Y
gkamp     init      0.3                                     ; Amplitude (Portamento Applied), 0 to 1
gkptr     init      .1                                      ; Pointer (Portamento Applied), 0 to 1
gkstretch init      5                                       ; Stretch Factor, 1 to 50
gkpch     init      1                                       ; Pitch (Portamento Applied), 0.01 to 8
gkwsize   init      1500                                    ; Window Size (i-rate), 1 to 40000
gkrnd     init      1000                                    ; Randomization Factor (i-rate), 0 to 10000
gkbeg     init      0                                       ; Inskip into Source Sound File (i-rate), 0 to 1
gkporttime init      0.02                                   ; Portamento Amount, 0 to 1
gkAtt     init      0.05                                    ; Attack Time, 0.05 to 10
gkRel     init      0.05                                    ; Release, 0.05 to 10
; INITIALISATION OF SLIDERS AND COUNTERS

; INSTRUCTIONS AND INFO PANEL

; TEXT BOXES            TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

; RECORD OUTPUT PANEL
; BUTTONS                         LABEL       | ON | OFF | TYPE | WIDTH | HEIGHT | X | Y | OPCODE | INS | STARTTIM | DUR
gkfileopen init      0                                      ; File Open
gkrecord  init      0                                       ; Record

garecL    init      0                                       ; INITIALIZE RECORD SIGNAL AUDIO VARIABLE LEFT CHANNEL (TO ZERO / SILENCE)
garecR    init      0                                       ; INITIALIZE RECORD SIGNAL AUDIO VARIABLE LEFT CHANNEL (TO ZERO / SILENCE)

; END OF FLTK INTERFACE CODE
; THE SOUND FILES USED IN THE GRANULATION
; NUM | INIT_TIME | SIZE | GEN_ROUTINE | FILE_PATH          | IN_SKIP | FORMAT | CHANNEL
gifile1L  ftgen     0, 0, 524288, 1, "AndItsAll.wav", 0, 4, 1
gifile2L  ftgen     0, 0, 524288, 1, "loop.wav", 0, 4, 1
gifile3L  ftgen     0, 0, 1048576, 1, "ClassicalGuitar.wav", 0, 4, 1
gifile1R  ftgen     0, 0, 524288, 1, "AndItsAll.wav", 0, 4, 1 ; MONO FILE SO USE LEFT CHANNEL AGAIN
gifile2R  ftgen     0, 0, 524288, 1, "loop.wav", 0, 4, 1    ; MONO FILE SO USE LEFT CHANNEL AGAIN
gifile3R  ftgen     0, 0, 1048576, 1, "ClassicalGuitar.wav", 0, 4, 2 ; STEREO FILE SO USE RIGHT CHANNEL
; GRAIN ENVELOPE WINDOW FUNCTION TABLES:
giwfn1    ftgen     0, 0, 131072, 9, .5, 1, 0               ; HALF SINE
giwfn2    ftgen     0, 0, 131072, 7, 0, 3072, 1, 128000, 0  ; PERCUSSIVE - STRAIGHT SEGMENTS
giwfn3    ftgen     0, 0, 131072, 5, .001, 3072, 1, 128000, 0.001 ; PERCUSSIVE - EXPONENTIAL SEGMENTS
giwfn4    ftgen     0, 0, 131072, 7, 0, 1536, 1, 128000, 1, 1536, 0 ; GATE - WITH ANTI-CLICK RAMP UP AND RAMP DOWN SEGMENTS
giwfn5    ftgen     0, 0, 131072, 7, 0, 128000, 1, 3072, 0  ; REVERSE PERCUSSIVE - STRAIGHT SEGMENTS
giwfn6    ftgen     0, 0, 131072, 5, .001, 128000, 1, 3072, 0.001 ; REVERSE PERCUSSIVE - EXPONENTIAL SEGMENTS
          instr     1
iMIDIActiveValue =         1                                ; IF MIDI ACTIVATED
iMIDIflag =         (p4 > 0 ? 1 : 0)                        ; IF FLTK ACTIVATED
icps      =         (p4 > 0 ? cpsmidinn(p4) : 220)          ; READ MIDI PITCH VALUES - THIS VALUE CAN BE MAPPED TO GRAIN DENSITY AND/OR PITCH DEPENDING ON THE SETTING OF THE MIDI MAPPING SWITCHES
          if gkOnOff=0&&iMIDIflag=0 then                    ; SENSE FLTK ON/OFF SWITCH & WHETHER THIS IS A MIDI NOTE ITS STATUS WILL BE IGNORED
          turnoff                                           ; TURNOFF THIS INSTRUMENT IMMEDIATELY
          endif
kSwitch   changed   gkolap, gkmode, gkwsize, gkrnd, gkwfn, gkbeg, gkinput ; IF ANY OF THE INPUT VARIABLES CHANGE GENERATE A MOMETARY '1' TRIGGER AT THE OUTPUT
          if kSwitch=1 then                                 ; IF ANY OF THE INPUT VARIABLES ABOVE HAVE CHANGED SINCE THE PREVIOUS K-RATE PASS...
          reinit    START                                   ; BEGIN A REINITIALISATION PASS FROM LABEL NAMED 'START'
          endif                                             ; END OF CONDITIONAL BRANCH
START:                                                      ; LABEL CALLED 'START'
kporttime linseg    0, 0.1, 1                               ; USE OF A RAMPING UP ENVELOPE PREVENTS GLIDING PARAMETERS EACH TIME A NOTE IS RESTARTED
kporttime =         kporttime * gkporttime                  ; FLTK SLIDER FOR PORTAMENTO TIME MULTIPLIED TO kporttime FUNCTION
          if iMIDIflag=1&&gkMIDItoPitch=1 then              ; IF THIS IS A MIDI ACTIVATED NOTE AND MIDI-TO-PITCH SWITCH IS ON...
kpch      =         icps/cpsoct(8)                          ; MAP TO MIDI NOTE VALUE TO PITCH (CONVERT TO RATIO: MIDDLE C IS POINT OF UNISON)
          else                                              ; OTHERWISE...
kpch      portk     gkpch, kporttime                        ; PORTAMENTO APPLIED TO PARAMETER TO SMOOTH CHANGES
          endif                                             ; END OF THIS CONDITIONAL BRANCH
          if iMIDIflag=1&&i(gkMIDItoWindow)=1 then          ; IF THIS IS A MIDI ACTIVATED NOTE AND MIDI-TO-PITCH SWITCH IS ON...
iwsize    =         sr/icps
          else                                              ; OTHERWISE...
iwsize    =         i(gkwsize)                              ; WINDOW SIZE (CONVERTED TO I-RATE)
          endif                                             ; END OF THIS CONDITIONAL BRANCH
kptr      portk     gkptr, kporttime                        ; PORTAMENTO APPLIED TO PARAMETER TO SMOOTH CHANGES
kamp      portk     gkamp, kporttime                        ; PORTAMENTO APPLIED TO PARAMETER TO SMOOTH CHANGES
isfnL     =         gifile1L + i(gkinput) - 1               ; SOURCE SOUND FILE FUNCTION TABLE
isfnR     =         gifile1R + i(gkinput) - 1               ; SOURCE SOUND FILE FUNCTION TABLE
iwfn      =         giwfn1 + i(gkwfn) - 1                   ; WINDOW FUNCTION
ilen      =         nsamp(isfnL) / sr                       ; DURATION (IN SECONDS) OF THE SOURCE SOUND FILE IS DERIVED
imode     =         i(gkmode)                               ; ENTER WARP MODE: 1=POINTER / 0=PLAYBACK SPEED WARP
ibeg      =         i(gkbeg)                                ; INSKIP (0=BEGINNING OF FILE)
iolap     =         i(gkolap)                               ; NUMBER OF OVERLAPS (CONVERTED TO I-RATE)
kptr      =         kptr*ilen                               ; DERIVE POINTER POSITION RELATIVE TO THE ACTUAL DURATION OF THE FILE USED
kptr      limit     kptr, 0, ilen-((iwsize+i(gkrnd))/sr)
irnd      =         i(gkrnd)                                ; RANDOMIZATION OF WINDOW SIZE
kwarp     =         (imode == 0 ? gkstretch : kptr )        ; CHOOSE WHETHER TO USE 'STRETCH FACTOR' OR 'POINTER POSITION'
; ACCORDING TO THE STATUS OF 'imode'
apch      interp    kpch                                    ; interpolating pitch transposition control to a-rate improves sound quality whenever this control is modulated
asigL     sndwarp   kamp, kwarp, apch, isfnL, ibeg, iwsize, irnd, iolap, iwfn, imode
asigR     sndwarp   kamp, kwarp, apch, isfnR, ibeg, iwsize, irnd, iolap, iwfn, imode
          rireturn
aenv      expsegr   0.0001, i(gkAtt), 1, i(gkRel), 0.0001   ; CLOUD AMPLITUDE ENVELOPE
asigL     =         asigL * aenv                            ; APPLY AMPLITUDE ENVELOPE
asigR     =         asigR * aenv                            ; APPLY AMPLITUDE ENVELOPE
garecL    =         garecL + asigL                          ; ADD GRANULAR SYNTHESIS SIGNAL TO GLOBAL AUDIO RECORD SIGNAL VARIABLE
garecR    =         garecR + asigR                          ; ADD GRANULAR SYNTHESIS SIGNAL TO GLOBAL AUDIO RECORD SIGNAL VARIABLE
          outs      asigL, asigR                            ; SEND AUDIO TO OUTPUTS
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
