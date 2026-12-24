<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-pvs-stencil.csd: Mask One Sound with Another
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; FLTK INTERFACE CODE
; LABEL        | WIDTH | HEIGHT | X | Y

; SWITCHES                              ON | OFF | TYPE | WIDTH | HEIGHT | X | Y | OPCODE | INS | STARTTIM | DUR
gkOnOff   init      1                           ; On/Off

; VALUE DISPLAY BOXES  LABEL | WIDTH | HEIGHT | X | Y

; SLIDERS       MIN | MAX | EXP | TYPE |     DISP   | WIDTH | HEIGHT | X  | Y
gkgain    init      0                           ; Gain, 0 to 1
gklevel   init      10                          ; Level, 0 to 100
gkDryWet  init      1                           ; Dry/Wet Mix, 0 to 1
gkOutGain init      1                           ; Output Gain, 0 to 2
; SET INITIAL VALUES FOR VALUATORS VALUE | HANDLE

; INSTRUCTIONS AND INFO PANEL                 WIDTH | HEIGHT | X | Y
; TEXT BOXES            TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

; END OF FLTK INTERFACE CODE
; STENCILLING FFT ANALYSIS IS STORED IN A GEN 43 FUNCTION TABLE (-VE GEN NUMBER SO THAT POST NORMALISATION IS SKIPPED)
; TABLE SIZE SHOUDL BE AT LEAST FFT_SIZE/2
ginoise   ftgen     0, 0, 131072, -43, "noise.pvx", 0
          instr     1
          if gkOnOff=0 then                     ; IF On/Off SWITCH IS SET TO 'Off'
          turnoff                               ; TURN THIS INSTRUMENT
          endif                                 ; END OF CONDITIONAL BRANCHING
asigin    diskin2   "sample.wav", 1, 0, 1       ; CREATE AUDIO SIGNAL OF AUDIO SAMPLE TO WHICH STENCILLING WILL BE APPLIED
fsigin    pvsanal   asigin, 1024, 256, 1024, 1  ; ANALYSE THE AUDIO SIGNAL THAT WAS CREATED IN INSTRUMENT 1. OUTPUT AN F-SIGNAL.

fres      pvstencil fsigin, gkgain, gklevel, ginoise ; APPLY STENCIL GATING
aresyn    pvsynth   fres                        ; RESYNTHESIZE THE f-SIGNAL AS AN AUDIO SIGNAL
amix      ntrpol    asigin, aresyn, gkDryWet    ; CREATE A MIX BETWEEN THE DRY (UNFILTERED) AND WET (FILTERED) SOUND
          outall    amix * gkOutGain            ; SEND THE RESCALED, RESYNTHESIZED SIGNAL TO THE AUDIO OUTPUTS
          endin
</CsInstruments>
<CsScore>
i 1 0 14
</CsScore>
</CsoundSynthesizer>
