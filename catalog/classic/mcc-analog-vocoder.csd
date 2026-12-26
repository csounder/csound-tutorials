<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-analog-vocoder.csd: An Analogue Style Vocoder
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; FLTK INTERFACE CODE
; LABEL                    | WIDTH | HEIGHT | X | Y

; BORDERS    TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

; TEXT BOXES       TYPE | FONT | SIZE | WIDTH | HEIGHT | X |  Y

; COUNTERS           MIN | MAX | STEP1 | STEP2 | TYPE | WIDTH | HEIGHT | X | Y | OPCODE
gkbase    init      40                          ; Base note, 24 to 80
gknum     init      50                          ; Number of bands, 1 to 100
gk12_24   init      24                          ; Per octave, 12 to 24
; VALUE_DISPLAY_BOXES    WIDTH | HEIGHT | X | Y

; GENERAL_TEXT_SETTINGS   SIZE | FONT |  ALIGN | RED | GREEN | BLUE

; BUTTON BANKS    TYPE | NUMX | NUMY | WIDTH | HEIGHT | X | Y | OPCODE | INS | STARTTIM | DUR
gkModIn   init      0
gkCarIn   init      0
gkSynType init      0
; GENERAL_TEXT_SETTINGS   SIZE | FONT |  ALIGN | RED | GREEN | BLUE

; SLIDERS     MIN | MAX | EXP | TYPE |  DISP | WIDTH | HEIGHT | X | Y
gkbw      init      0.25                        ; Bandwidth (octaves), 0.01 to 1
gkincr    init      1.5                         ; Band Spacing (semitones), 1 to 12
gkBPGain  init      2                           ; Bandpass filters gain, 0.1 to 50
gkHPGain  init      15                          ; Highpass filter gain, 0.1 to 50
gkLPF     init      5000                        ; Lowpass, 40 to 10000
gkres     init      0                           ; Resonance, 0 to 1

; SET_INITIAL_VALUES  VALUE | HANDLE

; INSTRUCTIONS AND INFO PANEL

; TEXT BOXES            TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

; END OF FLTK INTERFACE CODE
gisine    ftgen     0, 0, 4096, 10, 1
gaCar     init      0
          opcode    VocoderChannel, a, aaiiiii  ; MODE UDO (K-RATE BASE FREQUENCY) - USED FOR NON-MIDI MODE
aMod, aCar, ibase, ibw, iincr, icount, inum xin ; NAME INPUT VARIABLES
amix      init      0
icf       =         cpsmidinn(ibase+(icount*iincr)) ; DERIVE FREQUENCY FOR *THIS* BANDPASS FILTER BASED ON BASE FREQUENCY AND FILTER NUMBER (icount)
icount    =         icount + 1                  ; INCREMENT COUNTER IN PREPARTION FOR NEXT FILTER

          if icf>15000 goto SKIP                ; IF FILTER FREQUENCY EXCEEDS A SENSIBLE LIMIT SKIP THE CREATION OF THIS FILTER AND END RECURSION
aModF     butbp     aMod, icf, ibw*icf          ; BANDPASS FILTER MODULATOR
          if gk12_24=24 then                    ; IF 24DB PER OCT MODE IS CHOSEN...
aModF     butbp     aModF, icf, ibw*icf         ; ...BANDPASS FILTER AGAIN TO SHARPEN CUTOFF SLOPES
          endif                                 ; END OF THIS CONDITIONAL BRANCH
aEnv      follow2   aModF, 0.01, 0.01           ; FOLLOW THE ENVELOPE OF THE FILTERED AUDIO
aCarF     butbp     aCar, icf, ibw*icf          ; BANDPASS FILTER CARRIER
          if gk12_24=24 then                    ; IF 24 DB PER OCT IS CHOSEN...
aCarF     butbp     aCarF, icf, ibw*icf         ; ...BANDPASS FILTER AGAIN TO SHARPEN CUTOFF SLOPES
          endif                                 ; END OF THIS CONDITIONAL BRANCH
          if icount < inum then                 ; IF MORE FILTERS STILL NEED TO BE CREATED...
amix      VocoderChannel aMod, aCar, ibase, ibw, iincr, icount, inum ; ...CALL UDO AGAIN WITH INCREMENTED COUNTER
          endif                                 ; END OF THIS CONDITIONAL BRANCH
SKIP:                                           ; LABEL
          xout      aCarF*aEnv + amix
          endop                                 ; END OF UDO
          instr     1                           ; SIMPLE SYNTH
icps      =         cpsmidinn(p4)               ; READ MIDI NOTE IN CPS FORMAT
aenv      linsegr   0, 0.01, 1, 0.02, 0         ; CREATE A SIMPLE GATE-TYPE ENVELOPE
          if gkSynType=0 then                   ; IF SYNTH TYPE CHOSEN FROM BUTTON BANK GUI IS SAWTOOTH...
a1        vco2      1, icps                     ; ...CREATE A SAWTOOTH WAVE TONE
          elseif gkSynType=1 then               ; IF SYNTH TYPE CHOSEN FROM BUTTON BANK GUI IS SQUARE...
a1        vco2      1, icps, 2, 0.5             ; ...CREATE A SQUARE WAVE TONE
          elseif gkSynType=2 then               ; IF SYNTH TYPE CHOSEN FROM BUTTON BANK GUI IS PULSE...
