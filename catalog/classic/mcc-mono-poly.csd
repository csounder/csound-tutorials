<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-mono-poly.csd: Mono or Poly
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          maxalloc  2, 1                             ; ENSURE THAT ONLY 1 INSTANCE OF INSTR 2 CAN EXIST AT A TIME

; FLTK INTERFACE CODE

; BORDERS    TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

; TEXT BOXES      TYPE | FONT | SIZE | WIDTH | HEIGHT | X |  Y

; WIDTH | HEIGHT | X  | Y

; PITCH

; FILTER

; AMPLITUDE

; KNOBS        MIN    |   MAX | EXP|  TYPE |  DISP    | WIDTH | X | Y
gkgliss   init      .005                             ; Portamento time, 0 to 1
gkamp     init      0.2                              ; Amplitude, 0 to 1
gktrmdep  init      0                                ; Tremolo amount, 0 to 1
gkvibdep  init      .1                               ; Vibrato amount, 0 to 1
gkmodfreq init      5                                ; Modulation frequency, 0 to 20
gkpw      init      0.5
gkmul     init      1                                ; Buzz parameters: Multiplier, 0 to 2
; PITCH
gkPStrLev init      1                                ; Pitch envelope: Start level, 0.125 to 2
gkPAttTim init      .00001                           ; Pitch envelope: Attack time, 0.001 to 1
gkPAttLev init      1                                ; Pitch envelope: Attack level, 0.125 to 2
gkPDecTim init      .00001                           ; Pitch envelope: Decay time, 0.001 to 1
gkPRelTim init      .00001                           ; Pitch envelope: Release time, 0.001 to 5
gkPRelLev init      1                                ; Pitch envelope: Release level, 0.125 to 2
; FILTER
gkFAttTim init      0.001                            ; Filter envelope: Attack time, 0.001 to 8
gkFAttLev init      1                                ; Filter envelope: Attack level, 0 to 1
gkFDecTim init      0.8                              ; Filter envelope: Decay time, 0.001 to 8
gkFSusLev init      0.616                            ; Filter envelope: Sustain level, 0 to 1
gkFRelTim init      0.1                              ; Filter envelope: Release time, 0.001 to 8
gkFRelLev init      0                                ; Filter envelope: Release level, 0 to 1
gkFEnvAmt init      8                                ; Filter envelope: Envelope amount, 0 to 10

gkBaseFrq init      2                                ; Filter: Base frequency, 4 to 14
gkRes     init      0.7                              ; Filter: Resonance, 0 to 1
; AMPLITUDE
gkAAttTim init      0.001                            ; Amplitude envelope: Attack time, 0.001 to 5
gkAAttLev init      1                                ; Amplitude envelope: Attack level, 0 to 1
gkADecTim init      0.001                            ; Amplitude envelope: Decay time, 0.001 to 5
gkASusLev init      1                                ; Amplitude envelope: Sustain level, 0 to 1
gkARelTim init      0.001                            ; Amplitude envelope: Release time, 0.001 to 5
; DELAY
gkDlyAmt  init      0.2                              ; Delay: Level, 0 to 1
gkDlyTim  init      0.9                              ; Delay: Time, 0.01 to 2
gkDlyFB   init      0.2                              ; Delay: Feedback, 0 to 1
; REVERB
gkRvbAmt  init      0.2                              ; Reverb: Level, 0 to 1
gkRvbTim  init      0.8                              ; Reverb: Time, 0.4 to 0.99
; CHORUS
gkChoAmt  init      0.5                              ; Chorus: Level, 0 to 1
gkChoDep  init      0.4                              ; Chorus: Depth, 0 to 1
gkChoRte  init      1                                ; Chorus: Rate, 0.001 to 10

