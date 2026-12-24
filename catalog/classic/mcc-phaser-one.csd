<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-phaser-one.csd: phaser1
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; FLTK INTERFACE CODE
; LABEL      | WIDTH | HEIGHT | X | Y

; SWITCHES      ON | OFF | TYPE | WIDTH | HEIGHT | X | Y | OPCODE | INS | STARTTIM | DUR
gkOnOff   init      1                             ; On/Off(MIDI)
gkbal     init      0                             ; Balance

; GENERAL_TEXT_SETTINGS   SIZE | FONT |  ALIGN | RED | GREEN | BLUE

; BUTTON BANKS     TYPE | NUMX | NUMY | WIDTH | HEIGHT | X | Y | OPCODE | INS | STARTTIM | DUR
gkinput   init      0
; GENERAL_TEXT_SETTINGS   SIZE | FONT |  ALIGN | RED | GREEN | BLUE

; TEXT BOXES      TYPE | FONT | SIZE | WIDTH | HEIGHT | X |  Y

; VALUE_DISPLAY_BOXES   WIDTH | HEIGHT | X | Y

; COUNTERS      MIN | MAX | STEP1 | STEP2 | TYPE | WIDTH | HEIGHT | X | Y | OPCODE
gkord     init      50                            ; No. of Ordinates (i-rate), 1 to 4999
; SLIDERS       MIN  |  MAX  | EXP | TYPE |   DISP    | WIDTH | HEIGHT | X | Y
gkfreq    init      550                           ; Frequency, 20 to 20000
gkfeedback init      .5                           ; Feedback, -0.999 to 0.999
gkoutgain init      1                             ; Output Gain, 0.01 to 2
gkingain  init      0                             ; Live Input Gain, 0 to 1
; SET_INITIAL_VALUES  VALUE | HANDLE

; INSTRUCTIONS AND INFO PANEL
; TEXT BOXES            TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

; END OF FLTK INTERFACE CODE

          instr     3                             ; INPUT
          if gkinput==0 then                      ; IF INPUT 'Seashore' IS SELECTED...
gasigL, gasigR diskin2   "Seashore.wav", 1, 0, 1  ; GENERATE 2 AUDIO SIGNALS FROM A STEREO SOUND FILE (NOTE THE USE OF GLOBAL VARIABLES)
          elseif gkinput==1 then                  ; IF INPUT 'Live' IS SELECTED...
asigL     diskin2   "fox.wav", 1, 0, 1            ; the live input
asigR     =         asigL
gasigL    =         asigL * gkingain              ; SCALE USING 'Input Gain' SLIDER
gasigR    =         asigR * gkingain              ; SCALE USING 'Input Gain' SLIDER ;END OF CONDITIONAL BRANCHING
          else                                    ; OTHERWISE...
kint      rspline   0.01, 0.2, 0.1, 0.5           ; INTERVAL BETWEEN IMPULSES IS RANDOMISED SLIGHTLY
asig      mpulse    4, kint                       ; GENERATE IMPULSES
kcfoct    randomi   6, 12, 2                      ; GENERATE RANDOM VALUES FOR FILTER CUTOFF FREQUENCY (OCT FORMAT)
asig      butlp     asig, cpsoct(kcfoct)          ; LOWPASS FILTER STREAM OF CLICKS
kpan      rspline   0, 1, 0.1, 0.3                ; RANDOM AUTO-PANNING VALUE
gasigL, gasigR pan2      asig, kpan               ; CREATE STEREO PANNED VERSION
          endif
          endin

          instr     1                             ; phaser 1 (MIDI or FLTK) AND OUTPUT
kporttime linseg    0, 0.01, 0.01                 ; CREATE A VARIABLE THAT WILL BE USED FOR PORTAMENTO TIME
iMIDIActiveValue =         1                      ; IF MIDI ACTIVATED
iMIDIflag =         (p4 > 0 ? 1 : 0)              ; IF FLTK ACTIVATED

