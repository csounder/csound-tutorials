<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-grain-basic.csd: grain
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; FLTK INTERFACE CODE

; LABEL   | WIDTH | HEIGHT | X | Y

; BORDERS    TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

; SWITCHES                              ON | OFF | TYPE | WIDTH | HEIGHT | X | Y | OPCODE | INS | STARTTIM | IDUR
gkOnOff   init      1                               ; On/Off(MIDI)
gkgrnd    init      0                               ; Pointer random/static
gkMIDIToPch init      0                             ; MIDI to Pitch
gkMIDIToDens init      0                            ; MIDI to Density

; NUMBER DISPLAY BOXES  WIDTH | HEIGHT | X | Y

; SLIDERS         MIN     |  MAX  | EXP | TYPE |   DISP   | WIDTH | HEIGHT | X   | Y
gkamp     init      0.05                            ; Amplitude, 0 to 1
gkdur     init      .25
gkratio   init      1
gkcps     init      cpsoct(8)
gkfmd     init      0                               ; Pitch randomization, 0 to .3
gkdens    init      20
gkDensRnd init      0                               ; Density randomize amount, 0 to 10
gkampoff  init      0                               ; Amplitude offset, 0 to 1
gkAtt     init      0.05                            ; Grain cloud envelope: Attack time, 0.05 to 10
gkRel     init      0.05                            ; Grain cloud envelope: Release, 0.05 to 10
gkRvbAmt  init      0.1                             ; Reverb: Level, 0 to 1
gkRvbSize init      0.85                            ; Reverb: Size, 0 to 1

; COUNTERS           MIN | MAX | STEP1 | STEP2 | TYPE | WIDTH | HEIGHT | X | Y | OPCODE
gkwfn     init      1                               ; Grain envelope, 1 to 6
gksfn     init      1                               ; Sound file input, 1 to 5

; TEXT BOXES                                              TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

; INITIAL VALUES OF SLIDERS
; OPCODE  VALUE | HANDLE

; INSTRUCTIONS AND INFO PANEL

; TEXT BOXES            TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

; RECORD OUTPUT PANEL

; BUTTONS                         LABEL       | ON | OFF | TYPE | WIDTH | HEIGHT | X | Y | OPCODE | INS | STARTTIM | DUR
gkfileopen init      0                              ; File open
gkrecord  init      0                               ; Record

garecL    init      0                               ; INITIALIZE RECORD SIGNAL AUDIO VARIABLE LEFT CHANNEL (TO ZERO / SILENCE)
garecR    init      0                               ; INITIALIZE RECORD SIGNAL AUDIO VARIABLE LEFT CHANNEL (TO ZERO / SILENCE)

; END OF FLTK INTERFACE CODE

; THE SOUND FILES USED IN THE GRANULATION
; NUM | INIT_TIME | SIZE | GEN_ROUTINE | FILE_PATH          | IN_SKIP | FORMAT | CHANNEL
gifile1L  ftgen     0, 0, 524288, 1, "AndItsAll.wav", 0, 4, 1
gifile2L  ftgen     0, 0, 524288, 1, "loop.wav", 0, 4, 1
gifile3L  ftgen     0, 0, 1048576, 1, "ClassicalGuitar.wav", 0, 4, 1

gifile1R  ftgen     0, 0, 524288, 1, "AndItsAll.wav", 0, 4, 1 ; MONO FILE SO USE LEFT CHANNEL AGAIN
gifile2R  ftgen     0, 0, 524288, 1, "loop.wav", 0, 4, 1 ; MONO FILE SO USE LEFT CHANNEL AGAIN
gifile3R  ftgen     0, 0, 1048576, 1, "ClassicalGuitar.wav", 0, 4, 2 ; STEREO FILE SO USE RIGHT CHANNEL

gisine    ftgen     0, 0, 4096, 10, 1               ; SINE WAVE
gibuzz    ftgen     0, 0, 2048, 11, 30, 1, 0.8      ; BUZZ WAVEFORM

giratio   ftgen     0, 0, 4096, -16, 0.125, 1024, 4, 4
gicps     ftgen     0, 0, 4096, -16, 50, 1024, 4, 2000

