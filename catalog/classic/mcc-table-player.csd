<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-table-player.csd: A Player from table and phasor
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; FLTK INTERFACE CODE
; LABEL                    | WIDTH | HEIGHT | X | Y

; SWITCHES                                       ON | OFF | TYPE | WIDTH | HEIGHT | X | Y | OPCODE | INS | STARTTIM | DUR
gkOnOff   init      1                        ; On/Off

; VALUE DISPLAY BOXES   LABEL  | WIDTH | HEIGHT | X | Y

; SLIDERS                   MIN | MAX | EXP | TYPE |     DISP   | WIDTH | HEIGHT | X  | Y
gkloopbegin init      0                      ; Loop Begin Point, 0 to 1
gkloopend init      1                        ; Loop End Point, 0 to 1
gkspeed   init      1                        ; Speed, -2 to 2
gkgain    init      0.7                      ; Gain, 0 to 1
gkporttime init      0                       ; Portamento Time, 0 to 1
; COUNTERS         MIN | MAX | STEP1 | STEP2 | TYPE | WIDTH | HEIGHT | X | Y | OPCODE
gkfn      init      1                        ; Function Table 1=Drums 2=Voice, 1 to 2
gkloopfn  init      1                        ; 1=Normal_Looping 2=Fwd_Bwd_Looping, 1 to 2

; GENERAL_TEXT_SETTINGS   SIZE | FONT | ALIGN | RED | GREEN | BLUE
; FLBUTBANK  TYPE | NUMX | NUMY | WIDTH | HEIGHT | X | Y | IOPCODE | P1 | P2 | P3
gktabletype init      0
; GENERAL_TEXT_SETTINGS   SIZE | FONT | ALIGN | RED | GREEN | BLUE

; TEXT BOXES     TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

; SET INITIAL VALUES FOR SLIDERS  |VALUE | HANDLE

; INSTRUCTIONS AND INFO PANEL                 WIDTH | HEIGHT | X | Y
; TEXT BOXES            TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

; END OF FLTK INTERFACE CODE
; SOUND FILES
; NUM | INIT_TIME | SIZE | GEN_ROUTINE |  FILE_PATH       | IN_SKIP | FORMAT | CHANNEL(0=ALL_CHANNELS 1=LEFT_CHANNEL)
gifile1   ftgen     0, 0, 524289, 1, "808loopMono.wav", 0, 4, 0
gifile2   ftgen     0, 0, 524289, 1, "AndItsAll.wav", 0, 4, 1
; POINTER FUNCTIONS:
giline    ftgen     0, 0, 129, -7, 0, 129, 1 ; STRAIGHT LINE - USED FOR POINTER NORMAL LOOPING
gitri     ftgen     0, 0, 129, -7, 0, 65, 1, 65, 0 ; TRIANGLE SHAPE - USED FOR POINTER FORWARD-BACKWARD LOOPING
; INSTR | START | DURATION
          instr     1
          if gkOnOff==0 then                 ; IF On/Off SWITCH IS SET TO 'OFF'...
          turnoff                            ; TURN THIS INSTRUMENT OFF
          endif                              ; END OF CONDITIONAL BRANCHING
kSwitch   changed   gkfn, gkloopfn           ; GENERATE A MOMENTARY '1' PULSE IN OUTPUT 'kSwitch' IF ANY OF THE SCANNED INPUT VARIABLES CHANGE. (OUTPUT 'kSwitch' IS NORMALLY ZERO)
          if kSwitch=1 then                  ; IF I-RATE VARIABLE CHANGE TRIGGER IS '1'...
          reinit    UPDATE                   ; BEGIN A REINITIALISATION PASS FROM LABEL 'UPDATE'
          endif
