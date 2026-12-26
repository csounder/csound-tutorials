<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-vocoder-bank.csd: A Vocoder with a Row of Bands
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

gisine    ftgen     0, 0, 4096, 10, 1
gaSyn     init      0

          opcode    VocoderChannel, a, aakiiiii ; MODE UDO
aMod, aCar, ksteepness, ibase, ibw, iincr, icount, inum xin ; NAME INPUT VARIABLES
icf       =         cpsmidinn(ibase+(icount*iincr)) ; DERIVE FREQUENCY FOR *THIS* BANDPASS FILTER BASED ON BASE FREQUENCY AND FILTER NUMBER (icount)
icount    =         icount + 1           ; INCREMENT COUNTER IN PREPARTION FOR NEXT FILTER

          if icf>15000 goto SKIP         ; IF FILTER FREQUENCY EXCEEDS A SENSIBLE LIMIT SKIP THE CREATION OF THIS FILTER AND END RECURSION

aModF     butbp     aMod, icf, ibw*icf   ; BANDPASS FILTER MODULATOR

          if ksteepness=2 then           ; IF 24DB PER OCT MODE IS CHOSEN...
aModF     butbp     aModF, icf, ibw*icf  ; ...BANDPASS FILTER AGAIN TO SHARPEN CUTOFF SLOPES
          endif                          ; END OF THIS CONDITIONAL BRANCH
aEnv      follow2   aModF, 0.05, 0.05    ; FOLLOW THE ENVELOPE OF THE FILTERED AUDIO

aCarF     butbp     aCar, icf, ibw*icf   ; BANDPASS FILTER CARRIER
          if ksteepness=2 then           ; IF 24 DB PER OCT IS CHOSEN...
aCarF     butbp     aCarF, icf, ibw*icf  ; ...BANDPASS FILTER AGAIN TO SHARPEN CUTOFF SLOPES
          endif                          ; END OF THIS CONDITIONAL BRANCH

amix      init      0                    ; INITIALISE MIX VARIABLE CONTAINING ALL SUBSEQUENT BANDS

          if icount < inum then          ; IF MORE FILTERS STILL NEED TO BE CREATED...
amix      VocoderChannel aMod, aCar, ksteepness, ibase, ibw, iincr, icount, inum ; ...CALL UDO AGAIN WITH INCREMENTED COUNTER
          endif                          ; END OF THIS CONDITIONAL BRANCH
SKIP:                                    ; LABEL
          xout      amix + (aCarF*aEnv)  ; MIX LOCAL BAND WITH SUBSEQUENT BANDS GENERATED VIA RECURSION
          endop                          ; END OF UDO

          instr     1                    ; READ IN WIDGETS
gkCarSource init      1                  ; Carrier source, 1 to 2: synth | external
gkbase    init      40                   ; Base, 24 to 80
gknum     init      16                   ; Number, 1 to 100
gkbw      init      0.1                  ; B width, 0.01 to 1
gkincr    init      5                    ; Spacing, 1 to 12
gkBPGain  init      0.6                  ; Bandpass, 0 to 1
gkHPGain  init      0.25                 ; Highpass, 0 to 1
gksteepness init      2                  ; Steepness, 1 to 2: 12dB/oct | 24dB/oct
gkSynType init      1                    ; Synth type, 1 to 4: saw | square | pulse | noise
gkgate    init      0                    ; Gate input
gklevel   init      1                    ; Level, 0 to 5
          endin

          instr     2                    ; SIMPLE SYNTH
icps      =         cpsmidinn(p4)        ; READ MIDI NOTE IN CPS FORMAT
icps      =         icps*0.5             ; TRANSPOSE DOWN AND OCTAVE
aenv      linsegr   0, 0.01, 1, 0.02, 0  ; CREATE A SIMPLE GATE-TYPE ENVELOPE

          if gkSynType==1 then           ; IF SYNTH TYPE CHOSEN FROM BUTTON BANK GUI IS SAWTOOTH...
a1        vco2      1, icps              ; ...CREATE A SAWTOOTH WAVE TONE
a1        tone      a1, 12000            ; LOWPASS FILTER THE SOUND
          elseif gkSynType=2 then        ; IF SYNTH TYPE CHOSEN FROM BUTTON BANK GUI IS SQUARE...
a1        vco2      1, icps, 2, 0.5      ; ...CREATE A SQUARE WAVE TONE
a1        tone      a1, 12000            ; LOWPASS FILTER THE SOUND
          elseif gkSynType=3 then        ; IF SYNTH TYPE CHOSEN FROM BUTTON BANK GUI IS PULSE...
a1        vco2      1, icps, 2, 0.1      ; ...CREATE A PULSE WAVE TONE
a1        tone      a1, 12000            ; LOWPASS FILTER THE SOUND
          else                           ; OTHERWISE...
a1        pinkish   10                   ; ...CREATE SOME PINK NOISE
a1        butbp     a1, icps, icps       ; BANDPASS FILTER THE SOUND. BANDWIDTH = 1 OCTAVE. NARROW BANDWIDTH IF YOU WANT MORE OF A SENSE OF PITCH IN THE NOISE SIGNAL.
          endif                          ; END OF THIS CONDITIONAL BRANCH
