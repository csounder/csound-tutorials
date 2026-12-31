<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-distort1.csd: Distort1
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; FLTK INTERFACE CODE
; LABEL      | WIDTH | HEIGHT | X | Y

; SWITCHES                                      ON | OFF | TYPE | WIDTH | HEIGHT | X | Y | OPCODE | INS | STARTTIM | DUR
gkOnOff   init      1                                           ; On/Off

; VALUE DISPLAY BOXES LABEL | WIDTH | HEIGHT | X | Y

; LABEL                 | MIN | MAX | EXP | TYPE |  DISP      | WIDTH | HEIGHT | X  | Y
gkfrq     init      200                                         ; Sine frequency, 30 to 3000
gkpregain init      10                                          ; Pregain, 0.001 to 100
gkpostgain init      .4                                         ; Postgain, 0.001 to 1
gkshape1  init      0                                           ; Shape 1, 0 to 1
gkshape2  init      0                                           ; Shape 2, 0 to 1
; GENERAL_TEXT_SETTINGS   SIZE | FONT |  ALIGN | RED | GREEN | BLUE

; BUTTON BANKS     TYPE | NUMX | NUMY | WIDTH | HEIGHT | X | Y | OPCODE
gkinput   init      0
; GENERAL_TEXT_SETTINGS   SIZE | FONT |  ALIGN | RED | GREEN | BLUE

; TEXT BOXES     TYPE | FONT | SIZE | WIDTH | HEIGHT | X |  Y

; SET INITIAL VALUES FOR SLIDERS |VALUE | HANDLE

; INSTRUCTIONS AND INFO PANEL                 WIDTH | HEIGHT | X | Y
; TEXT BOXES            TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

; END OF FLTK INTERFACE CODE
gisine    ftgen     0, 0, 1025, 10, 1
          instr     1
          if gkOnOff=0 then                                     ; IF ON/OFF SWITCH IS OFF...
          turnoff                                               ; TURN THIS INSTRUMENT OFF
          endif                                                 ; END OF CONDITIONAL BRANCHING
          if gkinput==0 then
asigL, asigR diskin2   "808loop.wav", 1, 0, 1                   ; AUDIO SIGNAL READ FROM DISC
          else
asigL     poscil    1, gkfrq, gisine
asigR     =         asigL
          endif
adistortL distort1  asigL, gkpregain, gkpostgain, gkshape1, gkshape2, 1 ; CREATE 'distort1' SIGNAL
adistortR distort1  asigR, gkpregain, gkpostgain, gkshape1, gkshape2, 1 ; CREATE 'distort1' SIGNAL
          outs      (adistortL*3.5)*0.224, (adistortR*3.5)*0.224                ; SEND AUDIO TO OUTPUTS
          endin
</CsInstruments>
<CsScore>
i 1 0 14
</CsScore>
</CsoundSynthesizer>