; GRAIN ENVELOPE WINDOW FUNCTION TABLES:
giwfn1    ftgen     0, 0, 512, 20, 2                ; HANNING WINDOW
giwfn2    ftgen     0, 0, 512, 7, 0, 12, 1, 500, 0  ; PERCUSSIVE - STRAIGHT SEGMENTS
giwfn3    ftgen     0, 0, 512, 5, 0.001, 12, 1, 500, 0.001 ; PERCUSSIVE - EXPONENTIAL SEGMENTS
giwfn4    ftgen     0, 0, 512, 7, 0, 6, 1, 500, 1, 6, 0 ; GATE - WITH ANTI-CLICK RAMP UP AND RAMP DOWN SEGMENTS
giwfn5    ftgen     0, 0, 512, 7, 0, 500, 1, 12, 0  ; REVERSE PERCUSSIVE - STRAIGHT SEGMENTS
giwfn6    ftgen     0, 0, 512, 5, 0.001, 500, 1, 12, 0.001 ; REVERSE PERCUSSIVE - EXPONENTIAL SEGMENTS

gaRvbSendL init      0
gaRvbSendR init      0

          instr     1
kporttime linseg    0, 0.001, 0.1                   ; CREATE A VARIABLE FUNCTION THAT RAPIDLY RAMPS UP TO A SET VALUE

iMIDIActiveValue =         1                        ; IF MIDI ACTIVATED
iMIDIflag =         (p4 > 0 ? 1 : 0)                ; IF FLTK ACTIVATED

icps      =         (p4 > 0 ? cpsmidinn(p4) : 220)  ; READ MIDI PITCH VALUES - THIS VALUE CAN BE MAPPED TO GRAIN DENSITY AND/OR PITCH DEPENDING ON THE SETTING OF THE MIDI MAPPING SWITCHES

          if gkOnOff=0&&iMIDIflag=0 then            ; SENSE FLTK ON/OFF SWITCH & CHECK THIS ISN'T A MIDI NOTE
          turnoff                                   ; TURNOFF THIS INSTRUMENT IMMEDIATELY
          endif                                     ; END OF THIS CONDITIONAL BRANCH

          if iMIDIflag=1&&gkMIDIToPch=1 then        ; IF THIS IS A MIDI ACTIVATED NOTE AND MIDI-TO-PITCH SWITCH IS ON...
kratio    =         icps/cpsoct(8)                  ; MAP TO MIDI NOTE VALUE TO RATIO VALUE (CONVERT TO RATIO: MIDDLE C IS POINT OF UNISON)
kcps      =         icps                            ; MAP MIDI NOTE VALUE TO CPS VALUE
          else                                      ; OTHERWISE...
kratio    portk     gkratio, kporttime              ; RATIO VALUE TAKEN FROM FLTK SLIDER
kcps      portk     gkcps, kporttime                ; CPS VALUE TAKEN FROM FLTK SLIDER
          endif                                     ; END OF THIS CONDITIONAL BRANCH

          if iMIDIflag=1&&gkMIDIToDens=1 then       ; IF THIS IS A MIDI ACTIVATED NOTE AND MIDI-TO-DENSITY SWITCH IS ON...
kdens     =         icps                            ; MAP TO MIDI NOTE VALUE TO GRAIN DENSITY
          else                                      ; OTHERWISE...
kdens     portk     gkdens, kporttime               ; PORTAMENTO IS APPLIED TO SMOOTH VALUE CHANGES VIA THE FLTK SLIDERS
          endif                                     ; END OF THIS CONDITIONAL BRANCH

kSwitch   changed   gkwfn, gksfn, gkgrnd
          if kSwitch=1 then                         ; IF I-RATE VARIABLE CHANGE TRIGGER IS '1'...
          reinit    START                           ; BEGIN A REINITIALISATION PASS FROM LABEL 'START'
          endif
START:

isfnL     =         gifile1L + i(gksfn) - 1         ; SOURCE SOUND/WAVEFORM FUNCTION TABLE
isfnR     =         gifile1R + i(gksfn) - 1         ; SOURCE SOUND/WAVEFORM FUNCTION TABLE
          if i(gksfn)=4 then
isfnL     =         gisine
isfnR     =         isfnL
          elseif i(gksfn)=5 then
isfnL     =         gibuzz
isfnR     =         isfnL
          endif
iwfn      =         giwfn1 + i(gkwfn) - 1