; FLCOUNTERS          MIN | MAX | STEP1 | STEP2 | TYPE | WIDTH | HEIGHT | X | Y | OPCODE
gkBendRnge init      2                               ; Bend range, 0 to 24
gkwave    init      2                                ; Waveform: 1-Saw 2-PW/Sq. 3-Tri/Saw/Ramp 4-Buzz, 1 to 4
gkharm    init      30                               ; Buzz parameters: Number of harmonics, 1 to 100
gklh      init      0                                ; Buzz parameters: Lowest harmonic, 1 to 100

; GENERAL_TEXT_SETTINGS   SIZE | FONT |  ALIGN | RED | GREEN | BLUE

; BUTTON BANKS    TYPE | NUMX | NUMY | WIDTH | HEIGHT | X   | Y  | OPCODE | INS | STARTTIM | DUR
gkMonoPoly init      0
; GENERAL_TEXT_SETTINGS   SIZE | FONT |  ALIGN | RED | GREEN | BLUE

; TEXT BOXES     TYPE | FONT | SIZE | WIDTH | HEIGHT | X |  Y

; INITIALISE VALUATORS  VALUE | HANDLE

; FLsetVal_i 0,  ihleak
; FLsetVal_i .5,  ihnyx

; TEXT BOXES            TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

gkcps     init      0                                ; INITIALISE GLOBAL VARIABLES
gkNumInstr1 init      0                              ; INITIALISE GLOBAL VARIABLES
gkvib     init      0                                ; INITIALISE GLOBAL VARIABLES
gaSend    init      0                                ; INITIALISE GLOBAL VARIABLES
gaRvbSndL init      0
gaRvbSndR init      0

gisine    ftgen     0, 0, 4096, 10, 1                ; SINE WAVE (USED BY VCO AND VIBRATO AND TREMOLO FUNCTION)
gicos     ftgen     0, 0, 65536, 9, 1, 1, 90         ; COSINE WAVE (USED BY GBUZZ)
giChoShape ftgen     0, 0, 131072, 19, 0.5, 1, 180, 1 ; U-SHAPE PARABOLA

          instr     99                               ; UPDATING DUAL MODE MIDI/FLTK VALUATORS
; CREATE A MACRO WITH VARIABLE TO PREVERT CODE REPETITION

kmetro    metro     30                               ; SLOW THE RATE OF FLTK UPDATES - THIS IS PARTICULARLY NECESSARY ON THE MAC OS IN ORDER THAST FLTK UPDATES DO NOT INTERFER WITH REALTIME PERFORMANCE
          if kmetro=1 then                           ; IF METRO TICK IS RECEIVED...
; EXPAND MACRO MULTIPLE TIMES TO SYNCHRONIZE EACH FLTK WIDGET TO ITS CORRESPONDING MIDI CONTROLLER (IF CHANGED)
kmodfreq  ctrl7     1, 2, 0, 1
kmodfreq  scale     kmodfreq, 20, 0
ktrigmodfreq changed   kmodfreq
kBaseFrq  ctrl7     1, 3, 0, 1
kBaseFrq  scale     kBaseFrq, 14, 0
ktrigBaseFrq changed   kBaseFrq
kRes      ctrl7     1, 4, 0, 1
kRes      scale     kRes, 1, 0
ktrigRes  changed   kRes
kpw       ctrl7     1, 5, 0, 1
kpw       scale     kpw, 1, 0
ktrigpw   changed   kpw
kDlyTim   ctrl7     1, 6, 0, 1
kDlyTim   scale     kDlyTim, 2, 0.01
ktrigDlyTim changed   kDlyTim
kamp      ctrl7     1, 7, 0, 1
kamp      scale     kamp, 1, 0
ktrigamp  changed   kamp
          endif
          endin

          instr     1                                ; RECEIVES MIDI NOTE INPUT
icps      =         cpsmidinn(p4)                    ; READ IN MIDI PITCH VALUES
          if i(gkMonoPoly)=0 then                    ; IF MONOPHONIC/POLYPHONIC SWITCH IS ON MONOPHONIC...
