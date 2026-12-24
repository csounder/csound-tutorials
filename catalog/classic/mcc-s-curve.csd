<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-s-curve.csd: Glide in an S
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          seed      0                                      ; SEED RANDOM NUMBER GENERATORS FROM THE SYSTEM CLOCK
; FLTK INTERFACE CODE
; LABEL         | WIDTH | HEIGHT | X | Y

; CHANGE FLTK LABEL DESIGN
; SIZE | FONT | ALIGN | RED | GREEN | BLUE

; SWITCHES                           ON | OFF | TYPE | WIDTH | HEIGHT | X | Y | OPCODE | INS | STARTTIM | IDUR
gktrig    init      1                                      ; Trigger
; CHANGE FLTK LABEL DESIGN
; SIZE | FONT | ALIGN | RED | GREEN | BLUE

; TEXT BOX     MIN | MAX | STEP | TYPE | WIDTH | HEIGHT | X  |  Y
; COUNTERS            MIN | MAX | STEP1 | STEP2 | TYPE | WIDTH | HEIGHT |  X | Y  | OPCODE
gknote2   init      72                                     ; New Note, 0 to 127
; VALUE DISPLAY BOXES   LABEL  | WIDTH | HEIGHT | X | Y

; SLIDERS                    MIN   | MAX | EXP | TYPE |   DISP  | WIDTH | HEIGHT | X   | Y
gkdur     init      10                                     ; Spline Duration, 0.1 to 3000
gkcurve   init      2                                      ; Curve, -8 to 8
gkamp     init      0.2                                    ; Tone Amplitude, 0 to 1
; SET INITIAL VALUES OF FLTK VALUATORS
; VALUE | HANDLE

; TEXT BOXES            TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

; END OF FLTK INTERFACE CODE
          instr     tables
giwave    ftgen     0, 0, 4096, 10, 1, 1/2, 1/4, 1/8, 1/16, 1/32, 1/64, 1/128
gknote    init      60                                     ; NOTE NUMBER INITIAL VALUE
          endin

          opcode    sspline, k, Kiii
kdur, istart, iend, icurve xin                             ; READ IN INPUT ARGUMENTS
imid      =         istart+((iend-istart)/2)               ; SPLINE MID POINT VALUE
isspline  ftgentmp  0, 0, 4096, -16, istart, 4096*0.5, icurve, imid, (4096/2)-1, -icurve, iend ; GENERATE 'S' SPLINE
kspd      =         i(kdur)/kdur                           ; POINTER SPEED AS A RATIO (WITH REFERENCE TO THE ORIGINAL DURATION)
kptr      init      0                                      ; POINTER INITIAL VALUE
kout      tablei    kptr, isspline                         ; READ VALUE FROM TABLE
kptr      limit     kptr+((ftlen(isspline)/(i(kdur)*kr))*kspd), 0, ftlen(isspline)-1 ; INCREMENT THE POINTER BY THE REQUIRED NUMBER OF TABLE POINTS IN ONE CONTROL CYCLE AND LIMIT IT BETWEEN FIRST AND LAST TABLE POINT - FINAL VALUE WILL BE HELD IF POINTER ATTEMPTS TO EXCEED TABLE DURATION
          xout      kout                                   ; SEND VALUE BACK TO CALLER INSTRUMENT
          endop
          instr     1                                      ; INSTRUMENT TO TRIGGER A NEW SPLINE
inote1    =         i(gknote)                              ; START VALUE FOR THE 'S' SPLINE ABOUT TO BE GENERATED
gknote    sspline   gkdur, inote1, i(gknote2), i(gkcurve)  ; CALL UDO FOR GENERATING 'S' SHAPED SPLINE
          endin

          instr     2                                      ; INTERPRET SPLINE AS A NOTE NUMBER AND GENERATE A TONE USING THE NOTE NUMBER
a1        oscili    gkamp, cpsmidinn(gknote), giwave       ; CREATE AN OSCILLATOR
          outall    a1*4.2                                 ; SEND AUDIO TO OUTPUT
kprint    metro     10                                     ; RATE OF CHECKING WHETHER TO UPDATE OF THE FLTK NUMBER BOX
          if kprint==1 then                                ; IF A PRINT TRIGGER HAS BEEN RECEIVED...
kchanged  changed   gknote                                 ; ...CHECK TO SEE OF THE NOTE SPLINE VALUE HAS CHANGED SINCE THE LAST CHECK...
          endif
          endin
</CsInstruments>
<CsScore>
i "tables" 0    36
i 2        0.01 36
e
</CsScore>
</CsoundSynthesizer>
