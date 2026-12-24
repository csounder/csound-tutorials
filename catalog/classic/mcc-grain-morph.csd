<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-grain-morph.csd: Morph Between Four Grain Presets
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; FLTK INTERFACE CODE
; LABEL              | WIDTH | HEIGHT | X | Y

; SWITCHES                                      ON | OFF | TYPE | WIDTH | HEIGHT | X | Y | OPCODE | INS | STARTTIM | DUR
gkOnOff   init      1                                 ; On/Off
gkSyncCPS init      0                                 ; Sync Start Phase to CPS
gkIntegerLoc init      0                              ; Start All Grains at Integer Location
gkLessZero init      0                                ; Ignore Grains Starting at Phase<0
gkInterp  init      0                                 ; Interpolate Window
gkNoInterp init      0                                ; No Interpolate Waveform
gkFreqCont init      0                                ; Continual Freq. Modification
gkSkipInit init      0                                ; Skip Initialisation

; NUMBER DISPLAY BOXES  WIDTH | HEIGHT | X | Y

; SLIDERS          MIN    |    MAX   | EXP | TYPE |   DISP   | WIDTH | HEIGHT |  X   |  Y
gkamp     init      0.2                               ; Amplitude, 0 to 1
gkdur     init      .25                               ; Grain Duration (ms.) *, .001 to 2
gkpch     init      1                                 ; Pitch *, .016125 to 16
gkfmd     init      0                                 ; Pitch Offset *, 0 to 2
gkdens    init      5                                 ; Density *, 1 to 500
gkphs     init      .45                               ; Grain Phase *, 0 to 1
gkpmd     init      .0055                             ; Grain Phase Random Offset *, 0 to 1
gkfrpow   init      0                                 ; Distribution of Random Frequency Variation, -2 to 2
gkprpow   init      0                                 ; Distribution of Random Phase Variation, -2 to 2
gkseedL   init      0                                 ; , 0 to 2147483646
gkseedR   init      0                                 ; Seed Value L/R, 0 to 2147483646
; FLsetAlign ialign, ihandle

; COUNTERS           MIN | MAX | STEP1 | STEP2 | TYPE | WIDTH | HEIGHT | X | Y | OPCODE
gkmaxolap init      600                               ; Maximum Overlaps, 1 to 1000
gkwfn     init      1                                 ; Grain Envelope, 1 to 6
; TEXT BOXES                                            TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

; INITIAL VALUES OF SLIDERS
; OPCODE  VALUE | HANDLE

; MORPHING PANEL

; SWITCHES                                 ON | OFF | TYPE | WIDTH | HEIGHT | X | Y | OPCODE | INS | STARTTIM | DUR | 4
gknull    init      0                                 ;
gknull    init      0                                 ;
gknull    init      0                                 ;
gknull    init      0                                 ;
gknull    init      0                                 ; Load
gknull    init      0                                 ; Save

; OUTX,OUTY,IHANDLEX,IHANDLEY FLJOY LABEL | MINX | MAXX | MINY | MAXY | EXPX | EXPY | DISPX | DISPY | WIDTH | HEIGHT | X |  Y
gkx       init      0
gky       init      0

; INSTRUCTIONS AND INFO PANEL

; TEXT BOXES            TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

; RECORD OUTPUT PANEL
; BUTTONS                         LABEL       | ON | OFF | TYPE | WIDTH | HEIGHT | X | Y | OPCODE | INS | STARTTIM | DUR
gkfileopen init      0                                ; File Open
gkrecord  init      0                                 ; Record

; END OF FLTK INTERFACE CODE
giDataTypeFlag =         1                            ; 0=BINARY NON-ZERO=TEXT - THIS DEFINES THE DATA TYPE IN THE FILE SAVED TO SUBSEQUENTLY LOADED FROM DISK
          instr     1
          if gkOnOff==0 then                          ; SENSE FLTK ON/OFF SWITCH
          turnoff                                     ; TURN THIS INSTRUMENT OFF IMMEDIATELY
          endif                                       ; END OF CONDITIONAL BRANCHING
kSwitch   changed   gkmaxolap, gkseedL, gkseedR, gkSyncCPS, gkIntegerLoc, gkLessZero, gkInterp, gkNoInterp, \
                      gkFreqCont, gkFreqCont, gkSkipInit, gkwfn
          if kSwitch=1 then                           ; IF I-RATE VARIABLE CHANGE TRIGGER IS '1'...
          reinit    START                             ; BEGIN A REINITIALISATION PASS FROM LABEL 'START'
          endif                                       ; END OF CONDITIONAL BRANCHING
