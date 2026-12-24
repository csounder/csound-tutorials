<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-gen17-steps.csd: GEN17: Steps
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         8
nchnls    =         2
0dbfs     =         1

; FLTK INTERFACE CODE
; LABEL  | WIDTH | HEIGHT | X | Y

; SWITCHES                          ON | OFF | TYPE | WIDTH | HEIGHT | X | Y | OPCODE | INS | STARTTIM | IDUR
gkOnOff   init      1                        ; On/Off

; VALUE DISPLAY BOXES   LABEL  | WIDTH | HEIGHT | X | Y

; SLIDERS                   MIN |  MAX | EXP | TYPE |  DISP    | WIDTH | HEIGHT | X   | Y
gkrate    init      4                        ; Rate of Notes, 1 to 10
gkval1    init      8                        ; Value 1, 6 to 10
gkloc2    init      80                       ; Location 2, 1 to 100
gkval2    init      9                        ; Value 2, 6 to 10
; SET INITIAL VALUES OF FLTK VALUATORS  VALUE | HANDLE

; INSTRUCTIONS AND INFO PANEL
; TEXT BOXES            TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

; END OF FLTK INTERFACE CODE
          instr     1                        ; UPDATES ENVELOPES (ALWAYS ON)
ktrig1    changed   gkval1, gkloc2, gkval2   ; SENSE IF ONE OF THE PARAMETERS FOR CREATING THE FUNCTION TABLE HAS BEEN CHANGED, OUTPUT A MOMENTARY 1 IF ONE HAS
          if ktrig1=1 then                   ; IF A PARAMETER FOR THE FUNCTION TABLE HAS BEEN CHANGED...
          reinit    UPDATE                   ; ...BEGIN A REINITIALISATION PASS FROM LABEL 'UPDATE' IN ORDER TO CREATE THE FUNCTION TABLE. (THIS CANNOT BE DONE AT PERFORMANCE TIME)
UPDATE:                                      ; A LABEL
; CREATE THE AMPLITUDE ENVELOPE. A SPECIFIC FUNCTION TABLE NUMBER IS USED (I.E. NOT ZERO) SO THAT THE OLD TABLE WILL BE OVER-WRITTEN EACH TIME A CHANGE IS MADE.
; A NEGATIVE GEN NUMBER DEFINITION (-16) MEANS THAT THE TABLE WILL BE LEFT UN-NORMALISED.
; THE MINUS SIGN BEFORE THE FUNCTION TABLE SIZE (P3) ALLOWS US TO USE NON POWER 2 TABLE SIZES
ginotes   ftgen     1, 0, -100, -17, 0, i(gkval1), i(gkloc2), i(gkval2)
          rireturn                           ; RETURN FROM REINITIALISATION PASS
          endif                              ; END OF THIS CONDITIONAL BRANCH
ktrig     metro     gkrate                   ; GENERATE A TRAIN OF TRIGGER IMPULSES THAT WILL BE USED TO GENERATE NOTES IN INSTR 2
          schedkwhen ktrig, 0, 0, 2, 0, 0.4  ; TRIGGER A NOTE IN INSTRUMENT 2
          endin

          instr     2                        ; PLAYS NOTES
          if gkOnOff=0 then                  ; IF ON/OFF BUTTON IS OFF...
          turnoff                            ; ...TURN THIS INSTRUMENT OFF IMMEDIATELY
          endif                              ; END OF THIS CONDITIONAL BRANCH
indx      random    0, 100                   ; GENERATE A RANDOM NUMBER AT INITIALISATION TIME WITHIN THE RANGE 0 - 100
ioct      table     indx, ginotes            ; READ A NOTE VALUE (OCT FORMAT) FROM THE TABLE ginotes. (FRACTIONAL PART OF indx WILL BE IGNORED.)
kampenv   transeg   0, 0.01, 0, 1, p3-0.01, -8, 0 ; CREATE A PERCUSSIVE AMPLITUDE ENVELOPE
asig      vco2      0.3*kampenv, cpsoct(ioct), 4, 0.5 ; CREATE AN AUDIO OSCILLATOR USING vco2 - IN THIS CASE A TRIANGLE WAVE
          outall    asig*2.9                 ; SEND AUDIO TO THE MONO OUTPUT
          endin
</CsInstruments>
<CsScore>
i 1 0 36  ; INSTR 1 PLAYS FOR 1 HOUR. (AND KEEPS PERFORMANCE GOING)
</CsScore>
</CsoundSynthesizer>
