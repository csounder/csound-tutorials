<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-bend-five.csd: Five Uses for the Pitch Wheel
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; FLTK INTERFACE CODE

; LABEL     WIDTH | HEIGHT | X | Y

; COUNTERS       MIN | MAX | STEP1 | STEP2 | TYPE | WIDTH | HEIGHT | X |  Y  | OPCODE
gksource  init      1                                       ; Sound File 1=Drums 2=Voice, 1 to 2
gkmode    init      2                                       ; Example, 1 to 5

; SET INITIAL VALUES FOR SLIDERS  |VALUE | HANDLE

; INSTRUCTIONS AND INFO PANEL                 WIDTH | HEIGHT | X | Y

; TEXT BOXES            TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

; END OF FLTK INTERFACE CODE

gifile1   ftgen     0, 0, 524288, 1, "808loopMono.wav", 0, 0, 0 ; FILE 1 STORED TO RAM (FOR 'mincer' opcode)
gifile2   ftgen     0, 0, 262144, 1, "AndItsAll.wav", 0, 0, 0 ; FILE 2 STORED TO RAM (FOR 'mincer' opcode)

          instr     1
kporttime linseg    0, 0.001, 0.01                          ; A FUNCTION THAT RAMPS UP QUICKLY FROM ZERO TO A HELD VALUE

          if gkmode=1 then                                  ; IF 'DISKIN PLAYER 1' EXAMPLE IS CHOSEN (OPTION 1). REVERSE_DOUBLE_SPEED -> STOP -> DOUBLE_SPEED
kbend     init      0                                       ; PITCH BEND OUTPUTS VALUES IN THE RANGE -2 TO 2. EQUILIBRIUM POSITION = 0
kbend     portk     kbend, kporttime                        ; APPLY PORTAMENTO SMOOTHING TO PITCH BEND CHANGES
          if gksource=1 then                                ; IF SOURCE IS 'DRUMS'...
asig      diskin2   "808loopMono.wav", kbend, 0, 1          ; CREATE AUDIO FROM DISKIN PLAYER USING FILE 1
          else                                              ; OTHERWISE (I.E. SOURCE IS 'VOICE')...
asig      diskin    "AndItsAll.wav", kbend, 0, 1            ; CREATE AUDIO FROM DISKIN PLAYER USING FILE 2
          endif                                             ; END OF CONDITIONAL
          outs      asig, asig                              ; SEND AUDIO TO OUPUTS

          elseif gkmode=2 then                              ; IF 'DISKIN PLAYER 2' EXAMPLE IS CHOSEN (OPTION 2). HALF-SPEED -> NORMAL-SPEED -> DOUBLE-SPEED
kbend     init      0                                       ; PITCH BEND OUTPUTS VALUES IN THE RANGE -1 TO 1. EQUILIBRIUM POSITION = 0
kbend     portk     kbend, kporttime                        ; APPLY PORTAMENTO SMOOTHING TO PITCH BEND CHANGES
          if gksource=1 then                                ; IF SOURCE IS 'DRUMS'...
asig      diskin2   "808loopMono.wav", octave(kbend), 0, 1  ; CREATE AUDIO FROM DISKIN PLAYER USING FILE 1
          else                                              ; OTHERWISE (I.E. SOURCE IS 'VOICE')...
asig      diskin    "AndItsAll.wav", octave(kbend), 0, 1    ; CREATE AUDIO FROM DISKIN PLAYER USING FILE 2
          endif                                             ; END OF CONDITIONAL
          outs      asig, asig                              ; SEND AUDIO TO OUPUTS

          elseif gkmode=3 then                              ; IF 'TIME-STRETCH 1' EXAMPLE IS CHOSEN (OPTION 3). REVERSE_NORMAL_SPEED -> STOP -> NORMAL_SPEED
kbend     init      0                                       ; PITCH BEND OUTPUTS VALUES IN THE RANGE -1 TO 1. EQUILIBRIUM POSITION = 0
icps      =         cpsmidinn(p4)                           ; READ IN MIDI PITCH
irtio     =         icps/cpsoct(8)                          ; CREATE A TRANSPOSITION RATIO (MIDDLE C WILL BE UNISON)
kbend     portk     kbend, kporttime                        ; APPLY PORTAMENTO SMOOTHING TO PITCH BEND CHANGES
ilen1     =         nsamp(gifile1)                          ; DEDUCE NUMBER OF AUDIO SAMPLE IN SOUND FILE
ilen2     =         nsamp(gifile2)                          ; DEDUCE NUMBER OF AUDIO SAMPLE IN SOUND FILE
aptr1     phasor    (kbend*sr)/ilen1                        ; CREATE A MOVING PHASE POINTER FOR FILE 1 (RANGE 0 - 1)
aptr2     phasor    (kbend*sr)/ilen2                        ; CREATE A MOVING PHASE POINTER FOR FILE 2 (RANGE 0 - 1)
          if gksource=1 then                                ; IF SOURCE IS 'DRUMS'...
