<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-velocity-curve.csd: Adjust the Touch
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; FLTK INTERFACE CODE
; LABEL     | WIDTH | HEIGHT | X | Y

; VALUE DISPLAY BOXES     WIDTH | HEIGHT | X |  Y

; SLIDERS                   MIN  | MAX | EXP | TYPE |   DISP     | WIDTH | HEIGHT | X | Y
gkCurveShape init      0                                    ; Curve Shape, -10 to 10
; SET INITIAL VALUES   VALUE | HANDLE

; INSTRUCTIONS AND INFO PANEL
; TEXT BOXES            TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

; END OF FLTK INTERFACE CODE
          instr     2                                       ; CREATES THE VELOCITY CURVE TABLE AND SCANS FOR CHANGES (MUST COME BEFORE INSTR 1 AS IT CREATES FUNCTION TABLES THAT INSTR 2 NEEDS!)
ktrig     changed   gkCurveShape                            ; CREATE A TRIGGER WHICH INFORMS WHENEVER CURVE SHAPE SLIDER CHANGED
          if ktrig=1 then                                   ; IF CURVE SHAPE SLIDER HAS BEEN MOVED...
          reinit    UPDATE_TABLE                            ; ...BEGIN A REINITIALISATION PASS FROM LABEL 'UPDATE_TABLE'
          endif                                             ; END OF CONDITIONAL BRANCH
UPDATE_TABLE:                                               ; LABEL CALLED 'UPDATE_TABLE'. REINITIALISATION PASS BEGINS FROM HERE.
gicurve   ftgen     1, 0, 128, -16, 0, 128, i(gkCurveShape), 1 ; CREATE THE VELOCITY CURVE TABLE (AT I-TIME AND ALSO DURING REINITIALISATION PASSES)
          rireturn                                          ; RETURN FROM REINITIALISATION PASS
gicos     ftgen     2, 0, 16384, 11, 1                      ; A COSINE WAVE - USED BY THE gbuzz OPCODE (AT I-TIME ONLY)
          endin

          instr     1
icps      =         cpsmidinn(p4)                           ; PITCH VALUES ARE READ IN FROM THE MIDI KEYBOARD
ivel      =         0+p5*(1-(0))/127                        ; MIDI VELOCITY. RESCALED TO BE WITHIN THE RANGE 0 - 1.
ivel      table     ivel, gicurve, 1
kmul      linsegr   0, 0.05, ivel*0.9, 0.1, 0               ; PARTIAL STRENGTHS MULTIPLIER FOR GBUZZ - LIKE A TONE CONTROL
kwobble   jspline   0.02, 8, 40                             ; A LITTLE BIT OF WOBBLE WHICH WILL BE ADDED TO THE TONE CONTROL TO MAKE IT SOUND A LITTLE MORE NATURAL
aenv      linsegr   0, 0.01, ivel*0.3, 0.1, 0               ; DE-CLICKING AMPLITUDE ENVELOPE
asig      gbuzz     aenv, icps, 40, 1, kmul-kwobble, gicos  ; A GBUZZ RICH HARMONIC TONE GENERATOR
          outall    asig*.3                                 ; SEND THE AUDIO SIGNAL CREATED BY gbuzz TO THE OUTPUT
          endin
</CsInstruments>
<CsScore>
i 2 0 14  ; INSTRUMENT 2 (CREATES FUNCTION TABLES AND SCANS FOR CHANGES)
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
</CsScore>
</CsoundSynthesizer>
