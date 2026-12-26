<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-recursive-taps.csd: Thirty Taps with a Recursive UDO
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; FLTK INTERFACE CODE
; LABEL     | WIDTH | HEIGHT | X | Y
; COUNTERS       MIN | MAX | STEP1 | STEP2 | TYPE | WIDTH | HEIGHT | X  | Y | OPCODE
gkNTaps   init      30                                          ; No of taps, 1 to 128
; BORDERS    TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

; SWITCHES                           ON | OFF | TYPE | WIDTH | HEIGHT | X | Y | OPCODE | INS | STARTTIM | DUR
gkFiltOnOff init      1                                         ; Filter: On

; VALUE DISPLAY BOXES    WIDTH | HEIGHT |  X  |  Y

; SLIDERS                   MIN  | MAX | EXP | TYPE |   DISP    | WIDTH | HEIGHT | X | Y
gkTotTime init      2.5                                         ; Total time, 0.1 to 10
gkTimeCurve init      -3                                        ; Time curve, -8 to 8
gkAmpEnv  init      0.3                                         ; Amplitude: Envelope, 0 to 1
gkAmpCurve init      -3                                         ; Amplitude: Curve, -8 to 8
gkLPFEnv  init      0.15                                        ; Filter: Lowpass envelope, 0 to 1
gkLPFCurve init      -3                                         ; Filter: Lowpass curve, -8 to 8
gkLPFOffset init      20                                        ; Filter: Lowpass offset, 0 to 20
gkLPFRes  init      0.5                                         ; Filter: Lowpass resonance, 0 to 0.9
gkPanDep  init      0.5                                         ; Pan depth, 0 to 1
gkDryGain init      0                                           ; Dry gain, 0 to 1
gkDelaysGain init      1                                        ; Delays gain, 0 to 1
gkInGain  init      0.5                                         ; Input gain, 0 to 1
; GENERAL_TEXT_SETTINGS   SIZE | FONT |  ALIGN | RED | GREEN | BLUE

; BUTTON BANKS     TYPE | NUMX | NUMY | WIDTH | HEIGHT | X | Y | OPCODE | INS | STARTTIM | DUR
gkinput   init      0
; GENERAL_TEXT_SETTINGS   SIZE | FONT |  ALIGN | RED | GREEN | BLUE

; TEXT BOXES      TYPE | FONT | SIZE | WIDTH | HEIGHT | X |  Y

; SET INITIAL VALUES OF FLTK VALUATORS

; INSTRUCTIONS AND INFO PANEL
; TEXT BOXES            TYPE | FONT | SIZE | WIDTH | HEIGHT | X |  Y

; END OF FLTK INTERFACE CODE
gaIn      init      0                                           ; INPUT SIGNAL
; TECHNIQUE OF ITERATION WITHIN A UDO WAS INSPIRED BY STEVEN YI'S ARTICLE IN SUMMER 2006 CSOUND JOURNAL - THANKS STEVEN!
; UDOS
          opcode    delaytap, aa, kiiiiii                       ; DEFINE UDO. NO OUTPUTS (AUDIO IS WRITTEN TO ZAK SPACE). ONE K-RATE INPUT, SIX I-RATE INPUTS.
kLPFRes, iTimeTable, iAmpTable, iLPFTable, itaps, ipan, icount xin ; NAME INPUT ARGUMENTS
itime     tablei    (icount-1)/itaps, iTimeTable, 1             ; READ DELAY TIME OF CURRENT TAP FROM FUNCTION TABLE WITH TABLE NUMBER iTimeTable (CREATED IN INSTR 3)
iamp      table     (icount-1)/itaps, iAmpTable, 1              ; READ AMPLITUDE OF CURRENT TAP FROM FUNCTION TABLE WITH TABLE NUMBER iAmpTable (CREATED IN INSTR 3)
; prints "Count%d Time%5.2f Amp%5.2f\\n", icount, itime, iamp ;PRINTING LINE - USE FOR CHECKING AND TROUBLE SHOOTING
a1        deltap    itime                                       ; CREATE DELAY TAP
          if gkFiltOnOff=0 goto SKIP