gkcps     =         icps                             ; ...CREATE A K-RATE GLOBAL VARIABLE VERSION OF MIDI PITCH THAT WILL BE USED IN INSTRUMENT 2.
gkNoteOn  init      1                                ; A FLAG TO INDICATE WHEN A NEW NOTE HAS BEEN PLAYED. THIS FLAG IS CLEARED (RESET TO ZERO) AT THE BOTTOM OF INSTR 2.
          event_i   "i", 2, 0, -1                    ; THE VERY FIRST MIDI NOTE PLAYED WILL TRIGGER AN INFINITELY HELD NOTE IN INSTR 2. THE maxalloc SETTING IN THE ORCHESTRA HEADER WILL PREVENT ANY FURTHER TRIGGERINGS.
          else                                       ; OTHERWISE
          turnoff2  2, 0, 0                          ; TURN OFF INSTR 2 (THE MONOPHONIC INSTRUMENT)
aL, aR    subinstr  3, icps                          ; CALL INSTR 3 AS A SUB INSTRUMENT FOR EVERY NOTE PLAYED
          outs      aL*2.4, aR*2.4                   ; SEND THE OUTPUT OF THE SUB INSTRUMENT TO THE OUTPUTS
          endif                                      ; END OF CONDITIONAL BRANCH
; PITCH BEND INFORMATION IS READ
kbend     init      0                                ; PITCH BEND VARIABLE (IN SEMITONES)
gkbendmlt =         semitone(kbend*gkBendRnge)       ; CREATE A MULTIPLIER THAT WHEN MULTIPLIED TO THE FREQUENCY OF AN OSCILLATOR WILL IMPLEMENT PITCH BEND
          endin

          instr     2                                ; THE MONOPHONIC INSTRUMENT
kactive1  active    1                                ; CONTINUALLY TRACK THE NUMBER OF ACTIVE INSTANCES OF INSTRUMENT 1. I.E. THE NUMBER OF MIDI NOTES HELD.

; CREATE PORTAMENTO ON PITCH PARAMETER
kporttime linseg    0, 0.01, 1                       ; PORTAMENTO TIME RISES QUICKLY TO A HELD VALUE OF '1'
kporttime =         kporttime*gkgliss                ; PORTAMENTO TIME FUNCTION SCALED BY VALUE OUTPUT BY FLTK SLIDER
kcps      portk     gkcps, kporttime                 ; APPLY PORTAMENTO TO PITCH CHANGES

kpw       portk     gkpw, kporttime*0.05             ; PORTAMENTO IS APPLIED TO gkpw VARIABLE

kmodwhl   init      0                                ; controller 1, 0 to 1
kmod      oscil     1, gkmodfreq, gisine             ; CREATE GENERAL MODULATION FUNCTION
gkvib     =         (kmod * kmodwhl * gkvibdep) + 1  ; CREATE VIBRATO (PITCH MODULATION) FROM GENERAL MODULATION FUNCTION
gktrm     =         1-(kmod*0.5*gktrmdep*kmodwhl)-(gktrmdep*0.5*kmodwhl) ; CREATE TREMOLO (AMPLITUDE MODULATION) FROM GENERAL MODULATION FUNCTION

kAmpEnv   init      0                                ; INITIALISE AMPLITUDE ENVELOPE STATE
kFEnv     init      0                                ; INITIALISE FILTER ENVELOPE STATE

          if gkNoteOn=1&&kactive1=1 then             ; IF A NEW LEGATO PHRASE IS BEGUN (I.E. A NEW NOTE HAS BEEN PRESSED AND NO OTHER PREVIOUS NOTES ARE BEING HELD)...
          reinit    RestartLegEnvs                   ; RESTART THE 'LEGATO PHRASE' ENVELOPES (IN THIS CASE AMPLITUDE AND FILTER)
          endif                                      ; END OF THIS CONDITIONAL BRANCH
