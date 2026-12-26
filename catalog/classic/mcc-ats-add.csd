<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-ats-add.csd: Additive Synthesis from an ATS File
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; FLTK INTERFACE CODE
; LABEL   | WIDTH | HEIGHT | X | Y

; SWITCHES                                  ON | OFF | TYPE | WIDTH | HEIGHT | X | Y | OPCODE | INS | STARTTIM | DUR
gkOnOff   init      1                                     ; On/Off

; NUMBER DISPLAY BOXES  WIDTH | HEIGHT | X | Y

; SLIDERS       MIN | MAX | EXP | TYPE | DISP    |  WIDTH | HEIGHT | X |  Y
gkptr     init      0.5                                   ; Pointer, 0 to 1
gkfmod    init      0.5                                   ; Pitch modulation, 0.25 to 4
gkspeed   init      0.1                                   ; Speed, -2 to 2
gkporttime init      0.01                                 ; Portamento time, 0 to 1
gkRvbAmt  init      0                                     ; Reverb amount, 0 to 1
; COUNTERS       MIN | MAX | STEP1 | STEP2 | TYPE | WIDTH | HEIGHT | POS_X | POS_Y | OPCODE
gkpartials init      30                                   ; Partials, 1 to 317
gkpartialoffset init      8                               ; P offset, 0 to 200
gkpartialincr init      7                                 ; P increment, 1 to 200
; GENERAL_TEXT_SETTINGS   SIZE | FONT |  ALIGN | RED | GREEN | BLUE

; BUTTON BANKS     TYPE | NUMX | NUMY | WIDTH | HEIGHT | X | Y | OPCODE | INS | STARTTIM | DUR
gkptrmode init      1
; GENERAL_TEXT_SETTINGS   SIZE | FONT |  ALIGN | RED | GREEN | BLUE

; TEXT BOXES     TYPE | FONT | SIZE | WIDTH | HEIGHT | X |  Y

; INITIAL VALUES OF SLIDERS
; OPCODE  VALUE | HANDLE

; INSTRUCTIONS AND INFO PANEL

; TEXT BOXES            TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

; END OF FLTK INTERFACE CODE
gisine    ftgen     0, 0, 65536, 10, 1
          instr     1

          if gkOnOff=0 then                               ; IF ON/OFF SWITCH IS OFF
          turnoff                                         ; TURN THIS INSTRUMENT OFF IMMEDIATELY
          endif                                           ; END OF THIS CONDITIONAL BRANCH
kporttime linseg    0, 0.001, 1                           ; RAMPING UP FUNCTION CONTRIBUTING TO PORTAMENTO TIME VARIABLE
ifilelen  filelen   "AndItsAll.ats"                       ; READ FILE LENGTH OF INPUT ATS ANALYSIS FILE
          if gkptrmode=0 then                             ; IF POINTER MODE SELECTION IS TO 'Pointer'...
kptr      portk     gkptr*ifilelen, kporttime*gkporttime  ; DEFINE TIME POINTER VALUE AND APPLY PORTAMENTO SMOOTHING
          else                                            ; OTHERWISE... (SPEED MODE SELECTED)
kptr      phasor    gkspeed/ifilelen                      ; POINTER CREATED USING A PHASOR
kptr      =         kptr*ifilelen                         ; PHASOR (0-1) RESCALED ACCORDING TO LENGTH OF ORIGINAL FILE
          endif                                           ; END OF THIS CONDITIONAL BRANCH
kfmod     portk     gkfmod, kporttime*gkporttime          ; APPLY PORTAMENTO SMOOTHING TO PITCH RATIO VARIABLE
ktrig     changed   gkpartials, gkpartialoffset, gkpartialincr ; IF ANY OF THE INPUT VARIABLES CHANGES GENERATE A MOMENTARY '1' AT THE OUTPUT
          if ktrig=1 then                                 ; IF AN I-RATE SLIDER VARIABLE HAS BEEN CHANGED...
          reinit    UPDATE                                ; ...BEGIN A RE-INITIALIZATION PASS FROM THE LABEL 'UPDATE'
          endif                                           ; END OF THIS CONDITIONAL BRANCH
UPDATE:                                                   ; LABEL 'UPDATE'
asig      ATSadd    kptr, kfmod, "AndItsAll.ats", gisine, i(gkpartials), i(gkpartialoffset), i(gkpartialincr) ; PERFORM ATS RESYNTHESIS
          rireturn
aRvbL, aRvbR reverbsc  asig, asig, 0.9, 8000              ; REVERB SIGNAL CREATED USING reverbsc
          outs      (asig+aRvbL*gkRvbAmt)*7.3, (asig+aRvbR*gkRvbAmt)*7.3
          endin
</CsInstruments>
<CsScore>
i 1 0 14
</CsScore>
</CsoundSynthesizer>