gaSyn     =         gaSyn + (a1*aenv)    ; APPLY ENVELOPE
          endin

          instr     3
ktrig     changed   gkbase, gkbw, gknum, gkincr ; IF ANY OF THE INPUT VARIABLE ARE CHANGED GENERATE A MOMENTARY '1' VALUE (A BANG IN MAX-MSP LANGUAGE)
          if ktrig=1 then                ; IF A CHANGED VALUE TRIGGER IS RECEIVED...
          reinit    UPDATE               ; REINITIALISE THIS INSTRUMENT FROM THE LABEL 'UPDATE'
          endif                          ; END OF THIS CONDITIONAL BRANCH
UPDATE:                                  ; LABEL
ibase     init      i(gkbase)            ; CREATE AN INITIALISATION TIME VARIABLE FROM FLTK GUI CONTROL
inum      init      i(gknum)             ; CREATE AN INITIALISATION TIME VARIABLE FROM FLTK GUI CONTROL
ibw       init      i(gkbw)              ; CREATE AN INITIALISATION TIME VARIABLE FROM FLTK GUI CONTROL
iincr     init      i(gkincr)            ; CREATE AN INITIALISATION TIME VARIABLE FROM FLTK GUI CONTROL

aMod      diskin2   "fox.wav", 1, 0, 1   ; the live input

; GATE MODULATOR SIGNAL
          if gkgate==1 then              ; IF 'Gate Modulator' SWITCH IS ON....
krms      rms       aMod                 ; SCAN RMS OF MODUALTOR SIGNAL
kgate     =         (krms<0.05?0 : 1)      ; IF RMS OF MODULATOR SIGNAL IS BELOW A THRESHOLD, GATE WILL BE CLOSED (ZERO) OTHERWISE IT WILL BE OPEN ('1'). LOWER THE THRESHOLD IF THE GATE IS CUTTING OUT TOO MUCH DESIRED SIGNAL, RAISE IT IF TOO MUCH EXTRANEOUS NOISE IS ENTERING THE OUTPUT SIGNAL.
kgate     port      kgate, 0.01          ; DAMP THE OPENING AND CLOSING OF THE GATE SLIGHTLY
agate     interp    kgate                ; INTERPOLATE GATE VALUE AND CREATE AN A-RATE VERSION
aMod      =         aMod * agate         ; APPLY THE GATE TO THE MODULATOR SIGNAL
          endif

          if gkCarSource==1 then         ; IF 'SYNTH' IS CHOSEN AS CARRIER SOURCE...
aCar      =         gaSyn                ; ...ASSIGN SYNTH SIGNAL FROM INSTR 2 AS CARRIER SIGNAL
          else                           ; OTHERWISE...
aCar      diskin2   "fox.wav", 1, 0, 1   ; the live input
          endif

icount    init      0                    ; INITIALISE THE FILTER COUNTER TO ZERO
amix      VocoderChannel aMod, aCar, gksteepness, ibase, ibw, iincr, icount, inum ; CALL 'VocoderChannel' UDO - (WILL RECURSE WITHIN THE UDO ITSELF FOR THEW REQUIRED NUMBER OF FILTERS

; HIGH-PASS CHANNEL
iHPcf     =         cpsmidinn(ibase+(inum*iincr)+1) ; HIGHPASS FILTER CUTOFF (ONE INCREMENT ABOVE THE HIGHEST BANDPASS FILTER)
iHPcf     limit     iHPcf, 2000, 18000   ; LIMIT THE HIGHPASS FILTER TO BE WITHIN SENSIBLE LIMITS

aModHP    buthp     aMod, iHPcf          ; HIGHPASS FILTER THE MODULATOR
aEnv      follow2   aModHP, 0.01, 0.01   ; FOLLOW THE HIGHPASS FILTERED MODULATOR'S AMPLITUDE ENVELOPE
aCarHP    buthp     aCar, iHPcf          ; HIGHPASS FILTER THE CARRIER
amix      =         ((amix*gkBPGain*5)+(aCarHP*aEnv*gkHPGain*3))*gklevel ; MIX THE HIGHPASS FILTERED CARRIER WITH THE BANDPASS FILTERS. APPLY THE MODULATOR'S ENVELOPE.

          outs      amix*3.4, amix*3.4   ; SEND AUDIO TO THE OUTPUTS
          clear     gaSyn                ; CLEAR THE INTERNAL SYNTH ACCUMULATING GLOBAL VARIABLE, READ FOR THE NEXT PERF. PASS
          rireturn                       ; RETURN FROM REINITIALISATION PASS. (NOT REALLY NEED AS THE endin FULFILS THE SAME FUNCTION.)
          endin
</CsInstruments>
<CsScore>
i 1 0 36  ; READ IN WIDGETS
i 3 0 36  ; VOCODER
; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 2 0   0.66 48 100
i 2 0.6 0.66 55 80
i 2 1.2 0.66 60 90
i 2 1.8 0.66 63 85
i 2 2.4 0.66 67 95
i 2 3   0.66 72 110
i 2 3.6 0.66 70 90
i 2 4.2 1.32 67 80
i 2 5.4 3    48 85
i 2 5.4 3    60 85
i 2 5.4 3    63 85
i 2 5.4 3    67 85
e
</CsScore>
</CsoundSynthesizer>