RestartLegEnvs:                                      ; A LABEL: BEGIN A REINITIALISATION PASS FROM HERE TO RESTART THE LEGATO PHRASE ENVELOPES

          if kactive1>0 then                         ; IF A NEW LEGATO PHRASE IS BEGINNING...
kAmpEnv   linseg    i(kAmpEnv), i(gkAAttTim), i(gkAAttLev), i(gkADecTim), i(gkASusLev) ; MOVE THROUGH AMPLITUDE ATTACK (NOTE ON) ENVELOPE. IT WILL HOLD THE FINAL VALUE
kAmpSus   =         kAmpEnv                          ; REGISTER OF THE FINAL VALUE OF THE ATTACK-SUSTAIN ENVELOPE - USED BY THE RELEASE STAGE OF THE ENVELOPE
kPEnv     linseg    i(gkPStrLev), i(gkPAttTim), i(gkPAttLev), i(gkPDecTim), 1 ; MOVE THROUGH PITCH ATTACK (NOTE ON) ENVELOPE. IT WILL HOLD THE FINAL VALUE
kPSus     =         kPEnv                            ; REGISTER OF THE FINAL VALUE OF THE ATTACK-SUSTAIN ENVELOPE - USED BY THE RELEASE STAGE OF THE ENVELOPE
kFEnv     transeg   i(kFEnv), i(gkFAttTim), -2, i(gkFAttLev), i(gkFDecTim), -2, i(gkFSusLev) ; MOVE THROUGH FILTER ATTACK (NOTE ON) ENVELOPE. IT WILL HOLD THE FINAL VALUE
kFSus     =         kFEnv                            ; REGISTER OF THE FINAL VALUE OF THE ATTACK-SUSTAIN ENVELOPE - USED BY THE RELEASE STAGE OF THE ENVELOPE
          elseif kactive1=0 then                     ; OR IF A LEGATO PHRASE HAS FINISHED (NO NOTE ARE BEGIN HELD)...
kAmpEnv   linseg    1, i(gkARelTim), 0               ; MOVE THROUGH AMPLITUDE RELEASE ENVELOPE (FINAL VALUE WILL BE HELD)
kAmpEnv   =         kAmpEnv*kAmpSus                  ; RELEASE ENVELOPE RESCALED ACCORDING TO THE FINAL VALUE OF THE ATTACK SUSTAIN PORTION OF THE ENVELOPE BEFORE THE NOTE OFF WAS RECEIVED
kPEnv     linseg    1, i(gkPRelTim), i(gkPRelLev)    ; MOVE THROUGH PITCH RELEASE ENVELOPE (FINAL VALUE WILL BE HELD)
kPEnv     =         kPEnv*kPSus                      ; RELEASE ENVELOPE RESCALED ACCORDING TO THE FINAL VALUE OF THE ATTACK SUSTAIN PORTION OF THE ENVELOPE BEFORE THE NOTE OFF WAS RECEIVED
kFEnv     transeg   1, i(gkFRelTim), -2, i(gkFRelLev) ; MOVE THROUGH FILTER RELEASE ENVELOPE (FINAL VALUE WILL BE HELD)
kFEnv     =         kFEnv*kFSus                      ; RELEASE ENVELOPE RESCALED ACCORDING TO THE FINAL VALUE OF THE ATTACK SUSTAIN PORTION OF THE ENVELOPE BEFORE THE NOTE OFF WAS RECEIVED
          endif                                      ; END OF THIS CONDITIONAL BRANCH
          rireturn                                   ; RETURN FROM REINITIALISATION PASS

aAEnv     interp    kAmpEnv                          ; SMOOTHER A-RATE AMPLITUDE ENVELOPE - MAY PROVE BENEFICIAL IF THERE ARE FAST CHANGING ENVELOPE SEGMENTS

          if gkwave=4 then
