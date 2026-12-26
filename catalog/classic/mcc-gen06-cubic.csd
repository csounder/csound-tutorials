<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-gen06-cubic.csd: GEN06: Smooth Through the Points
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; FLTK INTERFACE CODE
; LABEL  | WIDTH | HEIGHT | X | Y

; SWITCHES                           ON | OFF | TYPE | WIDTH | HEIGHT | X | Y | OPCODE | INS | STARTTIM | IDUR
gkOnOff   init      1                 ; Oscillator On/Off

; VALUE DISPLAY BOXES   LABEL  | WIDTH | HEIGHT | X | Y

; SLIDERS                   MIN |  MAX | EXP | TYPE |  DISP    | WIDTH | HEIGHT | X   | Y
gkfrq     init      440               ; Oscillator frequency, 1 to 5000
gkamp     init      0.3               ; Global amplitude, 0 to 1
gkval1    init      0                 ; Value 1, -1 to 1
gkdur1    init      1024              ; Duration 1, 0 to 4096
gkPOI1    init      0.5               ; Point of Inflexion 1, -1 to 1
gkdur2    init      1024              ; Duration 2, 0 to 4096
gkval2    init      1                 ; Value 2, -1 to 1
gkdur3    init      1024              ; Duration 3, 0 to 4096
gkPOI2    init      0.5               ; Point of Inflexion 2, -1 to 1
gkdur4    init      1024              ; Duration 4, 0 to 4096
gkval3    init      0                 ; Value 3, -1 to 1
; SET INITIAL VALUES OF FLTK VALUATORS  VALUE | HANDLE

; INSTRUCTIONS AND INFO PANEL
; TEXT BOXES            TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

; END OF FLTK INTERFACE CODE
          instr     1                 ; UPDATES ENVELOPES (ALWAYS ON)
ktrig     changed   gkval1, gkdur1, gkPOI1, gkdur2, gkval2, gkdur3, gkPOI2, gkdur4, gkval3 ; SENSE IF ONE OF THE PARAMETERS FOR CREATING THE FUNCTION TABLE HAS BEEN CHANGED, OUTPUT A MOMENTARY 1 IF ONE HAS.
          if ktrig=1 then             ; IF A PARAMETER FOR THE FUNCTION TABLE HAS BEEN CHANGED...
          reinit    UPDATE            ; ...BEGIN A REINITIALISATION PASS FROM LABEL 'UPDATE' IN ORDER TO RECREATE THE FUNCTION TABLE. (THIS CANNOT BE DONE AT PERFORMANCE TIME)
UPDATE:                               ; A LABEL - REINITIALIZE FROM HERE
; CREATE THE FUNCTION TABLE. A SPECIFIC FUNCTION TABLE NUMBER IS USED (I.E. NOT ZERO) SO THAT THE OLD TABLE WILL BE OVER-WRITTEN EACH TIME A CHANGE IS MADE.
; GEN ROUTINE NUMBER (P4) IS POSITIVE SO THE TABLE WILL BE NORMALISED WITHIN THE RANGE -1 TO 1.
; THE MINUS SIGN BEFORE THE FUNCTION TABLE SIZE (P3) ALLOWS US TO USE NON POWER 2 TABLE SIZES. THE FUNCTION TABLE SIZE WILL BE THE SUM OF ALL SEGMENT DURATIONS.
; IN GENERAL CARE SHOULD BE TAKEN WHEN RESIZING AND OVER-WRITING AN EXISTING TABLE. IDEALLY ALL OPCODES THAT USE THAT FUNCTION TABLE SHOULD BE REINITIALIZED WHEN THAT IS DONE.
gifun     ftgen     1, 0, -(i(gkdur1)+i(gkdur2)+i(gkdur3)+i(gkdur4)), -6, i(gkval1), i(gkdur1), i(gkPOI1), i(gkdur2), \
                      i(gkval2), i(gkdur3), i(gkPOI2), i(gkdur4), i(gkval3)
          endif                       ; END OF THIS CONDITIONAL BRANCH
kporttime linseg    0, 0.001, 0.01    ; CREATE A FUNCTION THAT RISES QUICKLY FROM ZERO TO A FIXED VALUE THAT WILL BE USED FOR PORTAMENTO TIME
kfrq      portk     gkfrq, kporttime  ; APPLY PORTAMENTO SMOOTHING TO THE FLTK SLIDER VARIABLE
kamp      portk     gkamp, kporttime  ; APPLY PORTAMENTO SMOOTHING TO THE FLTK SLIDER VARIABLE
a1        poscil    kamp, kfrq, gifun ; AN AUDIO OSCILLATOR IS CREATED. poscil MUST BE USED (INSTEAD OF oscil ETC.) AS NON-POWER OF 2 FUNCTION TABLE SIZES CAN BE USED.
          rireturn                    ; RETURN FROM REINITIALIZATION PASS (NOTE THAT THE poscil MUST BE WITHIN THE REINITIALIZATION LOOP SO THAT IT CAN REINITIALIZE WHENEVER THE FUNCTION TABLE SIZE CHANGES.)
          if gkOnOff=1 then           ; IF ON/OFF
          outall    a1*2.8
          endif
          endin
</CsInstruments>
<CsScore>
i 1 0 36  ; INSTR 1 PLAYS FOR 1 HOUR. (AND KEEPS PERFORMANCE GOING)
</CsScore>
</CsoundSynthesizer>
