<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-gen11-cosines.csd: GEN11: Stacked Cosines
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; FLTK INTERFACE CODE
; LABEL  | WIDTH | HEIGHT | X | Y

; SWITCHES                          ON | OFF | TYPE | WIDTH | HEIGHT | X | Y | OPCODE | INS | STARTTIM | IDUR
gkOnOff   init      1                 ; Play tone
gkSclFrq  init      0                 ; Rescale frequency

; VALUE DISPLAY BOXES  LABEL  | WIDTH | HEIGHT | X | Y

; SLIDERS      MIN  |  MAX | EXP | TYPE |  DISP  | WIDTH | HEIGHT | X   | Y
gkfrq     init      440               ; Frequency, 1 to 5000
gkamp     init      0.3               ; Global amplitude, 0 to 1
gkr       init      1                 ; Amplitude power, 0 to 4
; COUNTERS           MIN | MAX | STEP1 | STEP2 | TYPE | WIDTH | HEIGHT | X | Y | OPCODE
gknh      init      8                 ; Number of harmonics, 1 to 500
gklh      init      1                 ; Lowest harmonic, 1 to 500
; SET INITIAL VALUES OF FLTK VALUATORS  VALUE | HANDLE

; INSTRUCTIONS AND INFO PANEL
; TEXT BOXES            TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

; END OF FLTK INTERFACE CODE
          instr     1                 ; UPDATES FUNCTION TABLE
ktrig     changed   gknh, gklh, gkr   ; SENSE IF ONE OF THE PARAMETERS FOR CREATING THE FUNCTION TABLE HAS BEEN CHANGED, OUTPUT A MOMENTARY 1 IF ONE HAS
          if ktrig=1 then             ; IF A PARAMETER FOR THE FUNCTION TABLE HAS BEEN CHANGED...
          reinit    UPDATE            ; ...BEGIN A REINITIALISATION PASS FROM LABEL 'UPDATE' IN ORDER TO CREATE THE FUNCTION TABLE. (THIS CANNOT BE DONE AT PERFORMANCE TIME)
UPDATE:                               ; A LABEL. BEGIN REINITIALIZATION FROM HERE.
; CREATE THE GEN09 FUNCTION TABLE.
; FUNCTION TABLE NUMBER IS DEFINED EXPLICITLY (I.E. NOT ZERO) SO THAT THE OLD TABLE WILL BE OVER-WRITTEN EACH TIME A CHANGE IS MADE
giwave    ftgen     1, 0, 4096, 11, i(gknh), i(gklh), i(gkr)
          rireturn                    ; RETURN FROM REINITIALIZATION PASS
          endif                       ; END OF THIS CONDITIONAL BRANCH
          if gkOnOff=1 then           ; IF ON/OFF BUTTON IS ON...
kporttime linseg    0, 0.001, 0.01    ; CREATE A FUNCTION THAT RISES QUICKLY TO A HELD VALUE THAT WILL BE USED FOR PORTAMENTO TIME
kfrq      portk     gkfrq, kporttime  ; APPLY PORTAMENTO SMOOTHING TO THE FLTK SLIDER VARIABLE
kamp      portk     gkamp, kporttime  ; APPLY PORTAMENTO SMOOTHING TO THE FLTK SLIDER VARIABLE
          if gkSclFrq==1 then         ; IF RESCALING FREQUENCY BUTTON IS ACTIVATED...
kfrq      =         kfrq/gklh         ; DIVIDE BASE FREQUENCY BY THE PARTIAL NUMBER OF THE LOWEST PARTIAL
          endif                       ; END OF THIS CONDITIONAL BRANCH
a1        oscili    kamp, kfrq, giwave ; CREATE AN LINEARLY INTERPOLATING AUDIO OSCILLATOR THAT WILL USE THE GEN09 DESIGNED WAVEFORM
          outall    a1*2.8            ; SEND THE AUDIO TO THE OUTPUT. APPLY THE AMPLITUDE ENVELOPE
          endif
          endin

          instr     2                 ; PLAYS A TONE
          endin
</CsInstruments>
<CsScore>
i 1 0 36  ; INSTRUMENT 1 PLAYS A NOTE FOR 1 HOUR (AND KEEPS PERFORMANCE GOING)
</CsScore>
</CsoundSynthesizer>
