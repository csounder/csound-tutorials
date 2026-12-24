<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-mono-basic.csd: The Basic Monophonic Synth
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          maxalloc  2, 1

; FLTK INTERFACE CODE

; LABEL                        | WIDTH | HEIGHT | X | Y

; VALUE DISPLAY BOXES     WIDTH | HEIGHT | X |  Y

; SLIDERS                    MIN  |   MAX | EXP | TYPE |   DISP     | WIDTH | HEIGHT | X | Y
gkporttime init      .01                       ; Portamento Time, 0 to 1

; SET INITIAL VALUES   VALUE | HANDLE

; INSTRUCTIONS AND INFO PANEL

; TEXT BOXES            TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

; END OF FLTK INTERFACE CODE

gkcps     init      0                          ; INITIALISE GLOBAL VARIABLES
gisine    ftgen     0, 0, 4096, 10, 1

          instr     1                          ; NOTE ON/OFF AND PITCH REGISERING INSTRUMENT. THIS INSTRUMENT WILL BE TRIGGERED BY NOTE PLAYED ON THE MIDI KEYBOARD
icps      =         cpsmidinn(p4)              ; READ IN MIDI PITCH VALUES
gkcps     =         icps                       ; CREATE A K-RATE GLOBAL VARIABLE VERSION OF MIDI PITCH THAT WILL BE USED IN INSTRUMENT 2.
gkNoteOn  init      1                          ; A FLAG TO INDICATE WHEN A NEW NOTE HAS BEEN PLAYED. THIS FLAG IS CLEARED (RESET TO ZERO) AT THE BOTTOM OF INSTR 2.
          event_i   "i", 2, 0, -1              ; THE VERY FIRST MIDI NOTE PLAYED WILL TRIGGER AN INFINITELY HELD NOTE IN INSTR 2. THE maxalloc SETTING IN THE ORCHESTRA HEADER WILL PREVENT ANY FURTHER TRIGGERINGS.
          endin

          instr     2                          ; SOUND PRODUCING INSTRUMENT
; VIBRATO ENVELOPE CHARACTERISTICS
ivibamp   init      0.05
ivibdelayTim init      0.3
ivibRiseTim init      1.2
kvibfreq  init      6

; AMPLITUDE ENVELOPE CHARACTERISTICS
iAmpAttTim init      0.01
iAmpRelTim init      1

; RESONANT LOWPASS FILTER ENVELOPE CHARACTERISTICS (ADSR TYPE)
iFiltAttTim init      0.01                     ; FILTER ENVELOPE ATTACK TIME
iFiltAttLev init      1                        ; ATTACK LEVEL FOR THE FILTER ENVELOPE (RANGE 0 - 1)
iFiltDecTim init      2                        ; FILTER ENVELOPE DECAY TIME
iFiltRelTim init      1                        ; FILTER ENVELOPE RELEASE TIME
iFiltSusLev init      0.7                      ; SUSTAIN LEVEL FOR THE FILTER ENVELOPE (RANGE 0 - 1)
iFiltBase init      4                          ; BASIC FILTER CUTOFF OFFSET IN OCT FORMAT. ENVELOPE WILL BE ADDED TO THIS VALUE.
iFiltEnvRange init      10                     ; RANGE OF THE ENVELOPE'S INFLUENCE IN OCT FORMAT
kres      init      0.9                        ; FILTER RESONANCE

kactive1  active    1                          ; CONTINUALLY TRACK THE NUMBER OF ACTIVE INSTANCES OF INSTRUMENT 1. I.E. THE NUMBER OF MIDI NOTES HELD.

; CREATE PORTAMENTO ON PITCH PARAMETER
kporttime linseg    0, 0.01, 1                 ; PORTAMENTO TIME RISES QUICKLY TO A HELD VALUE OF '1'
kporttime =         kporttime*gkporttime       ; PORTAMENTO TIME FUNCTION SCALED BY VALUE OUTPUT BY FLTK SLIDER
kcps      portk     gkcps, kporttime           ; APPLY PORTAMENTO TO PITCH CHANGES

; SENSE WHEN TO RE-TRIGGER THE VIBRATO ENVELOPE...
          if gkNoteOn=1 then                   ; IF A NEW NOTE HAS BEGUN...
          reinit    RestartVibEnv              ; RESTART THE VIBRATO ENVELOPE FROM LABEL 'RestartVibEnv'
          endif                                ; END OF THIS CONDITIONAL BRANCH
; CREATE A VIBRATO FUNCTION - THIS ENVELOPE WILL BE TRIGGERED WITH EACH NEW NEW THAT IS PRESSED WHETHER LEGATO OR NOT
RestartVibEnv:                                 ; REINITIALISE FROM HERE IF A NEW NOTE HAS BEGUN - THIS WILL RESTART THE VIBRATO ENVELOPE
kvibenv   transeg   0, ivibdelayTim, 0, 0, ivibRiseTim, 2, ivibamp ; SLIGHTLY CONCAVE BUILD-UP (shape=2)
          rireturn                             ; RETURN FROM REINITIALISATION PASS
