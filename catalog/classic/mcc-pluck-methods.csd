<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-pluck-methods.csd: pluck: Six Ways to Decay
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; FLTK INTERFACE CODE
; LABEL   | WIDTH | HEIGHT | X | Y

; BUTTONS     ON | OFF | TYPE | WIDTH | HEIGHT | X | Y | OPCODE | INS | STARTTIM | DUR
gkOnOff   init      0                       ; Pluck!
; VALUE DISPLAY BOXES  LABEL  | WIDTH | HEIGHT | X |  Y

; SLIDERS                   MIN |  MAX  | EXP | TYPE |   DISP    | WIDTH | HEIGHT | X  | Y
gkamp     init      0.2                     ; Amplitude, 0 to 1
gkcps     init      400                     ; Frequency, 1 to 20000
gkantcps  init      400                     ; Frequency (Buffer) (i-rate), 1 to 20000
gkparm1   init      0                       ; Smoothing Parameter 1, 0 to 1
gkparm2   init      0                       ; Smoothing Parameter 2, 0 to 1
; COUNTERS        MIN | MAX | STEP1 | STEP2 | TYPE | WIDTH | HEIGHT | X | Y | OPCODE
gkmeth    init      1                       ; Decay Type (i-rate), 1 to 6
gkfn      init      0                       ; Initial Buffer, 0 to 1
; TEXT BOXES                    TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

; SET INITIAL VALUES OF FLTK VALUATORS
; VALUE | HANDLE

; INSTRUCTIONS AND INFO PANEL

; TEXT BOXES            TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

; END OF FLTK INTERFACE CODE
gipulse   ftgen     1, 0, 4096, 7, 1, 4096, 1 ; A WIDE FLAT PULSE WAVEFORM
          instr     1
kporttime linseg    0, 0.01, 0.05           ; PORTAMENTO TIME RAMPS UP QUICKLY FROM ZERO
iMIDIActiveValue =         1                ; IF MIDI ACTIVATED
iMIDIflag =         0                       ; IF FLTK ACTIVATED
          mididefault iMIDIActiveValue, iMIDIflag ; IF NOTE IS MIDI ACTIVATED REPLACE iMIDIflag WITH iMIDIActiveValue
icps      =         cpsmidinn(p4)           ; READ MIDI PITCH VALUES - THIS VALUE CAN BE MAPPED TO GRAIN DENSITY AND/OR PITCH DEPENDING ON THE SETTING OF THE MIDI MAPPING SWITCHES
ivel      =         0+p5*(1-(0))/127        ; READ NOTE VELOCITY. WILL BE WITHIN THE RANGE 0 AND 1
kbend     init      0                       ; PITCH BEND VARIABLE (IN oct FORMAT)
          if gkOnOff==0&&iMIDIflag==0 then  ; SENSE FLTK ON/OFF SWITCH & WHETHER THIS IS A MIDI NOTE ITS STATUS WILL BE IGNORED
          turnoff                           ; TURN OFF THIS INSTRUMENT IMMEDIATELY
          endif                             ; END OF THIS CONDITIONAL BRANCH
          if iMIDIflag==1 then              ; IF THIS IS A MIDI ACTIVATED NOTE...
kcps      =         icps*semitone(kbend)    ; MAP MIDI NOTE VALUE TO WGUIDE1 FREQUENCY
kamp      =         gkamp * ivel
          else                              ; OTHERWISE...
kcps      portk     gkcps, kporttime        ; SMOOTH VARIABLE CHANGES WITH PORTK
kamp      portk     gkamp, kporttime        ; APPLY PORTAMENTO SMOOTHING
          endif                             ; END OF THIS CONDITIONAL BRANCH
asig      pluck     kamp, kcps, i(gkantcps), i(gkfn), i(gkmeth), i(gkparm1), i(gkparm2)
aenv      linsegr   1, 0.1, 0
          outall    (asig*aenv)*4.3
          endin
</CsInstruments>
<CsScore>
; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.57 48 100
i 1 0.6 0.57 55 80
i 1 1.2 0.57 60 90
i 1 1.8 0.57 63 85
i 1 2.4 0.57 67 95
i 1 3   0.57 72 110
i 1 3.6 0.57 70 90
i 1 4.2 1.14 67 80
</CsScore>
</CsoundSynthesizer>
