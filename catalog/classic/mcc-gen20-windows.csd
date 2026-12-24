<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-gen20-windows.csd: GEN20: The Windows
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; FLTK INTERFACE CODE
; LABEL  | WIDTH | HEIGHT | X | Y
; SWITCHES                          ON | OFF | TYPE | WIDTH | HEIGHT | X | Y | OPCODE | INS | STARTTIM | IDUR
gkOnOff   init      1                ; Play Tone

; TEXT BOXES     TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y
; COUNTERS            MIN | MAX | STEP1 | STEP2 | TYPE | WIDTH | HEIGHT | X | Y | OPCODE
gkwindow  init      1                ; Window, 1 to 9
; VALUE DISPLAY BOXES  LABEL  | WIDTH | HEIGHT | X | Y

; SLIDERS         MIN  | MAX | EXP | TYPE |  DISP  | WIDTH | HEIGHT | X  | Y
gkopt     init      1                ; Optional (Gaussian and Kaiser), 0 to 20
; SET INITIAL VALUES OF FLTK VALUATORS  VALUE | HANDLE

; 0-10
; SET INITIAL VALUES OF FLTK VALUATORS  VALUE | HANDLE

; INSTRUCTIONS AND INFO PANEL
; TEXT BOXES            TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

; END OF FLTK INTERFACE CODE
          instr     1                ; UPDATES FUNCTION TABLE
ktrig     changed   gkwindow, gkopt  ; SENSE IF ONE OF THE INPUT PARAMETERS FOR CREATING THE FUNCTION TABLE HAS BEEN CHANGED, OUTPUT A MOMENTARY 1 IF ONE HAS
          if ktrig=1 then            ; IF A PARAMETER FOR THE FUNCTION TABLE HAS BEEN CHANGED...
          reinit    UPDATE           ; ...BEGIN A REINITIALISATION PASS FROM LABEL 'UPDATE' IN ORDER TO CREATE THE FUNCTION TABLE. (THIS CANNOT BE DONE AT PERFORMANCE TIME)
UPDATE:                              ; A LABEL. BEGIN REINITIALISATION FROM HERE.
; CREATE THE GEN20 FUNCTION TABLE.
; FUNCTION TABLE NUMBER IS DEFINED EXPLICITLY (I.E. NOT ZERO) SO THAT THE OLD TABLE WILL BE OVER-WRITTEN EACH TIME A CHANGE IS MADE
iwindow   ftgen     1, 0, 4096, 20, i(gkwindow), 1, i(gkopt)
; MODIFY COUNTER LABEL DEPENDING ON WHICH WINDOW HAS BEEN CHOSEN
          if i(gkwindow)==1 then

          elseif i(gkwindow)==2 then

          elseif i(gkwindow)==3 then

          elseif i(gkwindow)==4 then

          elseif i(gkwindow)==5 then

          elseif i(gkwindow)==6 then

          elseif i(gkwindow)==7 then

          elseif i(gkwindow)==8 then

          elseif i(gkwindow)==9 then

          endif
          rireturn                   ; RETURN FROM REINITIALIZATION PASS
          endif                      ; END OF THIS CONDITIONAL BRANCH
aenv      oscili    1, 1, iwindow
asig      oscils    0.5, 300, 0
asig      =         asig*aenv
kamp      port      gkOnOff, 0.02
          outall    asig*kamp
          endin
</CsInstruments>
<CsScore>
i 1 0 36  ; INSTRUMENT 1 PLAYS A NOTE FOR 1 HOUR (AND KEEPS PERFORMANCE GOING)
</CsScore>
</CsoundSynthesizer>
