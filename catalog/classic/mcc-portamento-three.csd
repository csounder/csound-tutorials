<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-portamento-three.csd: Four Kinds of Portamento
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; FLTK INTERFACE CODE

; LABEL | WIDTH | HEIGHT | X | Y

; VALUE DISPLAY BOXES   WIDTH | HEIGHT | X |  Y

; SLIDERS                   MIN  |   MAX | EXP | TYPE |   DISP     | WIDTH | HEIGHT | X | Y
gkporttime init      0.1                          ; Portamento Time, 0 to 1
gkcurve   init      2                             ; Curve (s-curve), -8 to 8

; GENERAL_TEXT_SETTINGS   SIZE | FONT |  ALIGN | RED | GREEN | BLUE

; BUTTON BANKS     TYPE | NUMX | NUMY | WIDTH | HEIGHT | X | Y | OPCODE
gktype    init      0

; GENERAL_TEXT_SETTINGS   SIZE | FONT |  ALIGN | RED | GREEN | BLUE

; TEXT BOXES      TYPE | FONT | SIZE | WIDTH | HEIGHT | X |  Y

; SET INITIAL VALUES   VALUE | HANDLE

; INSTRUCTIONS AND INFO PANEL

; TEXT BOXES            TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

; END OF FLTK INTERFACE CODE

          opcode    sspline, k, Kiii
kdur, istart, iend, icurve xin                    ; READ IN INPUT ARGUMENTS
imid      =         istart+((iend-istart)/2)      ; SPLINE MID POINT VALUE
isspline  ftgentmp  0, 0, 4096, -16, istart, 4096*0.5, icurve, imid, (4096/2)-1, -icurve, iend ; GENERATE 'S' SPLINE
kspd      =         i(kdur)/kdur                  ; POINTER SPEED AS A RATIO (WITH REFERENCE TO THE ORIGINAL DURATION)
kptr      init      0                             ; POINTER INITIAL VALUE
kout      tablei    kptr, isspline                ; READ VALUE FROM TABLE
kptr      limit     kptr+((ftlen(isspline)/(i(kdur)*kr))*kspd), 0, ftlen(isspline)-1 ; INCREMENT THE POINTER BY THE REQUIRED NUMBER OF TABLE POINTS IN ONE CONTROL CYCLE AND LIMIT IT BETWEEN FIRST AND LAST TABLE POINT - FINAL VALUE WILL BE HELD IF POINTER ATTEMPTS TO EXCEED TABLE DURATION
          xout      kout                          ; SEND VALUE BACK TO CALLER INSTRUMENT
          endop

          instr     1                             ; NOTE ON/OFF AND PITCH REGISERING INSTRUMENT. THIS INSTRUMENT WILL BE TRIGGERED BY NOTE PLAYED ON THE MIDI KEYBOARD
inum      =         p4                            ; READ IN MIDI NOTE NUMBERS
gknum     =         inum                          ; CREATE A K-RATE GLOBAL VARIABLE VERSION OF MIDI PITCH THAT WILL BE USED IN INSTRUMENT 2.
iInstr    =         2
iactive   active    iInstr
          if iactive=0 then
; p4
          event_i   "i", iInstr, 0, -1, p1        ; THE VERY FIRST MIDI NOTE PLAYED WILL TRIGGER AN INFINITELY HELD NOTE IN INSTR 2. THE maxalloc SETTING IN THE ORCHESTRA HEADER WILL PREVENT ANY FURTHER TRIGGERINGS.
          endif
          endin

          instr     2                             ; SOUND PRODUCING INSTRUMENT
kactive   active    p4                            ; CONTINUALLY TRACK THE NUMBER OF ACTIVE INSTANCES OF INSTRUMENT 1. I.E. THE NUMBER OF MIDI NOTES HELD.
          if kactive==0 then
          turnoff
          endif

kporttime linseg    0, 0.001, 1                   ; RAMPING UP PORTAMENTO FUNCTION TO PREVENT PORTAMENTO FROM ZERO WITH FIRST NOTE

          if i(gktype)==0 then                    ; IF PORTK SELECTED...
knum      portk     gknum, kporttime*gkporttime   ; ...APPLY PORTAMENTO SMOOTHING
          elseif i(gktype)==1 then                ; OR IF LINETO IS SELECTED...
knum      lineto    gknum, kporttime*gkporttime   ; ...APPLY LINETO SMOOTHING
          elseif i(gktype)==2 then                ; OR IF S-CURVE TYPE 1 IS SELECTED...
ktrig     changed   gknum                         ; ...GENERATE A TRIGGER IS A NEW NOTE NUMBER IS GENERATED (FROM INSTR. 1)
gkOldNum  init      i(gknum)                      ; OLD NOTE NUMBER = FIRST NOTE NUMBER UPON INITIAL NOTE BEING PLAYED
          if ktrig=1 then                         ; IF A NEW (LEGATO) NOTE HAS BEEN PRESSED
          reinit    S_CURVE_1                     ; BEGIN A REINITIALISATION PASS FROM LABEL
          endif                                   ; END OF CONDITIONAL BRANCH
S_CURVE_1:                                        ; A LABEL. REINITIALISATION BEGINS FROM HERE.
knum      sspline   gkporttime, i(gkOldNum), i(gknum), i(gkcurve) ; CALL sspline UDO
          rireturn                                ; RETURN FROM REINITIALISATION PASS
gkOldNum  =         knum                          ; SET OLD NUMBER CURRENT NUMBER
          elseif i(gktype)==3 then                ; ...OR IF S-CURVE TYPE 2 IS SELECTED...
ktrig     changed   gknum                         ; ...GENERATE A TRIGGER IS A NEW NOTE NUMBER IS GENERATED (FROM INSTR. 1)
gkOldNum  init      i(gknum)                      ; OLD NOTE NUMBER = FIRST NOTE NUMBER UPON INITIAL NOTE BEING PLAYED
          if ktrig=1 then                         ; IF A NEW (LEGATO) NOTE HAS BEEN PRESSED
          reinit    S_CURVE_2                     ; BEGIN A REINITIALISATION PASS FROM LABEL
          endif                                   ; END OF CONDITIONAL BRANCH
S_CURVE_2:                                        ; A LABEL. REINITIALISATION BEGINS FROM HERE.
idiff     =         1+abs(i(gknum)-i(gkOldNum))   ; ABSOLUTE DIFFERENCE BETWEEN OLD NOTE AND NEW NOTE IN STEPS (+ 1)
knum      sspline   gkporttime*idiff, i(gkOldNum), i(gknum), i(gkcurve) ; CALL sspline UDO (PORTASMENTO TIME MULTIPLIED BY NOTE GAP (idiff))
          rireturn                                ; RETURN FROM INITIALISATION PASS
gkOldNum  =         knum                          ; SET OLD NUMBER CURRENT NUMBER
          endif                                   ; END OF CONDITIONAL BRANCH

; CREATE A SAWTOOTH OSCILLATOR USING THE vco2 OPCODE
asig      vco2      0.3, cpsmidinn(knum), 4, 0.5  ; AUDIO OSCILLATOR

          outs      asig*2.8, asig*2.8            ; SEND AUDIO TO OUTPUT
          endin
</CsInstruments>
<CsScore>
; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.57 48 100
i 1 0.6 0.57 55 80
i 1 1.2 0.57 60 90
i 1 1.8 0.57 63 85
i 1 2.4 0.57 67 95
i 1 3   0.57 72 110
i 1 3.6 0.57 70 90
i 1 4.2 1.14 67 80
</CsScore>
</CsoundSynthesizer>
