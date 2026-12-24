<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-delay-shifter-one.csd: The Delay as Pitch Shifter, First Try
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; FLTK INTERFACE CODE
; LABEL                    | WIDTH | HEIGHT | X | Y

; SWITCHES                                             ON | OFF | TYPE | WIDTH | HEIGHT | X | Y | OPCODE | INS | STARTTIM | DUR
gkOnOff   init      1                   ; On/Off

; GENERAL_TEXT_SETTINGS   SIZE | FONT |  ALIGN | RED | GREEN | BLUE

; BUTTON BANKS     TYPE | NUMX | NUMY | WIDTH | HEIGHT | X | Y | OPCODE
gkinput   init      0
; GENERAL_TEXT_SETTINGS   SIZE | FONT |  ALIGN | RED | GREEN | BLUE

; TEXT BOXES      TYPE | FONT | SIZE | WIDTH | HEIGHT | X |  Y

; VALUE_DISPLAY_BOXES     WIDTH | HEIGHT | X | Y

; SLIDERS                     MIN |  MAX | EXP | TYPE | DISP    | WIDTH | HEIGHT | X | Y
gkGain    init      .5                  ; Gain, 0 to 1
gktrans   init      0                   ; Transposition (semitones), -24 to 24
gkdlt     init      .05                 ; Delay Time, .001 to .2
; SET_INITIAL_VALUES  VALUE | HANDLE

; INSTRUCTIONS AND INFO PANEL
; TEXT BOXES            TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

; END OF FLTK INTERFACE CODE

          instr     1                   ; PLAYS FILE
          if gkOnOff=0 then             ; SENSE FLTK ON/OFF SWITCH
          turnoff                       ; TURN THIS INSTRUMENT OFF IMMEDIATELY
          endif                         ; END OF CONDITIONAL BRANCHING
          if gkinput=0 then
; OUTPUT  OPCODE FILE           | SPEED | INSKIP | LOOPING (0=OFF 1=ON)
asig      diskin2   "AndItsAll.wav", 1, 0, 1
          else
asig      diskin2   "fox.wav", 1, 0, 1  ; the live input
          endif
gasig     =         asig * gkGain       ; RESCALE AUDIO SIGNAL WITH ON-SCREEN GAIN SLIDER
          endin

          instr     2                   ; PITCH SHIFTER-DELAY INSTRUMENT
kporttime linseg    0, 0.001, 0.005, 1, 0.005 ; CREATE A VARIABLE FUNCTION THAT RAPIDLY RAMPS UP TO A SET VALUE
ktrans    portk     gktrans, kporttime  ; SMOOTH CHANGES IN SLIDER VARIABLE
kdlt      portk     gkdlt, kporttime    ; SMOOTH CHANGES IN SLIDER VARIABLE
koctfract =         ktrans/12           ; TRANSPOSITION AS FRACTION OF AN OCTAVE
kratio    =         octave(koctfract)   ; RATIO TO PRODUCE PITCH SHIFT
krate     =         (kratio-1)/kdlt     ; SUBTRACT 1/1 SPEED
aphase    phasor    -krate              ; MOVING PHASE 1 - 0
aignore   delayr    .2                  ; ALLOC DELAY LINE
adelsig   deltap3   aphase * kdlt       ; VARIABLE TAP
          delayw    gasig               ; WRITE AUDIO TO THE BEGINNING OF THE DELAY BUFFER
          outs      adelsig, adelsig
          clear     gasig               ; CLEAR THE GLOBAL AUDIO SEND VARIABLES
          endin
</CsInstruments>
<CsScore>
; INSTR | START | DURATION
i 2 0 -1  ; INSTRUMENT 2 PLAYS A HELD NOTE

i 1 0 14
</CsScore>
</CsoundSynthesizer>