iLPFoct   tablei    (icount-1)/itaps, iLPFTable, 1              ; READ FILTER CUTOFF OF CURRENT TAP FROM FUNCTION TABLE WITH TABLE NUMBER iLPFTable (CREATED IN INSTR 3)
a1        moogvcf   a1, cpsoct(iLPFoct), kLPFRes                ; APPLY RESONANT LOWPASS FILTER
SKIP:
ipan      init      abs(ipan-1)                                 ; PAN POSITION ALTERNATING BETWEEN LEFT AND RIGHT
a1, a2    pan2      a1*2, ((ipan*gkPanDep) + (0.5 * (1 - gkPanDep))) ; PANNING APPLIED USING pan2 OPCODE, DEPTH OF PANNING EFFECT IS DEFINED BY 'Pan Depth' SLIDER
icount    =         icount + 1                                  ; INCREMENT TAP COUNTER
          if icount<=itaps then                                 ; CHECK IF WE ARE ON THE FINAL TAP, IF NOT, CALL delaytap UDO AGAIN
a1mix, a2mix delaytap  kLPFRes, iTimeTable, iAmpTable, iLPFTable, itaps, ipan, icount ; CALL delaytap UDO
          endif                                                 ; END OF CONDITIONAL BRANCHING
          xout      a1*iamp+a1mix, (a2*iamp)+a2mix              ; SEND AUDIO BACK TO CALLER INSTRUMENT
          endop
          instr     1                                           ; GENERATE NOTE EVENTS FOR INPUT SIGNAL
          if gkinput=0 then
kdur      random    0.01, 0.1                                   ; NOTE DURATION SLIGHTLY RANDOMISED
ktrig     metro     1/(gkTotTime+0.5)                           ; NOTE EVENT TRIGGER IS TIMED TO OCCUR ONCE EVERY DELAY CYCLE
          schedkwhen ktrig, 0, 0, 2, 0, kdur                    ; TRIGGER NOTE EVENT IN INSTRUMENT 2
          else
a1        diskin2   "fox.wav", 1, 0, 1                          ; the live input
gaIn      =         gaIn + a1*gkInGain                          ; MIX INTO GLOBAL INPUT AUDIO SIGNAL
          endif
          endin

          instr     2                                           ; INPUT SIGNAL - A SHORT 'BLIP' SOUND
aenv      expsega   1, p3, 0.001                                ; PERCUSSIVE TYPE AMPLITUDE ENVELOPE
ioct      random    6, 12                                       ; OSCILLATOR PITCH (OCT FORMAT) SLIGHTLY RANDOMISED
a1        pinkish   1                                           ; PINK NOISE
icfoct    random    8, 13                                       ; GENERATE A RANDOM CUTOFF FREQUENCY FOR UPCOMIMG LOW-PASS FILTER
a1        butlp     a1, cpsoct(icfoct)                          ; FILTER AUDIO SIGNAL
gaIn      =         gaIn + a1*aenv                              ; MIX INTO GLOBAL INPUT AUDIO SIGNAL
          endin

          instr     3                                           ; (ALWAYS ON - SEE SCORE) PLAYS FILE AND SENSES FADER MOVEMENT AND RESTARTS INSTR 2 FOR I-RATE CONTROLLERS
ktrig     changed   gkNTaps, gkTotTime, gkTimeCurve, gkAmpEnv, gkAmpCurve, gkLPFEnv, gkLPFCurve, gkLPFOffset ; IF ANY OF THE LISTED K-RATE VARIABLES ARE CHANGED PART OF THIS INSTRUMENT GENERATE A MOMENTARY 1 VALUE IN THE OUTPUT ktrig
          if ktrig=1 then                                       ; IF ktrig=1 ...
          reinit    RESTART                                     ; REINITIALISE FROM LABEL 'RESTART'
          endif                                                 ; END OF CONDITIONAL BRANCHING