; OUTPUT OPCODE AMPLITUDE    |         FREQUENCY         | NO.OF_HARMONICS | LOWEST_HARMONIC | POWER | FUNCTION_TABLE
asig      gbuzz     gkamp*gktrm, kcps*gkvib*kPEnv*gkbendmlt, gkharm, gklh, gkmul, gicos
          else
ktrig     changed   gkwave
          if ktrig=1 then
          reinit    UPDATE
          endif
UPDATE:
asig      vco2      gkamp*gktrm, kcps*gkvib*kPEnv*gkbendmlt, (i(gkwave)-1)*2, kpw
          rireturn
          endif

; CHORUS
aMod      oscili    gkChoDep, gkChoRte, giChoShape
aMod      =         ((aMod*0.5)+(0.5*gkChoDep))
aMod      =         (aMod*0.01) + 0.0001
aCho      vdelay    asig, aMod*1000, 0.0101*1000
asig      =         asig+(aCho*gkChoAmt)

kBaseFrq  portk     gkBaseFrq, kporttime             ; APPLY PORTAMNETO SMOOTHING TO gkBaseFrq (CUTOFF FREQUENCY) VARIABLE
kCFoct    =         (kFEnv*gkFEnvAmt) + kBaseFrq     ; FINAL FILTER CUTOFF VALUE (IN CPS) INCORPORATING THE FILTER ENVELOPE AND THE FILTER BASE LEVEL
kCFoct    limit     kCFoct, 4, 14                    ; LIMIT FILTER CUTOFF RANGE - THIS PREVENTS THE POSSIBILITY OF AN EXPLODING FILTER GIVEN CUTOFF FREQUENCIES BEYOND THE NYQUIST FREQUENCY
kCFcps    =         cpsoct(kCFoct)                   ; CONVERT CUTOFF VALUE FROM AN OCT FORMAT VALUE INTO A CPS VALUE
aFilt     moogladder asig, kCFcps, gkRes             ; APPLY FILTER (MOOGLADDER - CPU INTENSIVE - MORE LIMITED POLYPHONY)

aFilt     =         aFilt*aAEnv                      ; APPLY AMPLITUDE ENVELOPE

; SEND FILTERED SIGNAL TO OUTPUT
          outs      aFilt*2.4, aFilt*2.4
gaSend    =         gaSend+(aFilt*gkDlyAmt)          ; CREATE AN EFFECTS SEND AUDIO SIGNAL WHICH IS SENT TO THE DELAY EFFECT INSTRUMENT
gaRvbSndL =         gaRvbSndL+(aFilt*gkRvbAmt)
gaRvbSndR =         gaRvbSndR+(aFilt*gkRvbAmt)
gkNoteOn  =         0                                ; CLEAR NOTE-ON FLAG
          endin

          instr     3                                ; THE POLYPHONIC INSTRUMENT
; CREATE PORTAMENTO ON PITCH PARAMETER
kporttime linseg    0, 0.01, 1                       ; PORTAMENTO TIME RISES QUICKLY TO A HELD VALUE OF '1'
kporttime =         kporttime*gkgliss                ; PORTAMENTO TIME FUNCTION SCALED BY VALUE OUTPUT BY FLTK SLIDER
kpw       portk     gkpw, kporttime*0.05             ; PORTAMENTO IS APPLIED TO gkpw VARIABLE

kmodwhl   init      0                                ; controller 1, 0 to 1
kmod      oscil     1, gkmodfreq, gisine             ; CREATE GENERAL MODULATION FUNCTION
gkvib     =         (kmod * kmodwhl * gkvibdep) + 1  ; CREATE VIBRATO (PITCH MODULATION) FROM GENERAL MODULATION FUNCTION
gktrm     =         1-(kmod*0.5*gktrmdep*kmodwhl)-(gktrmdep*0.5*kmodwhl) ; CREATE TREMOLO (AMPLITUDE MODULATION) FROM GENERAL MODULATION FUNCTION

