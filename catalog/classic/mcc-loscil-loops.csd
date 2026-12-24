<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-loscil-loops.csd: loscil and loscil3
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; FLTK INTERFACE CODE
; LABEL             | WIDTH | HEIGHT | X | Y

; SWITCHES                                       ON | OFF | TYPE | WIDTH | HEIGHT | X | Y | OPCODE | INS | STARTTIM | DUR
gkOnOff   init      1                                           ; On/Off

; VALUE DISPLAY BOXES   LABEL  | WIDTH | HEIGHT | X | Y

; MIN | MAX | EXP | TYPE |     DISP   | WIDTH | HEIGHT | X  | Y
gkbeg1    init      .37                                         ; Loop Beginning 1 (i-rate), 0 to 1
gkend1    init      .42                                         ; Loop End 1 (i-rate), 0 to 1
gkbeg2    init      .5                                          ; Loop Beginning 2 (i-rate), 0 to 1
gkend2    init      .55                                         ; Loop End 2 (i-rate), 0 to 1
gkspeed   init      1                                           ; Speed, 0 to 2
gkrelease init      10                                          ; Release Time, .001 to 15
gkgain    init      0.7                                         ; Gain, 0 to 1
; COUNTERS             MIN | MAX | STEP1 | STEP2 | TYPE | WIDTH | HEIGHT | X | Y | OPCODE
gkfn      init      2                                           ; Function Table 1=Drums 2=Voice (i-rate), 1 to 2
gkmode1   init      1                                           ; Sustain_Loop 0=No_Looping 1=Fwd_Looping 2=Fwd_Bwd_Looping (i-rate), 0 to 2
gkmode2   init      2                                           ; Release_Loop 0=No_Looping 1=Fwd_Looping 2=Fwd_Bwd_Looping (i-rate), 0 to 2

; GENERAL_TEXT_SETTINGS   SIZE | FONT | ALIGN | RED | GREEN | BLUE
; FLBUTBANK  TYPE | NUMX | NUMY | WIDTH | HEIGHT | X | Y | IOPCODE | P1 | P2 | P3
gklosciltype init      0
; GENERAL_TEXT_SETTINGS   SIZE | FONT | ALIGN | RED | GREEN | BLUE

; TEXT BOXES     TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

; SET INITIAL VALUES   VALUE | HANDLE

; INSTRUCTIONS AND INFO PANEL                 WIDTH | HEIGHT | X | Y
; TEXT BOXES            TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

; END OF FLTK INTERFACE CODE
          instr     1
          if gkOnOff=0 then                                     ; IF On/Off SWITCH IS SET TO 'OFF'...
          turnoff                                               ; TURN THIS INSTRUMENT OFF
          endif                                                 ; END OF CONDITIONAL BRANCHING
kSwitch   changed   gkfn, gkbeg1, gkend1, gkbeg2, gkend2, gkrelease, gkmode1, gkmode2 ; GENERATE A MOMENTARY '1' PULSE IN OUTPUT 'kSwitch' IF ANY OF THE SCANNED INPUT VARIABLES CHANGE. (OUTPUT 'kSwitch' IS NORMALLY ZERO)
          if kSwitch=1 then                                     ; IF I-RATE VARIABLE CHANGE TRIGGER IS '1'...
          reinit    UPDATE                                      ; BEGIN A REINITIALISATION PASS FROM LABEL 'UPDATE'
          endif
UPDATE:
ifn       =         i(gkfn)                                     ; FUNCTION TABLE NUMBER OF SOURCE SOUND
ifilelen  =         nsamp(ifn)                                  ; LENGTH OF THE SAMPLE IN SAMPLES
ibeg1     =         ifilelen * i(gkbeg1)
iend1     =         ifilelen * i(gkend1)
ibeg2     =         ifilelen * i(gkbeg2)
iend2     =         ifilelen * i(gkend2)
aenv      linsegr   0, (.01), 1, i(gkrelease), 0
asigloscil loscil    aenv, gkspeed, ifn, 1, i(gkmode1), ibeg1, iend1, i(gkmode2), ibeg2, iend2 ; READ GEN01 FUNCTION TABLE USING loscil OPCODE
asigloscil3 loscil3   aenv, gkspeed, ifn, 1, i(gkmode1), ibeg1, iend1, i(gkmode2), ibeg2, iend2 ; READ GEN01 FUNCTION TABLE USING loscil3 OPCODE
          rireturn                                              ; RETURN FROM REINITIALISATION PASS TO PERFORMANCE TIME PASSES
          if gklosciltype==0 then                               ; THE NEXT LINE OF CODE CONDITIONALLY EXECUTED IF gklosciltype==0 (FLTK 3-WAY SWITCH)
asig      =         asigloscil                                  ; ASSIGN THE AUDIO SIGNAL asigloscil TO THE AUDIO VARIABLE asig
          elseif gklosciltype==1 then                           ; THE NEXT LINE OF CODE CONDITIONALLY EXECUTED IF gklosciltype==1 (FLTK 3-WAY SWITCH)
asig      =         asigloscil3                                 ; ASSIGN THE AUDIO SIGNAL asigloscil3 TO THE AUDIO VARIABLE asig
          endif
          outs      asig * gkgain, asig * gkgain
          endin
</CsInstruments>
<CsScore>
; Num | init_time | size | gen_routine | file_path | in_skip | format | channel
f 1 0 524289 -1 "808loopMono.wav" 0 4 0
f 2 0 262145 -1 "AndItsAll.wav" 0 4 0
f 101 0 129 -7 0 129 1  ; STRAIGHT LINE - NORMAL LOOPING
f 102 0 129 -7 0 65 1 65 0  ; TRIANGLE SHAPE - FORWARD BACKWARD LOOPING
; INSTR | START | DURATION

i 1 0 14
</CsScore>
</CsoundSynthesizer>
