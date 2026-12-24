<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-pvs-minimum.csd: Analysis and Back Again
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; FLTK INTERFACE CODE
; LABEL                 | WIDTH | HEIGHT | X | Y

; SWITCHES                             ON | OFF | TYPE | WIDTH | HEIGHT | X | Y | OPCODE | INS | STARTTIM | DUR
gkOnOff   init      1                         ; On/Off

; VALUE_DISPLAY_BOXES    WIDTH | HEIGHT | X | Y

; SLIDERS                  MIN |  MAX | EXP | TYPE | DISP    | WIDTH | HEIGHT | X | Y
gkGain    init      0.5                       ; Gain, 0 to 1
; GENERAL_TEXT_SETTINGS   SIZE | FONT |  ALIGN | RED | GREEN | BLUE

; FLBUTBANK  TYPE | NUMX | NUMY | WIDTH | HEIGHT | X | Y | OPCODE
gkinput   init      1
; GENERAL_TEXT_SETTINGS   SIZE | FONT |  ALIGN | RED | GREEN | BLUE

; TEXT BOXES      TYPE | FONT | SIZE | WIDTH | HEIGHT | X |  Y

; SET INITIAL VALUES FOR SLIDERS  VALUE | HANDLE

; INSTRUCTIONS AND INFO PANEL                 WIDTH | HEIGHT | X | Y
; TEXT BOXES            TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

; END OF FLTK INTERFACE CODE
          instr     1
          if gkOnOff=0 then                   ; SENSE FLTK ON/OFF SWITCH
          turnoff                             ; TURN THIS INSTRUMENT OFF IMMEDIATELY
          endif
          if gkinput=1 then                   ; IF 'INPUT' SWITCH IS SET TO 'STORED FILE' THEN IMPLEMENT THE NEXT LINE OF CODE
; OUTPUT  OPCODE  FILE_PATH       | SPEED | INSKIP | WRAPAROUND (1=ON)
asig      diskin2   "AndItsAll.wav", 1, 0, 1  ; READ A STORED AUDIO FILE FROM THE HARD DRIVE
          else                                ; IF 'INPUT' SWITCH IS NOT SET TO 'STORED FILE' THEN IMPLEMENT THE NEXT LINE OF CODE
asig      diskin2   "fox.wav", 1, 0, 1        ; the live input
          endif
; OUTPUT  OPCODE  INPUT | IFFTSIZE | IOVERLAP | IWINSIZE | IWINTYPE [, IFORMAT] [, IINIT]
fsig      pvsanal   asig, 1024, 256, 1024, 1  ; ANALYSE THE AUDIO SIGNAL AND CREATE AN 'F' SIGNAL (OPTIONAL INPUT ARGUMENTS ARE OMITTED)
; OUTPUT  OPCODE  INPUT
aresyn    pvsynth   fsig                      ; RESYNTHESIZE THE f-SIGNAL AS AN AUDIO SIGNAL
          outs      aresyn * gkGain, aresyn * gkGain ; SEND THE RESYNTHESIZED SIGNAL TO THE AUDIO OUTPUTS AND RESCALE GAIN USING ON-SCREEN SLIDER
          endin
</CsInstruments>
<CsScore>
i 1 0 14
</CsScore>
</CsoundSynthesizer>