START:                                                ; LABEL
ifn       =         99                                ; SOURCE SOUND/WAVEFORM FUNCTION TABLE
kpitch    =         (sr*gkpch)/ftlen(ifn)             ; MATHEMATICALLY REINTERPRET USER INPUTTED PITCH RATIO VALUE INTO A FORMAT THAT IS USABLE AS AN INPUT ARGUMENT BY THE grain3 OPCODE - ftlen(x) FUNCTION RETURNS THE LENGTH OF A FUNCTION TABLE (no. x), REFER TO MANUAL FOR MORE INFO.
imaxovr   =         i(gkmaxolap)                      ; MAXIMUM NUMBER OF OVERLAPS
kphs      =         gkphs*(nsamp(ifn)/ftlen(ifn))     ; MATHREMATICALLY REINTERPRET USER INPUTTED PHASE VALUE INTO A FORMAT THAT IS USABLE AS AN INPUT ARGUMENT BY THE grain3 OPCODE
imode     =         i(gkSyncCPS) + i(gkIntegerLoc) + i(gkLessZero) + i(gkInterp) + i(gkNoInterp) + i(gkFreqCont) + i(gkFreqCont) + i(gkSkipInit) ; SUM THE MODE BUTTON OUTPUTS
aSigL     grain3    kpitch, kphs, gkfmd, gkpmd, gkdur, gkdens, imaxovr, ifn, i(gkwfn)+99, gkfrpow, gkprpow, i(gkseedL), int(imode)
aSigR     grain3    kpitch, kphs, gkfmd, gkpmd, gkdur, gkdens, imaxovr, ifn, i(gkwfn)+99, gkfrpow, gkprpow, i(gkseedR), int(imode)
          rireturn
          outs      (aSigL*gkamp)*6.2, (aSigR*gkamp)*6.2
ktrigger  changed   gkx, gky
          if ktrigger!=1 kgoto SKIP
; A TEXT MACRO IS DEFINED THAT PROVIDES THE CODE THAT WILL BE USED TO DERIVE A VALUE FOR EACH PARAMETER GOVERNED BY THE PRESETS
; THIS CODE WILL BE REPEATED FOR EACH PARAMETER SO TO USE A MACRO GREATLY REDUCES THE AMOUNT OF CODE NEEDED, PARTICULARLY IF A LARGE NUMBER OF PARAMETERS ARE NEEDED
; START OF TEXT MACRO

; END OF TEXT MACRO
; CREATE AN ITERATION OF THE 'MORPH' CODE MACRO
kdens1    table     0, 1
kdens2    table     0, 2
kdens3    table     0, 3
kdens4    table     0, 4
kdensXTop ntrpol    kdens1, kdens2, gkx
kdensXBot ntrpol    kdens3, kdens4, gkx
kdens     ntrpol    kdensXBot, kdensXTop, gky
kdur1     table     1, 1
kdur2     table     1, 2
kdur3     table     1, 3
kdur4     table     1, 4
kdurXTop  ntrpol    kdur1, kdur2, gkx
kdurXBot  ntrpol    kdur3, kdur4, gkx
kdur      ntrpol    kdurXBot, kdurXTop, gky
kpch1     table     2, 1
kpch2     table     2, 2
kpch3     table     2, 3
kpch4     table     2, 4
kpchXTop  ntrpol    kpch1, kpch2, gkx
kpchXBot  ntrpol    kpch3, kpch4, gkx
kpch      ntrpol    kpchXBot, kpchXTop, gky
kfmd1     table     3, 1
kfmd2     table     3, 2
kfmd3     table     3, 3
kfmd4     table     3, 4
kfmdXTop  ntrpol    kfmd1, kfmd2, gkx
kfmdXBot  ntrpol    kfmd3, kfmd4, gkx
kfmd      ntrpol    kfmdXBot, kfmdXTop, gky
kphs1     table     4, 1
kphs2     table     4, 2
kphs3     table     4, 3
kphs4     table     4, 4
kphsXTop  ntrpol    kphs1, kphs2, gkx
kphsXBot  ntrpol    kphs3, kphs4, gkx
kphs      ntrpol    kphsXBot, kphsXTop, gky
kpmd1     table     5, 1
kpmd2     table     5, 2
kpmd3     table     5, 3
kpmd4     table     5, 4
kpmdXTop  ntrpol    kpmd1, kpmd2, gkx
kpmdXBot  ntrpol    kpmd3, kpmd4, gkx
kpmd      ntrpol    kpmdXBot, kpmdXTop, gky
SKIP:
          endin

          instr     11                                ; SAVE DATA TO A FUNCTION TABLE, THIS INSTRUMENT IS ACTIVATED EACH TIME A BLUE CORNER BUTTON IS PRESSED
          tableiw   i(gkdens), 0, p4                  ; PARAMETER VALUE IS WRITTEN TO ITS OWN UNIQUE LOCATION IN THE FUNCTION TABLE FOR THAT PRESET
          tableiw   i(gkdur), 1, p4                   ; PARAMETER VALUE IS WRITTEN TO ITS OWN UNIQUE LOCATION IN THE FUNCTION TABLE FOR THAT PRESET
          tableiw   i(gkpch), 2, p4                   ; PARAMETER VALUE IS WRITTEN TO ITS OWN UNIQUE LOCATION IN THE FUNCTION TABLE FOR THAT PRESET
          tableiw   i(gkfmd), 3, p4                   ; PARAMETER VALUE IS WRITTEN TO ITS OWN UNIQUE LOCATION IN THE FUNCTION TABLE FOR THAT PRESET
          tableiw   i(gkphs), 4, p4                   ; PARAMETER VALUE IS WRITTEN TO ITS OWN UNIQUE LOCATION IN THE FUNCTION TABLE FOR THAT PRESET
          tableiw   i(gkpmd), 5, p4                   ; PARAMETER VALUE IS WRITTEN TO ITS OWN UNIQUE LOCATION IN THE FUNCTION TABLE FOR THAT PRESET
          endin

          instr     21                                ; LOAD DATA FROM STORED TEXT FILES, THIS INSTRUMENT IS ACTIVATED BRIEFLY WHENEVER THE GREEN 'Load' BUTTON IS PRESSED
          ftload    "Preset1.txt", giDataTypeFlag, 1  ; LOAD FILE TO FUNCTION TABLE
          ftload    "Preset2.txt", giDataTypeFlag, 2  ; LOAD FILE TO FUNCTION TABLE
          ftload    "Preset3.txt", giDataTypeFlag, 3  ; LOAD FILE TO FUNCTION TABLE
          ftload    "Preset4.txt", giDataTypeFlag, 4  ; LOAD FILE TO FUNCTION TABLE
          endin

          instr     31                                ; SAVE DATA TO TEXT FILES STORED ON DISK, THIS INSTRUMENT IS ACTIVATED BRIEFLY WHENEVER THE RED 'Save' BUTTON IS PRESSED
          ftsave    "Preset1.txt", giDataTypeFlag, 1  ; FUNCTION TABLE IS SAVED AS A TEXT FILE (FILE EXTENSION COULD BE ANYTHING OR NOTHING BUT MAKING IT A TEXT FILE MAKES IT EASY TO OPEN AND EXAMINE AND POSSIBLY ALTER - FOR THIS, DATA TYPE FLAG SHOULD BE NON-ZERO)
          ftsave    "Preset2.txt", giDataTypeFlag, 2  ; FUNCTION TABLE IS SAVED AS A TEXT FILE (FILE EXTENSION COULD BE ANYTHING OR NOTHING BUT MAKING IT A TEXT FILE MAKES IT EASY TO OPEN AND EXAMINE AND POSSIBLY ALTER - FOR THIS, DATA TYPE FLAG SHOULD BE NON-ZERO)
          ftsave    "Preset3.txt", giDataTypeFlag, 3  ; FUNCTION TABLE IS SAVED AS A TEXT FILE (FILE EXTENSION COULD BE ANYTHING OR NOTHING BUT MAKING IT A TEXT FILE MAKES IT EASY TO OPEN AND EXAMINE AND POSSIBLY ALTER - FOR THIS, DATA TYPE FLAG SHOULD BE NON-ZERO)
          ftsave    "Preset4.txt", giDataTypeFlag, 4  ; FUNCTION TABLE IS SAVED AS A TEXT FILE (FILE EXTENSION COULD BE ANYTHING OR NOTHING BUT MAKING IT A TEXT FILE MAKES IT EASY TO OPEN AND EXAMINE AND POSSIBLY ALTER - FOR THIS, DATA TYPE FLAG SHOULD BE NON-ZERO)
          endin

          instr     99                                ; RECORDING INSTRUMENT
          if gkrecord=1 then                          ; IF 'Record' switch is on...