kDensRnd  exprand   gkDensRnd                       ; CREATE A RANDOM OFFSET FACTOR THAT WILL BE APPLIED TO FOR DENSITY
kdens     =         kdens * (1 + kDensRnd)          ; DENSITY VALUE IS OFFSET BY RANDOM FACTOR
imgdur    =         1                               ; MAXIMUM GRAIN DURATION

          if gksfn<=3 then                          ; IF INPUT TABLE FOR GRAINS IS A SOUND FILE...
kpitch    =         (sr*kratio)/ftlen(isfnL)
          else                                      ; OTHERWISE (WAVEFORM)...
kpitch    =         kcps
          endif

; THE AMPLITUDE OFFSET PARAMETER IS MODIFIED TO WHAT I THINK IS A SLIGHTLY MORE USEFUL ARRANGEMENT
aSigL     grain     gkamp, kpitch, kdens, -(gkampoff*gkamp), gkfmd, gkdur, isfnL, iwfn, imgdur, i(gkgrnd)
aSigR     grain     gkamp, kpitch, kdens, -(gkampoff*gkamp), gkfmd, gkdur, isfnR, iwfn, imgdur, i(gkgrnd)

          rireturn                                  ; RETURN TO PERFORMANCE TIME PASSES
aenv      expsegr   0.0001, i(gkAtt), 1, i(gkRel), 0.0001 ; CLOUD AMPLITUDE ENVELOPE
aSigL     =         aSigL * aenv                    ; SCALE AUDIO SIGNAL WITH FLTK AMPLITUDE SLIDER AND GRAIN CLOUD ENVELOPE
aSigR     =         aSigR * aenv                    ; SCALE AUDIO SIGNAL WITH FLTK AMPLITUDE SLIDER AND GRAIN CLOUD ENVELOPE
garecL    =         garecL + aSigL                  ; ADD GRANULAR SYNTHESIS SIGNAL TO GLOBAL AUDIO RECORD SIGNAL VARIABLE
garecR    =         garecR + aSigR                  ; ADD GRANULAR SYNTHESIS SIGNAL TO GLOBAL AUDIO RECORD SIGNAL VARIABLE
gaRvbSendL =         gaRvbSendL + (aSigL*gkRvbAmt)  ; ADD TO REVERB SEND VARIABLE (LEFT CHANNEL)
gaRvbSendR =         gaRvbSendR + (aSigR*gkRvbAmt)  ; ADD TO REVERB SEND VARIABLE (RIGHT CHANNEL)
          outs      aSigL*12, aSigR*12              ; SEND AUDIO TO OUTPUTS
          endin

          instr     2                               ; REVERB
aRvbL, aRvbR reverbsc  gaRvbSendL, gaRvbSendR, gkRvbSize, 10000
          outs      aRvbL*12, aRvbR*12
          clear     gaRvbSendL, gaRvbSendR
          endin

          instr     3                               ; UPDATE FLTK SLIDERS FROM MIDI CONTROLLER VALUES
; MIDI CONTROLLER SYNCHRONISATION

; NAME    NUM  MIN  MAX
kdur      ctrl7     1, 1, 0, 1
ktrigdur  changed   kdur
kdur      scale     kdur, 1, 0.001
kratio    ctrl7     1, 2, 0, 1
ktrigratio changed   kratio
kratio    scale     kratio, 4, 0.125
kcps      ctrl7     1, 3, 0, 1
ktrigcps  changed   kcps
kcps      scale     kcps, 5000, 1
kdens     ctrl7     1, 4, 0, 1
ktrigdens changed   kdens
kdens     scale     kdens, 500, 1
          endin

          instr     99                              ; RECORDING INSTRUMENT
          if gkrecord=1 then                        ; IF 'Record' SWITCH IS ON...
; OPCODE FILENAME         | FORMAT | OUT1  | OUT2 etc...
          endif                                     ; END OF THIS CONDITIONAL BRANCH
          clear     garecL, garecR                  ; CLEAR GLOBAL AUDIO RECORD VARIABLES
          endin
</CsInstruments>
<CsScore>
i 2 0 36  ; REVERB
i 3 0 36  ; SYNC MIDI AND FLTK
; a MIDI keyboard can play instrument 1: p4 = MIDI key, p5 = velocity
i 1 0 14 0 0
</CsScore>
</CsoundSynthesizer>