kvib      oscil     kvibenv, kvibfreq, gisine  ; CREATE VIBRATO FUNCTION
kvib      =         kvib+1                     ; SHIFT VIBRATO FUNCTION UP THE Y-AXIS SO THAT IT OSCILLATES ABOUT 1

; CREATE A SAWTOOTH OSCILLATOR USING THE vco2 OPCODE
asig      vco2      0.3, kcps*kvib

kAmpEnv   init      0                          ; INITIAL ENVELOPE STATE
kFiltEnv  init      0                          ; INITIAL ENVELOPE STATE
          if gkNoteOn=1&&kactive1=1 then       ; IF A NEW LEGATO PHRASE IS BEGUN (I.E. A NEW NOTE HAS BEEN PRESSED AND NO OTHER PREVIOUS NOTES ARE BEING HELD)...
          reinit    RestartLegEnvs             ; RESTART THE 'LEGATO PHRASE' ENVELOPES (IN THIS CASE AMPLITUDE AND FILTER)
          endif                                ; END OF THIS CONDITIONAL BRANCH
RestartLegEnvs:                                ; A LABEL: BEGIN A REINITIALISATION PASS FROM HERE TO RESTART THE LEGATO PHRASE ENVELOPES

          if kactive1>0 then                   ; IF A NEW LEGATO PHRASE IS BEGINNING...
kAmpEnv   transeg   i(kAmpEnv), iAmpAttTim, -2, 1 ; MOVE THROUGH AMPLITUDE ATTACK (NOTE ON) ENVELOPE. IT WILL HOLD THE FINAL VALUE
kAmpSus   =         kAmpEnv                    ; REGISTER OF THE FINAL VALUE OF THE ATTACK-SUSTAIN ENVELOPE - USED BY THE RELEASE STAGE OF THE ENVELOPE
kFiltEnv  transeg   i(kFiltEnv), iFiltAttTim, -2, iFiltAttLev, iFiltDecTim, -2, iFiltSusLev ; MOVE THROUGH FILTER ATTACK (NOTE ON) ENVELOPE. IT WILL HOLD THE FINAL VALUE
kFiltSus  =         kFiltEnv                   ; REGISTER OF THE FINAL VALUE OF THE ATTACK-SUSTAIN ENVELOPE - USED BY THE RELEASE STAGE OF THE ENVELOPE
          elseif kactive1=0 then               ; OR IF A LEGATO PHRASE HAS FINISHED (NO NOTE ARE BEGIN HELD)...
kAmpEnv   transeg   1, iAmpRelTim, -2, 0       ; MOVE THROUGH AMPLITUDE RELEASE ENVELOPE (FINAL VALUE WILL BE HELD)
kAmpEnv   =         kAmpEnv*kAmpSus            ; RELEASE ENVELOPE RESCALED ACCORDING TO THE FINAL VALUE OF THE ATTACK SUSTAIN PORTION OF THE ENVELOPE BEFORE THE NOTE OFF WAS RECEIVED
kFiltEnv  transeg   iFiltSusLev, iFiltRelTim, -2, 0 ; MOVE THROUGH FILTER RELEASE ENVELOPE (FINAL VALUE WILL BE HELD)
kFiltEnv  =         kFiltEnv*kFiltSus          ; RELEASE ENVELOPE RESCALED ACCORDING TO THE FINAL VALUE OF THE ATTACK SUSTAIN PORTION OF THE ENVELOPE BEFORE THE NOTE OFF WAS RECEIVED
          endif                                ; END OF THIS CONDITIONAL BRANCH
          rireturn                             ; RETURN FROM REINITIALISATION PASS

aAmpEnv   interp    kAmpEnv                    ; SMOOTHER A-RATE AMPLITUDE ENVELOPE - MAY PROVE BENEFICIAL IF THERE ARE FAST CHANGING ENVELOPE SEGMENTS
kFiltEnvScl =         cpsoct((kFiltEnv*iFiltEnvRange)+iFiltBase) ; FILTER ENVELOPE RESCALED AND CONVERTED FROM OCT FORMAT TO CPS

; CREATE A FILTERED VERSION OF THE OSCILLATOR SIGNAL
asig      moogladder asig, kFiltEnvScl, kres   ; MOOG LOWPASS FILTER SIGNAL

          outall    (asig*aAmpEnv)*3.8         ; SEND AUDIO TO OUTPUT
gkNoteOn  =         0                          ; CLEAR NOTE ON FLAG
          endin
</CsInstruments>
<CsScore>
; I 2 0 3600 ;sound producing instrument is always on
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