kAmpEnv   linsegr   0, i(gkAAttTim), i(gkAAttLev), i(gkADecTim), i(gkASusLev), i(gkARelTim), 0 ; CREATE AMPLITUDE ENVELOPE
kPEnv     linsegr   i(gkPStrLev), i(gkPAttTim), i(gkPAttLev), i(gkPDecTim), 1, i(gkPRelTim), i(gkPRelLev) ; CREATE PITCH ENVELOPE
; kFEnv transegr 0,i(gkFAttTim),0,i(gkFAttLev),i(gkFDecTim),0,i(gkFSusLev),i(gkFRelTim),0,i(gkFRelLev) ;CREATE FILTER ENVELOPE (transegr DOESN'T SEEM TO WORK PROPERLY HERE SO i HAVE REPLACED WITH linsegr IN THE NEXT LINE)
kFEnv     linsegr   0, i(gkFAttTim), i(gkFAttLev), i(gkFDecTim), i(gkFSusLev), i(gkFRelTim), i(gkFRelLev) ; CREATE FILTER ENVELOPE

aAEnv     interp    kAmpEnv                          ; SMOOTHER A-RATE AMPLITUDE ENVELOPE - MAY PROVE BENEFICIAL IF THERE ARE FAST CHANGING ENVELOPE SEGMENTS

          if gkwave=4 then                           ; IF WAVE TYPE 4 HAS BEEN CHOSEN...
; OUTPUT OPCODE AMPLITUDE    |         FREQUENCY         | NO.OF_HARMONICS | LOWEST_HARMONIC | POWER | FUNCTION_TABLE
asig      gbuzz     gkamp*gktrm, p4*gkvib*kPEnv*gkbendmlt, gkharm, gklh, gkmul, gicos ; BUZZ WAVEFORM
          else                                       ; OTHERWISE...
ktrig     changed   gkwave                           ; IF WAVEFORM SELECTOR HAS BEEN CHANGED GENERATE A TRIGGER...
          if ktrig=1 then                            ; IF A TRIGGER HAS BEEN GENERATED (I.E. WAVEFORM SELECTOR HAS BEEN CHANGED)...
          reinit    UPDATE                           ; BEGIN A REINITIALISATION PASS FROM LABEL 'UPDATE'
          endif                                      ; END OF THIS CONDITIONAL BRANCH
UPDATE:                                              ; LABEL CALLED 'UPDATE'. REINIALISATION PASS BEGINS FROM HERE.
asig      vco2      gkamp*gktrm, p4*gkvib*kPEnv*gkbendmlt, (i(gkwave)-1)*2, kpw ; VCO2 WAVEFORM
          rireturn                                   ; RETURN FROM REINITIALISATION PASS
          endif                                      ; END OF CONDITIONAL BRANCH

; CHORUS
aMod      oscili    gkChoDep, gkChoRte, giChoShape
aMod      =         ((aMod*0.5)+(0.5*gkChoDep))
aMod      =         (aMod*0.01) + 0.0001
aCho      vdelay    asig, aMod*1000, 0.0101*1000
asig      =         asig+(aCho*gkChoAmt)

kBaseFrq  portk     gkBaseFrq, kporttime             ; APPLY PORTAMNETO SMOOTHING TO gkBaseFrq (CUTOFF FREQUENCY) VARIABLE
kCFoct    =         (kFEnv*gkFEnvAmt) + kBaseFrq     ; FINAL FILTER CUTOFF VALUE (IN CPS) INCORPORATING THE FILTER ENVELOPE AND THE FILTER BASE LEVEL
kCFoct    limit     kCFoct, 4, 14                    ; LIMIT FILTER CUTOFF RANGE - THIS PREVENTS THE POSSIBILITY OF AN EXPLODING FILTER GIVEN CUTOFF FREQUENCIES BEYOND THE NYQUIST FREQUENCY
kCFcps    =         cpsoct(kCFoct)                   ; CONVERT CUTOFF VALUE FROM AN OCT FORMAT VALUE INTO A CPS VALUE
aFilt     moogladder asig, kCFcps, gkRes             ; APPLY FILTER (MOOGLADDER - CPU INTENSIVE - MORE LIMITED POLYPHONY)
; aFilt  moogvcf2  asig, kCFcps, gkRes   ;APPLY FILTER (MOOCVCF2 - LESS CPU INTENSIVE - BETTER FOR POLYPHONY)

aFilt     =         aFilt*aAEnv                      ; APPLY AMPLITUDE ENVELOPE

; SEND FILTERED SIGNAL TO OUTPUT
          outs      aFilt*2.4, aFilt*2.4
gaSend    =         gaSend+(aFilt*gkDlyAmt)          ; CREATE AN EFFECTS SEND AUDIO SIGNAL WHICH IS SENT TO THE DELAY EFFECT INSTRUMENT
gaRvbSndL =         gaRvbSndL+(aFilt*gkRvbAmt)
gaRvbSndR =         gaRvbSndR+(aFilt*gkRvbAmt)
          endin

          instr     4                                ; PING PONG DELAY
imaxdelay =         2                                ; MAXIMUM DELAY TIME
kDlyTim   port      gkDlyTim, 0.1                    ; SMOOTH DELAY TIME CHANGES
aDlyTim   interp    kDlyTim                          ; INTERPOLATE TO CREATE A-RATE VERSION

; LEFT CHANNEL OFFSETTING DELAY (NO FEEDBACK!)
aBuffer   delayr    imaxdelay*.5                     ; ESTABLISH DELAY BUFFER
aLeftOffset deltap3   aDlyTim*.5                     ; TAP BUFFER
          delayw    gaSend                           ; WRITE AUDIO INTO BUFFER

; LEFT CHANNEL DELAY WITH FEEDBACK
aBuffer   delayr    imaxdelay                        ; ESTABLISH DELAY BUFFER
aDlySigL  deltap3   aDlyTim                          ; TAP BUFFER
          delayw    aLeftOffset+(aDlySigL*gkDlyFB)   ; WRITE AUDIO INTO BUFFER (ADD IN FEEDBACK SIGNAL)

; RIGHT CHANNEL DELAY WITH FEEDBACK
aBuffer   delayr    imaxdelay                        ; ESTABLISH DELAY BUFFER
aDlySigR  deltap3   aDlyTim                          ; TAP BUFFER
          delayw    gaSend+(aDlySigR*gkDlyFB)        ; WRITE AUDIO INTO BUFFER (ADD IN FEEDBACK SIGNAL)

          outs      (aDlySigL+aLeftOffset)*2.4, aDlySigR*2.4 ; SEND DELAY OUTPUT SIGNALS TO THE SPEAKERS
gaSend    =         0                                ; RESET EFFECTS SEND GLOBAL AUDIO VARIABLE TO PREVENT STUCK VALUES WHEN INSTR 1 STOPS PLAYING
gaRvbSndL =         gaRvbSndL+((aDlySigL+aLeftOffset)*gkRvbAmt)
gaRvbSndR =         gaRvbSndR+(aDlySigR*gkRvbAmt)
          endin

          instr     5
aL, aR    reverbsc  gaRvbSndL, gaRvbSndR, gkRvbTim, 10000
          outs      aL*2.4, aR*2.4
          clear     gaRvbSndL, gaRvbSndR
          endin
</CsInstruments>
<CsScore>
i 4  0 14  ; INSTRUMENT 4 PLAYS FOR 1 HOUR (PING-PONG DELAY)
i 5  0 14  ; INSTRUMENT 5 PLAYS FOR 1 HOUR (REVERB)
i 99 0 14  ; INSTRUMENT 99 PLAYS FOR 1 HOUR (UPDATES FLTK-MIDI SYNC)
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
