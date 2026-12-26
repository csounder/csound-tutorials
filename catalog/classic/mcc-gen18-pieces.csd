<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-gen18-pieces.csd: GEN18: Pieces of Other Tables
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; FLTK INTERFACE CODE
; LABEL  | WIDTH | HEIGHT | X | Y

; SWITCHES                          ON | OFF | TYPE | WIDTH | HEIGHT | X | Y | OPCODE | INS | STARTTIM | IDUR
gkOnOff   init      1                   ; On/Off

; VALUE DISPLAY BOXES   LABEL  | WIDTH | HEIGHT | X | Y

; SLIDERS                   MIN |  MAX | EXP | TYPE |  DISP    | WIDTH | HEIGHT | X   | Y
gkfrq     init      300                 ; Base frequency, 1 to 5000
gkampa    init      1                   ; Set A: Amplitude, 0 to 1
gkampb    init      1                   ; Set B: Amplitude, 0 to 1
; COUNTERS            MIN | MAX | STEP1 | STEP2 | TYPE | WIDTH | HEIGHT | X | Y | OPCODE
gkstarta  init      0                   ; Set A: Start, 0 to 4095
gkfinisha init      2047                ; Set A: Finish, 0 to 4095
gkstartb  init      2048                ; Set B: Start, 0 to 4095
gkfinishb init      4095                ; Set B: Finish, 0 to 4095
; VALUE INPUT BOXES      MIN | MAX | STEP | TYPE | WIDTH | HEIGHT | X  | Y
gkpn1     init      1                   ; Set 1: Partial nr, 0 to 200
gkstr1    init      1                   ; Set 1: Strength, 0 to 1
gkphs1    init      0                   ; Set 1: Phase, 0 to 360
gkpn2     init      3                   ; Set 2: Partial nr, 0 to 200
gkstr2    init      1                   ; Set 2: Strength, 0 to 1
gkphs2    init      0                   ; Set 2: Phase, 0 to 360
; TEXT BOXES      TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

; SET INITIAL VALUES OF FLTK VALUATORS  VALUE | HANDLE

; INSTRUCTIONS AND INFO PANEL
; TEXT BOXES            TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

; END OF FLTK INTERFACE CODE
          instr     1                   ;
ktrig     changed   gkampa, gkstarta, gkfinisha, gkampb, gkstartb, gkfinishb, gkpn1, gkstr1, gkphs1, gkpn2, gkstr2, gkphs2 ; SENSE IF ONE OF THE PARAMETERS FOR CREATING THE FUNCTION TABLE HAS BEEN CHANGED, OUTPUT A MOMENTARY 1 IF ONE HAS
          if ktrig=1 then               ; IF A PARAMETER FOR THE FUNCTION TABLE HAS BEEN CHANGED...
          reinit    UPDATE              ; ...BEGIN A REINITIALISATION PASS FROM LABEL 'UPDATE' IN ORDER TO RECREATE THE FUNCTION TABLE. (THIS CANNOT BE DONE AT PERFORMANCE TIME)
UPDATE:                                 ; A LABEL. BEGIN REINITIALISATION FROM HERE.
; CREATE THE FUNCTION TABLES. SPECIFIC FUNCTION TABLE NUMBERS ARE USED (I.E. NOT ZERO) SO THAT THE OLD TABLES WILL BE OVER-WRITTEN EACH TIME A CHANGE IS MADE.
; FIRST OF ALL THE TWO GEN09 CONTRIBUTING FUNCTION TABLES
gi1       ftgen     1, 0, 4096, 9, i(gkpn1), i(gkstr1), i(gkphs1)
gi2       ftgen     2, 0, 4096, 9, i(gkpn2), i(gkstr2), i(gkphs2)
; CREATE THE COMPOSITE WAVEFORM USING GEN18
gi3       ftgen     3, 0, 4097, 18, 1, i(gkampa), i(gkstarta), i(gkfinisha), 2, i(gkampb), i(gkstartb), i(gkfinishb)
          rireturn                      ; RETURN FROM REINITIALISATION PASS
          endif                         ; END OF THIS CONDITIONAL BRANCH
kporttime linseg    0, 0.001, 0.01      ; CREATE A FUNCTION THAT RISES UP QUICKLY TO A FIXED VALUE THAT WILL BE USED AS PORTAMENTO TIME
kfrq      portk     gkfrq, kporttime    ; APPLY PORTAMENTO TO THE FLTK SLIDER VARIABLE
kOnOff    portk     gkOnOff, kporttime  ; APPLY PORTAMENTO TO THE ON/OFF SWITCH
asig      poscil    0.2*kOnOff, kfrq, gi3 ; AUDIO OSCILLATOR THAT USES TYHE COMPOSITE WAVEFORM
          outall    asig*4.3            ; SEND AUDIO TO OUTPUT
          endin
</CsInstruments>
<CsScore>
i 1 0 36  ; INSTR 1 PLAYS FOR 1 HOUR. (AND KEEPS PERFORMANCE GOING)
</CsScore>
</CsoundSynthesizer>
