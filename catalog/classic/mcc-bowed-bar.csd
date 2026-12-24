<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-bowed-bar.csd: A Bowed Bar
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; FLTK INTERFACE CODE

; LABEL |      WIDTH | HEIGHT | X | Y

; FLBUTBANK  TYPE | NUMX | NUMY | WIDTH | HEIGHT | X | Y | IOPCODE | P1 | P2 | P3
gkFLTK_MIDI init      0
; TEXT BOXES     TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

; BUTTONS       ON | OFF | TYPE | WIDTH | HEIGHT | X | Y | OPCODE | INS | STARTTIM | IDUR
gkAmpLim  init      1              ; Amplitude Limit

; VALUE DISPLAY BOXES LABEL  | WIDTH | HEIGHT | X |  Y

; SLIDERS                      MIN |   MAX  | EXP | TYPE |  DISP    | WIDTH | HEIGHT | X  | Y
gkamp     init      0.3            ; Amplitude, 0 to 1
gkfreq    init      400            ; Frequency, 20 to 20000
gkpos     init      .7             ; Bow Position On Bar, 0 to 1
gkbowpres init      3              ; Bow Pressure, .1 to 5
gkgain    init      .95            ; Gain Of Filter, 0 to 1
gkconst   init      0.2            ; Integration Constant, -1 to 1
gkbowpos  init      0              ; Bow Position Affecting Velocity Trajectory, -1 to 1
gklow     init      20             ; Lowest Frequency Required, 20 to 2000
gkOutGain init      0.4            ; Output Gain, 0 to 1
; COUNTERS       MIN | MAX | STEP1 | STEP2 | TYPE | WIDTH | HEIGHT | X | Y | OPCODE
gktvel    init      0              ; Bow Velocity: 0=ADSR 1=Exponential, 0 to 1

; SET_INITIAL_VALUES  VALUE | HANDLE

; INSTRUCTIONS AND INFO PANEL
; TEXT BOXES            TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

; END OF FLTK INTERFACE CODE
          opcode    AmpLimit, a, aiii
asig, imax, iatt, irel xin
krms      init      0
kGainCtrl init      1
          if krms>imax then
kGainCtrl limit     kGainCtrl - iatt, 0, 1
          else
kGainCtrl limit     kGainCtrl + irel, 0, 1
          endif
asig      =         asig * kGainCtrl
krms      rms       asig
          xout      asig
          endop

          instr     1              ; wgbowedbar INSTRUMENT
iMIDIActiveValue =         1       ; IF MIDI ACTIVATED
iMIDIflag =         0              ; IF FLTK ACTIVATED
          mididefault iMIDIActiveValue, iMIDIflag ; IF NOTE IS MIDI ACTIVATED REPLACE iMIDIflag WITH iMIDIActiveValue
icps      =         cpsmidinn(p4)  ; READ MIDI PITCH VALUES - THIS VALUE CAN BE MAPPED TO GRAIN DENSITY AND/OR PITCH DEPENDING ON THE SETTING OF THE MIDI MAPPING SWITCHES
ivel      =         0+p5*(1-(0))/127 ; READ NOTE VELOCITY. WILL BE WITHIN THE RANGE 0 AND 1
kbend     init      0              ; PITCH BEND VARIABLE (IN oct FORMAT)
          if gkFLTK_MIDI==0&&iMIDIflag==0 then ; SENSE FLTK ON/OFF SWITCH & IF THIS IS NOT A MIDI NOTE
          turnoff                  ; TURN OFF THIS INSTRUMENT IMMEDIATELY
          endif                    ; END OF THIS CONDITIONAL BRANCH
          if iMIDIflag==1&&gkFLTK_MIDI==1 then
          turnoff
          endif
          if iMIDIflag==1 then     ; IF THIS IS A MIDI ACTIVATED NOTE...
icps      =         cpsmidinn(p4)
iamp      =         1*p5/127
kfreq     =         icps           ; SET FUNDEMENTAL TO RECEIVED p4 RECEIVED FROM INSTR 1. I.E. MIDI PITCH
kamp      =         iamp * gkamp   ; SET AMPLITUDE TO RECEIVED p5 RECEIVED FROM INSTR 1 (I.E. MIDI VELOCITY) MULTIPLIED BY FLTK SLIDER gkamp.
          else                     ; OTHERWISE...
kamp      =         gkamp          ; SET kamp TO FLTK SLIDER VALUE gkamp
kfreq     =         gkfreq         ; SET FUNDEMENTAL TO FLTK SLIDER gkfund
          endif                    ; END OF THIS CONDITIONAL BRANCH
kSwitch   changed   gkconst, gktvel, gkbowpos, gklow
          if kSwitch=1 then        ; IF I-RATE VARIABLE CHANGE TRIGGER IS '1'...
          reinit    UPDATE         ; BEGIN A REINITIALISATION PASS FROM LABEL 'UPDATE'
          endif
UPDATE:
abowedbar wgbowedbar kamp, kfreq, gkpos, gkbowpres, gkgain, i(gkconst), i(gktvel), i(gkbowpos), i(gklow)
          rireturn                 ; RETURN FROM REINITIALISATION PASS TO PERFORMANCE TIME PASSES
aenv      linsegr   1, 0.05, 0     ; ANTI-CLICK ENVELOPE
abowedbar =         abowedbar * aenv
          if gkAmpLim==1 then
; INPUT     | AMP_LIMIT | ATTACK | RELEASE
abowedbar AmpLimit  abowedbar, 0.9, 0.01, 0.01
          endif
          outs      abowedbar * gkOutGain, abowedbar * gkOutGain
          endin
</CsInstruments>
<CsScore>
; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.66 48 100
i 1 0.6 0.66 55 80
i 1 1.2 0.66 60 90
i 1 1.8 0.66 63 85
i 1 2.4 0.66 67 95
i 1 3   0.66 72 110
i 1 3.6 0.66 70 90
i 1 4.2 1.32 67 80
i 1 5.4 3    48 85
i 1 5.4 3    60 85
i 1 5.4 3    63 85
i 1 5.4 3    67 85
e
</CsScore>
</CsoundSynthesizer>