a1        vco2      1, icps, 2, 0.1             ; ...CREATE A PULSE WAVE TONE
          else                                  ; OTHERWISE...
a1        pinkish   1                           ; ...CREATE SOME PINK NOISE
          endif                                 ; END OF THIS CONDITIONAL BRANCH
gaCar     =         gaCar + (a1*aenv)           ; APPLY ENVELOPE
          endin

          instr     2
ktrig     changed   gkbase, gkbw, gknum, gkincr ; IF ANY OF THE INPUT VARIABLE ARE CHANGED GENERATE A MOMENTARY '1' VALUE (A BANG IN MAX-MSP LANGUAGE)
          if ktrig=1 then                       ; IF A CHANGED VALUE TRIGGER IS RECEIVED...
          reinit    UPDATE                      ; REINITIALISE THIS INSTRUMENT FROM THE LABEL 'UPDATE'
          endif                                 ; END OF THIS CONDITIONAL BRANCH
UPDATE:                                         ; LABEL
ibase     init      i(gkbase)                   ; CREATE AN INITIALISATION TIME VARIABLE FROM FLTK GUI CONTROL
inum      init      i(gknum)                    ; CREATE AN INITIALISATION TIME VARIABLE FROM FLTK GUI CONTROL
ibw       init      i(gkbw)                     ; CREATE AN INITIALISATION TIME VARIABLE FROM FLTK GUI CONTROL
iincr     init      i(gkincr)                   ; CREATE AN INITIALISATION TIME VARIABLE FROM FLTK GUI CONTROL
          if gkModIn=0 then                     ; IF MODULATOR INPUT CHOSEN IS 'Vocal Sample'...
aMod      diskin2   "AndItsAll.wav", 1, 0, 1    ; ...READ IN A SOUND FILE FROM HARD DISK
          elseif gkModIn=1 then                 ; IF MODULATOR INPUT CHOSEN IS 'Drum Loop'...
aMod      diskin2   "loop.wav", 1, 0, 1         ; ...READ IN A SOUND FILE FROM HARD DISK
          else                                  ; OTHERWISE...
aMod      diskin2   "fox.wav", 1, 0, 1          ; the live input
          endif                                 ; END OF THIS CONDITIONAL BRANCH
          if gkCarIn=0 then                     ; IF 'Internal Synth' IS CHOSEN FOR CARRIER INPUT...
aCar      moogladder gaCar, gkLPF, gkres        ; ... USE INTERNAL SYNTH AUDIO FROM INSTR 1 AND APPLY A LOW PASS FILTER
          else                                  ; OTHERWISE...
aCar      diskin2   "fox.wav", 1, 0, 1          ; the live input
          endif                                 ; END OF THIS CONDITIONAL BRANCH
icount    init      0                           ; INITIALISE THE FILTER COUNTER TO ZERO
amix      VocoderChannel aMod, aCar, ibase, ibw, iincr, icount, inum ; CALL 'VocoderChannel' UDO - (WILL RECURSE WITHIN THE UDO ITSELF FOR THEW REQUIRED NUMBER OF FILTERS
; HIGH-PASS CHANNEL
iHPcf     =         cpsmidinn(ibase+(inum*iincr)+1) ; HIGHPASS FILTER CUTOFF (ONE INCREMENT ABOVE THE HIGHEST BANDPASS FILTER)
iHPcf     limit     iHPcf, 2000, 18000          ; LIMIT THE HIGHPASS FILTER TO BE WITHIN SENSIBLE LIMITS

aModHP    buthp     aMod, iHPcf                 ; HIGHPASS FILTER THE MODULATOR
aEnv      follow2   aModHP, 0.01, 0.01          ; FOLLOW THE HIGHPASS FILTERED MODULATOR'S AMPLITUDE ENVELOPE
aCarHP    buthp     aCar, iHPcf                 ; HIGHPASS FILTER THE CARRIER
amix      =         (amix*gkBPGain)+(aCarHP*aEnv*gkHPGain) ; MIX THE HIGHPASS FILTERED CARRIER WITH THE BANDPASS FILTERS. APPLY THE MODULATOR'S ENVELOPE.
          outs      amix*.72, amix*.72          ; SEND AUDIO TO THE OUTPUTS
          clear     gaCar                       ; CLEAR THE INTERNAL SYNTH ACCUMULATING GLOBAL VARIABLE, READ FOR THE NEXT PERF. PASS
          rireturn                              ; RETURN FROM REINITIALISATION PASS. (NOT REALLY NEED AS THE endin FULFILS THE SAME FUNCTION.)
          endin
</CsInstruments>
<CsScore>
i 2 0 14  ; VOCODER PLAYS FOR 1 HOUR
; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.66 48 100
i 1 0.6 0.66 55 80
i 1 1.2 0.66 60 90
i 1 1.8 0.66 63 85
i 1 2.4 0.66 67 95
i 1 3   0.66 72 110
i 1 3.6 0.66 70 90
i 1 4.2 1.32 67 80
i 1 5.4 3    48 85
i 1 5.4 3    60 85
i 1 5.4 3    63 85
i 1 5.4 3    67 85
</CsScore>
</CsoundSynthesizer>