UPDATE:
kporttime linseg    0, .001, 1, 1, 1         ; CREATE A RAMPING UP VARIBLE FOR PORTAMENTO TIME
kporttime =         kporttime * gkporttime   ; MULTIPLY RAMPING UP VARIABLE FROM THE PREVIOUS LINE BY THE OUTPUT FROM THE 'PORTAMENTO TIME' SLIDER
kloopbegin lineto    gkloopbegin, kporttime  ; APPLY PORTAMENTO TO THE NAMED VARIABLE
kloopend  lineto    gkloopend, kporttime     ; APPLY PORTAMENTO TO THE NAMED VARIABLE
ifn       =         i(gkfn)+gifile1-1        ; FUNCTION TABLE NUMBER OF SOURCE SOUND
ifilelen  =         nsamp(ifn)/sr            ; LENGTH OF THE SAMPLE IN SECONDS
kloopbegin =         kloopbegin * ifilelen   ; RESCALE gkloopbegin (RANGE 0-1) TO BE WITHIN THE RANGE 0-FILE_LENGTH. THIS ALLOW THE EASY INTERCHANGE OF SOUND FILES. NEW OUTPUT VARIABLE kloopbegin.
kloopend  =         kloopend * ifilelen      ; RESCALE gkloopend (RANGE 0-1) TO BE WITHIN THE RANGE 0-FILE_LENGTH. THIS ALLOW THE EASY INTERCHANGE OF SOUND FILES. NEW OUTPUT VARIABLE kloopend.
klooplen  =         kloopend - kloopbegin    ; DERIVE LOOP LENGTH FROM LOOP START AND END POINTS
; NUMERATOR | DENOMINATOR | SUBSTUTION_VALUE_(IF_DENOMINATOR=0)
kphasFrq  divz      gkspeed, klooplen, .00001
; THE DIVZ OPCODE IS USED HERE TO PREVENT DIVISIONS BY ZERO (DIVISION BY ZERO MEANS CRASH!)
; IN SITUATIONS WHERE klooplen=0 (I.E. WHEN kloopend=kloopbegin)
; IN NORMAL OPERATION kphasFrq=gkspeed/klooplen
; BUT IF klooplen=0 THEN kphasFrq IS GIVEN THE VALUE SUBSITUTION VALUE .00001
kptr      phasor    kphasFrq                 ; POINTER IS CREATED WITH FREQUENCY kphasFrq
iloopfn   =         giline+i(gkloopfn)-1     ; FUNCTION TABLE THAT DEFINES THE LOOP POINTER MOVEMENT: 'FORWARD' OR 'FORWARD-BACKWARD'
kphasFrq  =         (iloopfn = gitri ? kphasFrq*.5 : kphasFrq) ; IF LOOP POINTER MOVEMENT IS 'FORWARD-BACKWARD' THEN POINTER FREQUENCY SHOULD BE HALVED
; OUTPUT  OPCODE AMPLITUDE | FREQUENCY | FUNCTION_TABLE
kptr      oscili    1, kphasFrq, iloopfn     ; CREATE POINTER MOVEMENT
kinskip   =         (kloopbegin < kloopend ? kloopbegin : kloopend)
; A NEW VARIABLE IS CREATED THAT IS DEPENDENT UPON A CONDITIONAL STATEMENT
; IF kloopbegin < kloopend THEN kinskip=kloopbegin
; OTHERWISE kinskip=kloopend
; IN OTHER WORDS iinskip IS ALWAYS EQUAL TO WHICHEVER IS LESS BETWEEN iloopbegin AND iloopend.
; THE REASON FOR USING THIS CONDITIONAL IS TO CREATE A TRUE VALUE FOR THE 'NEAREST' LOOP POINT IN THE LOOP
; THE VARIABLE CREATED, iinskip, IS NEEDED IN THE NEXT LINE
kptr      =         (kptr*abs(klooplen)) + kinskip
; kptr IS RESCALED TO MATCH THE LENGTH OF THE LOOP DEFINED BY iloopbegin AND iloopend
; AND IS ALSO RESCALED TO COMPESATE FOR ANY 'inskip' INTO THE SOUNDFILE
aptr      interp    kptr                     ; a-rate VERSION OF kptr IS CREATED
          if gktabletype==0 then             ; THE NEXT LINE OF CODE CONDITIONALLY EXECUTED IF gktabletype==0 (FLTK 3-WAY SWITCH)
asig      table     aptr*sr, ifn             ; READ GEN01 FUNCTION TABLE USING table OPCODE
          elseif gktabletype==1 then         ; THE NEXT LINE OF CODE CONDITIONALLY EXECUTED IF gktabletype==1 (FLTK 3-WAY SWITCH)
asig      tablei    aptr*sr, ifn             ; READ GEN01 FUNCTION TABLE USING tablei OPCODE
          elseif gktabletype==2 then         ; THE NEXT LINE OF CODE CONDITIONALLY EXECUTED IF gktabletype==2 (FLTK 3-WAY SWITCH)
asig      table3    aptr*sr, ifn             ; READ GEN01 FUNCTION TABLE USING tabl3 OPCODE
          endif
          rireturn                           ; RETURN FROM REINITIALISATION PASS TO PERFORMANCE TIME PASSES
          outs      asig * gkgain, asig * gkgain
          endin
</CsInstruments>
<CsScore>
i 1 0 14
</CsScore>
</CsoundSynthesizer>