icps      =         (p4 > 0 ? cpsmidinn(p4) : 220) ; READ MIDI PITCH VALUES - THIS VALUE CAN BE MAPPED TO GRAIN DENSITY AND/OR PITCH DEPENDING ON THE SETTING OF THE MIDI MAPPING SWITCHES
kMIDIflag init      iMIDIflag
          if gkOnOff=0&&kMIDIflag=0 then          ; SENSE FLTK ON/OFF SWITCH & WHETHER THIS IS A MIDI NOTE ITS STATUS WILL BE IGNORED
          turnoff                                 ; TURNOFF THIS INSTRUMENT IMMEDIATELY
          endif                                   ; END OF THIS CONDITIONAL BRANCH
          if kMIDIflag=1 then                     ; IF THIS IS A MIDI ACTIVATED NOTE...
kfreq     =         icps                          ; MAP MIDI NOTE VALUE TO FREQUENCY
          else                                    ; OTHERWISE...
kfreq     portk     gkfreq, kporttime, i(gkfreq)  ; SMOOTH MOVEMENT OF SLIDER VARIABLE TO CREATE FREQUENCY
          endif                                   ; END OF THIS CONDITIONAL BRANCH
          if kMIDIflag=1&&gkinput==2 then         ; IF THIS IS A MIDI ACTIVATED NOTE AND IMPULSES IS CHOSEN AS THE INPUT SOUND
kint      rspline   0.01, 0.2, 0.1, 0.5           ; INTERVAL BETWEEN IMPULSES IS RANDOMISED SLIGHTLY
asig      mpulse    4, kint                       ; GENERATE IMPULSES
kcfoct    randomi   6, 12, 2                      ; GENERATE RANDOM VALUES FOR FILTER CUTOFF FREQUENCY (OCT FORMAT)
asig      butlp     asig, cpsoct(kcfoct)          ; LOWPASS FILTER STREAM OF CLICKS
kpan      rspline   0, 1, 0.1, 0.3                ; RANDOM AUTO-PANNING VALUE
asigL, asigR pan2      asig, kpan                 ; CREATE STEREO PANNED VERSION
          else                                    ; OTHERWISE USE AUDIO FROM INSTR 3
asigL     =         gasigL
asigR     =         gasigR
          endif
kSwitch   changed   gkord                         ; GENERATE A MOMENTARY '1' PULSE IN OUTPUT 'kSwitch' IF ANY OF THE SCANNED INPUT VARIABLES CHANGE. (OUTPUT 'kSwitch' IS NORMALLY ZERO)
          if kSwitch=1 then                       ; IF I-RATE VARIABLE CHANGE TRIGGER IS '1'...
          reinit    UPDATE                        ; BEGIN A REINITIALISATION PASS FROM LABEL 'UPDATE'
          endif
UPDATE:
aphaserl  phaser1   asigL, kfreq, gkord, gkfeedback ; PHASER1 IS APPLIED TO THE LEFT CHANNEL
aphaserr  phaser1   asigR, kfreq, gkord, gkfeedback ; PHASER1 IS APPLIED TO THE RIGHT CHANNEL
          rireturn                                ; RETURN FROM REINITIALISATION PASS TO PERFORMANCE TIME PASSES
; IF 'Balance' IS ACTIVATED, BALANCE THE OUTPUT SIGNAL WITH THE RMS OF THE INPUT SIGNAL
          if gkbal==1 then
aphaserl  balance   aphaserl, asigL
aphaserr  balance   aphaserr, asigR
          endif
          outs      (aphaserl*gkoutgain)*.81, (aphaserr*gkoutgain)*.81 ; PHASER OUTPUT ARE SENT TO THE SPEAKERS
          endin
</CsInstruments>
<CsScore>
i 3 0 36  ; INSTRUMENT 3 (AUDIO INPUT) PLAYS FOR 1 HOUR AND ALLOWS REAL-TIME PERFORMANCE FOR 1 HOUR

; a MIDI keyboard can play instrument 1: p4 = MIDI key, p5 = velocity
i 1 0 14 0 0
</CsScore>
</CsoundSynthesizer>
