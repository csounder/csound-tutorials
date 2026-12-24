<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-pvs-smooth.csd: Smooth Every Bin
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; FLTK INTERFACE CODE
; LABEL               | WIDTH | HEIGHT | X | Y

; BORDERS    TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

; SWITCHES                              ON | OFF | TYPE | WIDTH | HEIGHT | X | Y | OPCODE | INS | STARTTIM | DUR
gkOnOff   init      1                         ; On/Off

; VALUE DISPLAY BOXES  LABEL | WIDTH | HEIGHT | X | Y

; SLIDERS       MIN | MAX | EXP | TYPE |  DISP  | WIDTH | HEIGHT | X  | Y
gkacf     init      1                         ; Amplitude Cutoff Frequency, 0 to 1
gkfcf     init      1                         ; Frequencies Cutoff Frequency, 0 to 1
gkgain    init      1                         ; Output Gain, 0 to 8
gkdrywet  init      1                         ; Dry Wet Mix, 0 to 1
; GENERAL_TEXT_SETTINGS   SIZE | FONT |  ALIGN | RED | GREEN | BLUE

; FLBUTBANK  TYPE | NUMX | NUMY | WIDTH | HEIGHT | X | Y | OPCODE
gkinput   init      1
gkFFTattributes init      3
; GENERAL_TEXT_SETTINGS   SIZE | FONT |  ALIGN | RED | GREEN | BLUE

; TEXT BOXES      TYPE | FONT | SIZE | WIDTH | HEIGHT | X |  Y

; TEXT BOXES          TYPE | FONT | SIZE | WIDTH | HEIGHT | X |  Y

; SET INITIAL VALUES FOR SLIDERS  |VALUE | HANDLE

; INSTRUCTIONS AND INFO PANEL                 WIDTH | HEIGHT | X | Y
; TEXT BOXES            TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

; END OF FLTK INTERFACE CODE
giFFTattributes0 ftgen     1, 0, 4, -2, 256, 128, 256, 1
giFFTattributes1 ftgen     2, 0, 4, -2, 512, 128, 512, 1
giFFTattributes2 ftgen     3, 0, 4, -2, 1024, 128, 1024, 1
giFFTattributes3 ftgen     4, 0, 4, -2, 2048, 256, 2048, 1
          instr     1                         ;
          if gkOnOff=0 then                   ; IF On/Off SWITCH IS SET TO 'Off'
          turnoff                             ; TURN THIS INSTRUMENT
          endif                               ; END OF CONDITIONAL BRANCHING
          if gkinput=0 then                   ; IF 'INPUT' SWITCH IS SET TO 'Live Input' THEN IMPLEMENT THE NEXT LINE OF CODE
asig      diskin2   "fox.wav", 1, 0, 1        ; the live input
          elseif gkinput=1 then               ; IF 'INPUT' SWITCH IS SET TO 'Voice' THEN IMPLEMENT THE NEXT LINE OF CODE
; OUTPUT  OPCODE  FILE_PATH       | SPEED | INSKIP | WRAPAROUND (1=ON)
asig      diskin2   "AndItsAll.wav", 1, 0, 1  ; READ A STORED AUDIO FILE FROM THE HARD DRIVE
          else                                ; IF 'INPUT' SWITCH IS NOT SET TO 'STORED FILE' THEN IMPLEMENT THE NEXT LINE OF CODE
; OUTPUT  OPCODE  FILE_PATH       | SPEED | INSKIP | WRAPAROUND (1=ON)
asig      diskin2   "loop.wav", 1, 0, 1       ; READ A STORED AUDIO FILE FROM THE HARD DRIVE
          endif                               ; END OF 'IF'...'THEN' BRANCHING
kSwitch   changed   gkFFTattributes           ; GENERATE A MOMENTARY '1' PULSE IN OUTPUT 'kSwitch' IF ANY OF THE SCANNED INPUT VARIABLES CHANGE. (OUTPUT 'kSwitch' IS NORMALLY ZERO)
          if kSwitch=1 then                   ; IF I-RATE VARIABLE CHANGE TRIGGER IS '1'...
          reinit    START                     ; BEGIN A REINITIALISATION PASS FROM LABEL 'START'
          endif                               ; END OF CONDITIONAL BRANCHING
START:                                        ; LABEL
iFFTsize  table     0, i(gkFFTattributes)+1
ioverlap  table     1, i(gkFFTattributes)+1
iwinsize  table     2, i(gkFFTattributes)+1
iwintype  table     3, i(gkFFTattributes)+1
fsig1     pvsanal   asig, iFFTsize, ioverlap, iwinsize, iwintype ; ANALYSE THE AUDIO SIGNAL THAT WAS CREATED IN INSTRUMENT 1. OUTPUT AN F-SIGNAL.
fsig2     pvsmooth  fsig1, gkacf, gkfcf
aresyn    pvsynth   fsig2                     ; RESYNTHESIZE THE f-SIGNAL AS AN AUDIO SIGNAL
amix      ntrpol    asig, aresyn, gkdrywet
          outs      (amix * gkgain)*.86, (amix * gkgain)*.86 ; SEND THE RESCALE, RESYNTHESIZED SIGNAL TO THE AUDIO OUTPUTS
          rireturn                            ; RETURN FROM REINITIALISATION PASS TO PERFORMANCE TIME PASSES
          endin
</CsInstruments>
<CsScore>
i 1 0 14
</CsScore>
</CsoundSynthesizer>