asig      mincer    aptr1*(ilen1/sr), 1, irtio, gifile1, 0  ; TIME STRETCHING OF FILE 1
          else                                              ; OTHERWISE (I.E. SOURCE IS 'VOICE')...
asig      mincer    aptr2*(ilen2/sr), 1, irtio, gifile2, 0  ; TIME STRETCHING OF FILE 2
          endif                                             ; END OF CONDITIONAL BRANCH
          outs      asig, asig                              ; SEND AUDIO TO OUTPUTS AND CONTROL OUTPUT AMPLITUDE

          elseif gkmode=4 then                              ; IF 'TIME-STRETCH 2' EXAMPLE IS CHOSEN (OPTION 4). HALF_SPEED -> NORMAL_SPEED -> DOUBLE_SPEED
kbend     init      0                                       ; PITCH BEND OUTPUTS VALUES IN THE RANGE -1 TO 1. EQUILIBRIUM POSITION = 0
icps      =         cpsmidinn(p4)                           ; READ IN MIDI PITCH
irtio     =         icps/cpsoct(8)                          ; CREATE A TRANSPOSITION RATIO (MIDDLE C WILL BE UNISON)
kbend     =         octave(kbend)                           ; NOW WITHIN THE RANGE 0.5 - 2. EQUILIBRIUM POSITION = 1.
kbend     portk     kbend, kporttime                        ; APPLY PORTAMENTO SMOOTHING TO PITCH BEND CHANGES
ilen1     =         nsamp(gifile1)                          ; DEDUCE NUMBER OF AUDIO SAMPLE IN SOUND FILE
ilen2     =         nsamp(gifile2)                          ; DEDUCE NUMBER OF AUDIO SAMPLE IN SOUND FILE
aptr1     phasor    (kbend*sr)/ilen1                        ; CREATE A MOVING PHASE POINTER FOR FILE 1 (RANGE 0 - 1)
aptr2     phasor    (kbend*sr)/ilen2                        ; CREATE A MOVING PHASE POINTER FOR FILE 2 (RANGE 0 - 1)
          if gksource=1 then                                ; IF SOURCE IS 'DRUMS'...
asig      mincer    aptr1*(ilen1/sr), 1, irtio, gifile1, 0  ; TIME STRETCHING OF FILE 1
          else                                              ; OTHERWISE (I.E. SOURCE IS 'VOICE')...
asig      mincer    aptr2*(ilen2/sr), 1, irtio, gifile2, 0  ; TIME STRETCHING OF FILE 2
          endif                                             ; END OF CONDITIONAL BRANCH
          outs      asig, asig                              ; SEND AUDIO TO OUTPUTS AND CONTROL OUTPUT AMPLITUDE

          elseif gkmode=5 then                              ; IF 'PANNING' EXAMPLE IS CHOSEN (OPTION 5). PAN_TO_LEFT -> CENTRE -> PAN_TO_RIGHT
kbend     init      0                                       ; PITCH BEND OUTPUTS VALUES IN THE RANGE 0 - 1. EQUILIBRIUM POSITION = 0.5
kbend     portk     kbend, kporttime                        ; APPLY PORTAMENTO SMOOTHING TO PITCH BEND CHANGES
icps      =         cpsmidinn(p4)                           ; READ IN MIDI PITCH
irtio     =         icps/cpsoct(8)                          ; CREATE A TRANSPOSITION RATIO (MIDDLE C WILL BE UNISON)
          if gksource=1 then                                ; IF SOURCE IS 'DRUMS'...
asig      diskin2   "808loopMono.wav", irtio, 0, 1          ; CREATE LOOPING AUDIO SIGNAL FROM FILE 1
          else                                              ; OTHERWISE (I.E. SOURCE IS 'VOICE')...
asig      diskin2   "AndItsAll.wav", irtio, 0, 1            ; CREATE LOOPING AUDIO SIGNAL FROM FILE 2
          endif                                             ; END OF CONDITIONAL BRANCH
aL, aR    pan2      asig, kbend                             ; CREATE STEREO PANNED SIGNAL
          outs      aL, aR                                  ; SEND AUDIO TO OUPUTS

          endif                                             ; END OF CONDITIONAL BRANCH (SELECT EXAMPLE BLOCK)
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
