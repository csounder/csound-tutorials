<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-pvs-band.csd: A Bandpass in the Spectrum
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; FLTK INTERFACE CODE
; LABEL      | WIDTH | HEIGHT | X | Y

; BORDERS    TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

; SWITCHES                             ON | OFF | TYPE | WIDTH | HEIGHT | X | Y | OPCODE | INS | STARTTIM | DUR
gkOnOff   init      1                        ; On/Off

; VALUE DISPLAY BOXES  LABEL | WIDTH | HEIGHT | X | Y

; SLIDERS                  MIN   | MAX | EXP | TYPE |   DISP   | WIDTH | HEIGHT | X  | Y
gklowcut  init      500                      ; Low Cut, 20 to 20000
gklowfull init      550                      ; Low Full, 20 to 20000
gkhighcut init      1000                     ; High Cut, 20 to 20000
gkhighfull init      900                     ; High Full, 20 to 20000
gktype    init      0                        ; Curve Type, -5 to 5
; GENERAL_TEXT_SETTINGS   SIZE | FONT |  ALIGN | RED | GREEN | BLUE

; BUTTON BANKS         TYPE | NUMX | NUMY | WIDTH | HEIGHT | X | Y | OPCODE
gkinput   init      1
gkFFTattributes init      1
; GENERAL_TEXT_SETTINGS   SIZE | FONT |  ALIGN | RED | GREEN | BLUE

; TEXT BOXES      TYPE | FONT | SIZE | WIDTH | HEIGHT | X |  Y

; TEXT BOXES          TYPE | FONT | SIZE | WIDTH | HEIGHT | X |  Y

; SET INITIAL VALUES FOR SLIDERS  |VALUE | HANDLE

; INSTRUCTIONS AND INFO PANEL                 WIDTH | HEIGHT | X | Y
; TEXT BOXES            TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

; END OF FLTK INTERFACE CODE
          instr     1
          if gkOnOff=0 then                  ; IF On/Off SWITCH IS SET TO 'OFF'...
          turnoff                            ; TURN THIS INSTRUMENT OFF
          endif                              ; END OF CONDITIONAL BRANCHING
kSwitch   changed   gkFFTattributes          ; GENERATE A MOMENTARY '1' PULSE IN OUTPUT 'kSwitch' IF ANY OF THE SCANNED INPUT VARIABLES CHANGE. (OUTPUT 'kSwitch' IS NORMALLY ZERO)
          if kSwitch=1 then                  ; IF I-RATE VARIABLE IS CHANGED...
          reinit    UPDATE                   ; BEGIN A REINITIALISATION PASS IN ORDER TO EFFECT THIS CHANGE. BEGIN THIS PASS AT LABEL ENTITLED 'UPDATE' AND CONTINUE UNTIL rireturn OPCODE
          endif                              ; END OF CONDITIONAL BRANCHING
UPDATE:                                      ; LABEL
          if gkinput=0 then                  ; IF 'INPUT' SWITCH IS SET TO 'Live Input' THEN IMPLEMENT THE NEXT LINE OF CODE
asig      diskin2   "fox.wav", 1, 0, 1       ; the live input
          elseif gkinput=1 then              ; IF 'INPUT' SWITCH IS SET TO 'Songpan' THEN IMPLEMENT THE NEXT LINE OF CODE
; OUTPUT  OPCODE  FILE_PATH       | SPEED | INSKIP | WRAPAROUND (1=ON)
asig, aR  diskin2   "Songpan.wav", 1, 0, 1   ; READ A STORED AUDIO FILE FROM THE HARD DRIVE
          else                               ; IF 'INPUT' SWITCH IS NOT SET TO 'STORED FILE' THEN IMPLEMENT THE NEXT LINE OF CODE
; OUTPUT  OPCODE  FILE_PATH       | SPEED | INSKIP | WRAPAROUND (1=ON)
asig      diskin2   "loop.wav", 1, 0, 1      ; READ A STORED AUDIO FILE FROM THE HARD DRIVE
          endif                              ; END OF 'IF'...'THEN' BRANCHING
iFFTsize  table     0, i(gkFFTattributes)+1  ; READ FFT SIZE FROM APPROPRIATE TABLE
ioverlap  table     1, i(gkFFTattributes)+1  ; READ OVERLAP SIZE FROM APPROPRIATE TABLE
iwinsize  table     2, i(gkFFTattributes)+1  ; READ WINDOW SIZE FROM APPROPRIATE TABLE
iwintype  table     3, i(gkFFTattributes)+1  ; READ WINDOW TYPE FROM APPROPRIATE TABLE
fsig1     pvsanal   asig, iFFTsize, ioverlap, iwinsize, iwintype ; ANALYSE THE AUDIO SIGNAL. OUTPUT AN F-SIGNAL.
fsig2     pvsbandp  fsig1, gklowcut, gklowfull, gkhighfull, gkhighcut, gktype ; PERFORM fsig BAND PASS FILTERING
; OUTPUT  OPCODE  INPUT
aresyn    pvsynth   fsig2                    ; RESYNTHESIZE THE f-SIGNAL AS AN AUDIO SIGNAL
          outs      aresyn, aresyn           ; SEND THE RESYNTHESIZED SIGNAL TO THE AUDIO OUTPUTS
          rireturn
          endin
</CsInstruments>
<CsScore>
f 1 0 4 -2 512 256 1024 1
f 2 0 4 -2 1024 256 1024 1
f 3 0 4 -2 2048 256 2048 1
f 4 0 4 -2 4096 256 4096 1

i 1 0 14
</CsScore>
</CsoundSynthesizer>
