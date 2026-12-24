<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-vco-classic.csd: vco: The First Analogue Model
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; FLTK INTERFACE CODE
; LABEL   | WIDTH | HEIGHT | X | Y
; SWITCHES                           ON | OFF | TYPE | WIDTH | HEIGHT | X | Y | OPCODE
gkxy      init      0                       ; X-Y CONTROL
; FLBUTBANK  TYPE | NUMX | NUMY | WIDTH | HEIGHT | X | Y | IOPCODE | P1 | P2 | P3
gkFLTK_MIDI init      0
; TEXT BOXES     TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

; VALUE DISPLAY BOXES    WIDTH | HEIGHT | X | Y

; SLIDERS             MIN | MAX | EXP | TYPE | DISP | WIDTH | HEIGHT | X | Y
gkamp     init      0.1                     ; Amplitude, 0 to 1
gkcps     init      100                     ; Frequency (Hertz), 2 to 10000
gkleak    init      0                       ; Integrator Leak, 0 to 1
gknyx     init      sr/2                    ; Number of Harmonics, 20 to sr/2
gkpw      init      .5                      ; Pulse Width (CC#1), 0 to 1
gkphs     init      0                       ; Initial Phase, 0 to 1
; COUNTERS      MIN | MAX | STEP1 | STEP2 | TYPE | WIDTH | HEIGHT | X | Y | OPCODE
gkwave    init      2                       ; Waveform, 1 to 3
; TEXT BOXES         TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

; XY PANELS         MINX | MAXX | MINY | MAXY | EXPX | EXPY | DISPX | DISPY | WIDTH | HEIGHT | X  | Y
gkwave2   init      2
gkpw2     init      0.5
; SET INITIAL VALUES  VALUE | HANDLE

; INSTRUCTIONS AND INFO PANEL

; TEXT BOXES            TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

; END OF FLTK INTERFACE CODE
gisine    ftgen     0, 0, 131072, 10, 1     ; SINE WAVE
          instr     1                       ; GBUZZ INSTRUMENT
kporttime linseg    0, 0.01, 0.01           ; RAMPING UP FROM ZERO VERSION OF PORTAMENTO TIME VARIABLE
iMIDIActiveValue =         1                ; IF MIDI ACTIVATED
iMIDIflag =         0                       ; IF FLTK ACTIVATED
iMIDIflag =         iMIDIActiveValue        ; IF NOTE IS MIDI ACTIVATED REPLACE iMIDIflag WITH iMIDIActiveValue
icps      =         cpsmidinn(p4)           ; READ CYCLES PER SECOND VALUE FROM MIDI INPUT
kMIDIflag init      iMIDIflag
          if gkFLTK_MIDI=0&&kMIDIflag=0 then ; SENSE FLTK ON/OFF SWITCH & WHETHER THIS IS A MIDI NOTE ITS STATUS WILL BE IGNORED
          turnoff                           ; TURNOFF THIS INSTRUMENT IMMEDIATELY
          endif                             ; END OF THIS CONDITIONAL BRANCH
          if kMIDIflag=1 then               ; IF THIS IS A MIDI ACTIVATED NOTE...
kcps      =         icps                    ; MAP MIDI NOTE VALUE TO WGUIDE1 FREQUENCY
iamp      =         0+p5*(1-(0))/127        ; READ IN MIDI NOTE VELOCITY
kamp      portk     gkamp*iamp, kporttime   ; SMOOTH VARIABLE CHANGES WITH PORTK
          else                              ; OTHERWISE...
kcps      portk     gkcps, kporttime        ; SMOOTH VARIABLE CHANGES WITH PORTK
kamp      portk     gkamp, kporttime        ; SMOOTH VARIABLE CHANGES WITH PORTK
          endif                             ; END OF THIS CONDITIONAL BRANCH
; MIDI INPUT
kpw       init      0                       ; controller 1, 0 to 1
ktrig     changed   kpw                     ; IF THE VARIABLE 'kpw' CHANGES FROM ITS PREVIOUS VALUE GENERATE A MOMENTARY '1' TRIGGER
; PITCH BEND
iSemitoneBendRange =         2              ; PITCH BEND RANGE IN SEMITONES
imin      =         0                       ; EQUILIBRIUM POSITION
kbend     init      0                       ; PITCH BEND VARIABLE (IN SEMITONES)
kcps      =         kcps * semitone(kbend)  ; APPLY PITCH BEND TO kcps
kpw       portk     gkpw, kporttime         ; APPLY PORTAMENTO SMOOTHING
imaxd     =         1                       ;
kSwitch   changed   gkleak, gknyx, gkwave, gkphs ; IF ANY OF THE INPUT ARG CHANGES GENERATE A MOMETARY '1' TRIGGER
          if kSwitch=1 then                 ; IF I-RATE VARIABLE CHANGE TRIGGER IS '1'...
          reinit    UPDATE                  ; BEGIN A REINITIALISATION PASS FROM LABEL 'UPDATE'
          endif                             ; END OF CONDITIONAL BRANCH
UPDATE:                                     ; A LABLE - REINITILIASATION BEGINS FORM HERE
aenv      linsegr   0, 0.01, 1, 0.01, 0     ; ANTI-CLICK ENVELOPE
asig      vco       aenv*kamp, kcps, i(gkwave), kpw, gisine, imaxd, i(gkleak), i(gknyx)/sr, i(gkphs)
          if gkxy==1 then
kpw       portk     gkpw2, kporttime
ifadecurve ftgenonce 0, 0, 1024, 20, 2      ; HANNING WINDOW USED FOR THE CROSSFADING CURVES
kwave     =         (gkwave2-1)/2
kamp1     table     kwave+0.5, ifadecurve, 1 ;
kamp2     table     kwave, ifadecurve, 1    ;
kamp3     table     kwave-0.5, ifadecurve, 1 ;
aamp1     interp    kamp1
aamp2     interp    kamp2
aamp3     interp    kamp3
a1        vco       kamp, kcps, 1, kpw, gisine, imaxd, i(gkleak), i(gknyx)/sr, i(gkphs)
a2        vco       kamp, kcps, 2, kpw, gisine, imaxd, i(gkleak), i(gknyx)/sr, i(gkphs)
a3        vco       kamp, kcps, 3, kpw, gisine, imaxd, i(gkleak), i(gknyx)/sr, i(gkphs)
asig      sum       a1*aamp1, a2*aamp2, a3*aamp3
          endif
          rireturn                          ; RETURN FROM REINITIALISATION PASS TO PERFORMANCE TIME PASSES
          outall    asig*7.9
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