aL, aR    monitor
; OPCODE FILENAME                    | FORMAT | OUT1  | OUT2 etc...
          endif
          endin
</CsInstruments>
<CsScore>
f 1 0 8 -2 0  ; FUNCTION TABLE USED TO STORE DATA FOR PRESET 1
f 2 0 8 -2 0  ; FUNCTION TABLE USED TO STORE DATA FOR PRESET 2
f 3 0 8 -2 0  ; FUNCTION TABLE USED TO STORE DATA FOR PRESET 3
f 4 0 8 -2 0  ; FUNCTION TABLE USED TO STORE DATA FOR PRESET 4
; Note that function tables will need to be enlarged if more that 8 parameters are to be included in the presets

; THE SOUND FILE USED IN THE GRANULATION
; Num | init_time | size | gen_routine | file_path | in_skip | format | channel
f 99 0 1048576 1 "ClassicalGuitar.wav" 0 4 1

; GRAIN ENVELOPE WINDOW FUNCTION TABLES:
f 100 0 512 20 2  ; HANNING WINDOW
f 101 0 512 7 0 12 1 500 0  ; PERCUSSIVE - STRAIGHT SEGMENTS
f 102 0 512 5 .00001 12 1 500 .00001  ; PERCUSSIVE - EXPONENTIAL SEGMENTS
f 103 0 512 7 0 6 1 500 1 6 0  ; GATE - WITH ANTI-CLICK RAMP UP AND RAMP DOWN SEGMENTS
f 104 0 512 7 0 500 1 12 0  ; REVERSE PERCUSSIVE - STRAIGHT SEGMENTS
f 105 0 131072 5 .00001 130048 1 1024 .00001  ; REVERSE PERCUSSIVE - EXPONENTIAL SEGMENTS

i 1 0 36  ; INSTRUMENT 1 PLAYS FOR 1 HOUR (ALSO KEEPS PERFORMANCE GOING)
</CsScore>
</CsoundSynthesizer>