RESTART:                                                        ; LABEL
; GENERATE TABLE OF DELAY TIMES
iTimeTable ftgen     1, 0, 4096, -16, 1/kr, 4096, i(gkTimeCurve), i(gkTotTime) ; TABLE OF DELAY TIMES DEFINES AS A UUSER DEFINABLE CURVE (DELAY OFFSET IS 1/kr)
; GENERATE TABLE OF AMPLITUDES
iAmpStart =         (1 - i(gkAmpEnv)) * 2                       ; AMPLITUDE ENVELOPE START VALUE DEFINED WITH RESPECT TO gkAmpEnv CONTROL
iAmpStart limit     iAmpStart, 0, 1                             ; LIMIT VALUES BETWEEN 0 AND 1
iAmpEnd   =         i(gkAmpEnv) * 2                             ; AMPLITUDE ENVELOPE END VALUE DEFINED WITH RESPECT TO gkAmpEnv CONTROL
iAmpEnd   limit     iAmpEnd, 0, 1                               ; LIMIT VALUES BETWEEN 0 AND 1
iAmpTable ftgen     2, 0, 4096, -16, iAmpStart, 4096, i(gkAmpCurve), iAmpEnd ; DEFINE AMPLITUDE ENVELOPE THAT WILL BE APPLIED OVER THE ENTIRE DELAY CYCLE
          if gkFiltOnOff=0 goto SKIP
; GENERATE TABLE OF FILTER CUTOFF VALUES
iLPFStart =         ((1-i(gkLPFEnv))*i(gkLPFOffset))+4          ; LOW-PASS FILTER ENVELOPE START VALUE DEFINED WITH RESPECT TO gkLPFEnv CONTROL
iLPFStart limit     iLPFStart, 4, 14                            ; LIMIT VALUES BETWEEN 4 AND 14
iLPFEnd   =         (i(gkLPFEnv)*i(gkLPFOffset))+4              ; LOW-PASS FILTER ENVELOPE END VALUE DEFINED WITH RESPECT TO gkLPFEnv CONTROL
iLPFEnd   limit     iLPFEnd, 4, 14                              ; LIMIT VALUES BETWEEN 4 AND 14
iLPFTable ftgen     3, 0, 4096, -16, iLPFStart, 4096, i(gkLPFCurve), iLPFEnd ; DEFINE LOW-PASS FILTER ENVELOPE THAT WILL BE APPLIED OVER THE ENTIRE DELAY CYCLE
SKIP:
icount    init      1                                           ; DELAY TAP COUNTER IS INITIALISED
ipan      init      0                                           ; ipan VARIABLE IS DEFINED
abuffer   delayr    i(gkTotTime)                                ; DEFINE ENTIRE DELAY BUFFER
aL, aR    delaytap  gkLPFRes, iTimeTable, iAmpTable, iLPFTable, i(gkNTaps), ipan, icount ; CALL UDO delaytap
          delayw    gaIn                                        ; WRITE AUDIO INTO DELAY BUFFER
          rireturn                                              ; RETURN FROM INITIALISATION PASS
adry      delay     gaIn, 1/kr                                  ; DELAY INPUT SIGNAL TO ALIGN DRY SIGNAL WITH FIRST DELAY TAP
          outs      (aL * gkDelaysGain) + (adry * gkDryGain), (aR * gkDelaysGain) + (adry * gkDryGain) ; SEND AUDIO TO OUTPUTS
          clear     gaIn
          endin
</CsInstruments>
<CsScore>
i 1 0 36  ; INSTRUMENT 1 INPUT
i 3 0 36  ; INSTRUMENT 2 CREATES DELAYS
</CsScore>
</CsoundSynthesizer>
