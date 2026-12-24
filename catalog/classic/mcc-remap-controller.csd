<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-remap-controller.csd: Five Shapes for a Controller
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; FLTK INTERFACE CODE

; FLCOUNTERS      MIN | MAX | STEP1 | STEP2 | TYPE | WIDTH | HEIGHT | X | Y | OPCODE
gkTabNum  init      1                                   ; Table Number, 1 to 5
; VALUE DISPLAY BOXES   LABEL  | WIDTH | HEIGHT | X | Y

; SLIDERS      MIN | MAX | EXP | TYPE |   DISP    | WIDTH | HEIGHT | X | Y
gkporttime init      0.01                               ; Portamento Time, 0 to 0.1
; INITIALISE VALUATORS  VALUE | HANDLE

; INSTRUCTIONS AND INFO PANEL                 WIDTH | HEIGHT | X | Y

; TEXT BOXES            TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

; END OF FLTK INTERFACE CODE
          seed      0                                   ; SEED RANDOM NUMBER GENERATORS FROM SYSTEM CLOCK: ENSURE THAT CONTENTS OF RANDOM DISTRIBUTION TABLES WILL BE DIFFERENT FOR EACH PERFORMANCE
giRemapFunc1 ftgen     1, 0, 129, -7, 0, 64, 1, 64, -1  ; LINEAR BREAK-POINT FUNCTION
giRemapFunc2 ftgen     2, 0, 9, 21, 1, 1                ; SPARSE UNIFORM RANDOM DISTRIBUTION (ONLY 8 VALUES)
giRemapFunc3 ftgen     3, 0, 129, 21, 1, 1              ; DENSE UNIFORM RANDOM DISTRIBUTION (128 VALUES)
giRemapFunc4 ftgen     4, 0, 129, -16, 0, 64, 4, 0.5, 64, -4, 1 ; S-SHAPE SPLINE. CONCAVE FOR THE FIRST HALF THEN CONVEX FOR THE SECOND HALF
giRemapFunc5 ftgen     5, 0, 129, -17, 0, 0, 32, 4/12, 64, 7/12, 96, 1 ; STEPPED FUNCTION. FOUR STEPS OF EQUAL WIDTH.
          instr     1
icps      =         cpsmidinn(p4)                       ; READ IN MIDI NOTE NUMBER AND CONVERT TO CYCLES PER SECOND VALUE
ktrig     changed   gkTabNum                            ; IF TABLE NUMBER FLTK COUNTER IS CHANGED GENERATE A TRIGGER IMPULSE
          if ktrig=1 then                               ; IF TABLE NUMBER FLTK COUNTER HAS BEEN CHANGED...
          reinit    UPDATE                              ; ...BEGIN A REINITIALISATION PASS FOR LABEL 'UPDATE'
          endif                                         ; END OF CONDITIONAL BRANCH
UPDATE:                                                 ; LABEL CALLED 'UPDATE'. REINITIALISATION PASS BEGINS FROM HERE
; OUTPUT  OPCODE CHANNEL | CTRLNUMBER | MINIMUM | MAXIMUM | F.N._USED_TO_REMAP_SLIDER_VALUES
koct      =         0                                   ; controller 1, 0 to 1
          rireturn                                      ; RETURN FROM REINITILISATION PASS
          if gkporttime>0 then                          ; I.E. IF PORTAMENTO TIME IS ZERO DO NOT EXECUTE THE FOLLOWING BLOCK OF CODE
kporttime linseg    0, 0.01, 1                          ; A FUNCTION THAT QUICKLY RAMPS UP FROM ZERO TO A HELD VALUE THAT WILL BE USED AS PORTAMENTO TIME
kporttime =         kporttime*gkporttime                ; SCALE PORTAMENTO FUNCTION WITH VALUE OF FLTK SLIDER
koct      portk     koct, kporttime                     ; APPLY PORTAMENTO SMOOTHING TO VARIABLE
          endif
; OUTPUT OPCODE AMPLITUDE |      FREQ.        | WAVEFORM(TRIANGLE) | PULSE WIDTH
asig      vco2      0.2, icps*octave(koct), 4, 0.5
aenv      linsegr   0, 0.01, 1, 0.1, 0                  ; ANTI-CLICK AMPLITUDE ENVELOPE
          outall    (asig*aenv)*2.8                     ; SEND AUDIO SIGNAL TO THE OUTPUT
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
