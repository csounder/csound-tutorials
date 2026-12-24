<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-metal-bar.csd: A Metal Bar
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; FLTK INTERFACE CODE

; LABEL | WIDTH | HEIGHT | X | Y

; BORDERS    TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

; BORDERS                                                                                                                                                   TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

; TEXT BOXES      TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

; BUTTONS      ON | OFF | TYPE | WIDTH | HEIGHT | X | Y | OPCODE | INS | STARTTIM | DUR
gkOnOff   init      1                   ; Note On/Off
gkOnOff   init      1                   ; Re-Strike
gkHoldT30 init      0                   ; Hold
gkHoldHF  init      0                   ; Hold
gkx100    init      1                   ; *100

; VALUE DISPLAY BOXES LABEL  | WIDTH | HEIGHT | X |  Y

; SLIDERS                     MIN |   MAX   | EXP | TYPE |   DISP    | WIDTH | HEIGHT | X  | Y
gkK       init      130                 ; Stiffness (i-rate), 0.1 to 8000
gkT30     init      20                  ; 30 dB Decay time (i-rate), .1 to 30
gkb       init      .0775               ; High Frequency Loss (i-rate), .00001 to 10
gkpos     init      .837                ; Strike Position Along Bar (i-rate), .004 to .996
gkvel     init      16000               ; Normalised Strike Velocity (i-rate), 0 to 30000
gkscan    init      0.775               ; Scanning Frequency (k-rate), 0 to 1
gkwid     init      0.0156              ; Width of Strike (i-rate), 0.01 to 2
gkOutGain init      0.6                 ; Output Gain, 0 to 5
; ;;;;;;;;;;;;;;;;;;BOUNDARY CONDITIONS
; GENERAL_TEXT_SETTINGS   isize, ifont, ialign, ired, igreen, iblue

; FLBUTBANK  TYPE | NUMX | NUMY | WIDTH | HEIGHT | X | Y | IOPCODE | P1 | P2 | P3
gkbcL     init      1
gkbcR     init      1
; GENERAL_TEXT_SETTINGS   isize, ifont, ialign, ired, igreen, iblue

; SET INITIAL VALUES OF FLTK VALUATORS
; VALUE | HANDLE

; INSTRUCTIONS AND INFO PANEL

; TEXT BOXES            TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

; END OF FLTK INTERFACE CODE

          instr     1
; SENSE FLTK ON/OFF SWITCH
          if gkOnOff!=0 kgoto CONTINUE  ; IF SWITCH IS *NOT* OFF, JUMP TO 'CONTINUE' LABEL, OTHERWISE...
          turnoff                       ; ...TURN THIS INSTRUMENT OFF IMMEDIATELY
CONTINUE:                               ; 'CONTINUE' LABEL
kSwitch   changed   gkK, gkT30, gkb, gkpos, gkvel, gkwid, gkHoldT30, gkHoldHF, gkx100 ; GENERATE A MOMENTARY '1' PULSE IN OUTPUT 'kSwitch' IF ANY OF THE SCANNED INPUT VARIABLES CHANGE. (OUTPUT 'kSwitch' IS NORMALLY ZERO)
          if kSwitch=1 then             ; IF kSwitch=1, I.E. IF ANY OF THE ABOVE LISTED PARAMETERS HAVE CHANGED...
          reinit    START               ; ...PERFORM AN I-RATE PASS BEGINNING FROM THE GIVEN LABEL
          endif                         ; END OF CONDITIONAL BRANCHING
START:                                  ; A LABEL
kporttime linseg    0, 0.01, 0.1
ib        =         i(gkHoldHF)  = 1 ? 0    : i(gkb)
iT30      =         i(gkHoldT30) = 1 ? 3600 : i(gkT30)
kscan     portk     gkscan, kporttime
; LEFT      | RIGHT     | STIFFNESS | HIGH-      |  SCANNING   | 30dB   | STRIKE   | STRIKE   | WIDTH
; BOUNDARY  | BOUNDARY  |           | -FREQUENCY |  SPEED      | DECAY  | POSITION | VELOCITY | OF
; CONDITION | CONDITION |           | LOSS       |             | TIME   |          |          | STRIKE
ares      barmodel  gkbcL+1, gkbcR+1, i(gkK), ib, kscan*gkx100, iT30, i(gkpos), i(gkvel), i(gkwid)
          rireturn
          outs      (ares * gkOutGain)*3.1, (ares * gkOutGain)*3.1 ; SEND AUDIO TO OUTPUTS. RESCALE WITH VARIBLE FROM FLTK 'OUTPUT GAIN' SLIDER
          endin
</CsInstruments>
<CsScore>
i 1 0 14
</CsScore>
</CsoundSynthesizer>
