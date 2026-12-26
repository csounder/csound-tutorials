<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-pm-three.csd: Phase Modulation: A Chain of Three
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; FLTK INTERFACE CODE

; LABEL                                  | WIDTH | HEIGHT | X | Y

; ON | OFF | TYPE | WIDTH | HEIGHT | X | Y | OPCODE | INS | STARTTIM | IDUR
gkOnOff   init      1                            ; On/Off(MIDI)

; VALUE DISPLAY BOXES     WIDTH | HEIGHT | X |  Y

; SLIDERS                   MIN  |   MAX | EXP | TYPE |   DISP     | WIDTH | HEIGHT | X | Y
gkbasefreq init      50                          ; Base frequency, 20 to 20000
gkindex1  init      0.25                         ; Modulation index 1, 0 to 1
gkindex2  init      0.25                         ; Modulation index 2, 0 to 1
gkCarAmp  init      0.15                         ; Carrier amplitude, 0 to 1
gkChoDep  init      0.003                        ; Chorus depth, 0 to 0.1
gkChoRte  init      1                            ; Chorus rate, 0 to 10
gkChoMix  init      0.5                          ; Chorus dry/wet mix, 0 to 1

; BORDERS    TYPE | FONT | SIZE | WIDTH | HEIGHT |  X | Y

; TEXT BOXES       MIN | MAX | STEP | TYPE | WIDTH | HEIGHT | X  | Y
gkModRatio1 init      3.001                      ; Frequency ratios: Modulation 1, .125 to 8
gkModRatio2 init      5.001                      ; Frequency ratios: Modulation 2, .125 to 8
gkCarRatio init      1                           ; Frequency ratios: Carrier, .125 to 8

; TEXT BOXES      TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

; INSTRUCTIONS AND INFO PANEL

; TEXT BOXES            TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

; END OF FLTK INTERFACE CODE

gisine    ftgen     0, 0, 65537, 10, 1           ; A SINE WAVE THAT CAN BE REFERENCED BY THE GLOBAL VARIABLE 'gisine'
          zakinit   2, 2

          instr     1                            ; MIDI INPUT INSTRUMENT
          if p4 == 0 then                        ; IF FLTK/MIDI SWITCH IS SET TO 'FLTK'...
          turnoff                                ; TURN THIS INSTRUMENT OFF
          endif                                  ; END OF CONDITIONAL BRANCHING
icps      =         cpsmidinn(p4)                ; READ CYCLES PER SECOND VALUE FROM MIDI INPUT
iamp      =         p5/127                       ; READ IN A NOTE VELOCITY VALUE FROM THE MIDI INPUT
; P1 | P4 | P5
aoutL, aoutR subinstr  2, icps, iamp             ; ACTIVATE A SUB-INSTRUMENT
          outs      aoutL, aoutR                 ; SEND AUDIO TO SPEAKERS
          endin

          instr     2                            ; FM INSTRUMENT
kactive1  active    1                            ; SENSE NUMBER OF ACTIVE INSTANCES OF INSTRUMENT 1 (I.E. MIDI ACTIVATED INSTRUMENT)
          if gkOnOff=0&&kactive1=0 then          ; IF FLTK/MIDI SWITCH IS SET TO 'MIDI' AND NO MIDI NOTES ARE ACTIVE...
          turnoff                                ; TURN THIS INSTRUMENT
          endif                                  ; END OF CONDITIONAL BRANCHING
          if p4 == 0 then                        ; IF FLTK/MIDI SWITCH IS SET TO 'FLTK'...
kCarAmp   =         gkCarAmp                     ; SET kamp TO FLTK SLIDER VALUE gkamp
kbasefreq =         gkbasefreq                   ; SET FUNDEMENTAL TO FLTK SLIDER gkfund
kindex1   =         gkindex1                     ; SET INDEX TO FLTK SLIDER gkindex
kindex2   =         gkindex2                     ; SET INDEX TO FLTK SLIDER gkindex
          else                                   ; OTHERWISE...
kbasefreq =         p4                           ; SET FUNDEMENTAL TO RECEIVED p4 RECEIVED FROM INSTR 1. I.E. MIDI PITCH
kCarAmp   =         p5 * gkCarAmp                ; SET AMPLITUDE TO RECEIVED p5 RECEIVED FROM INSTR 1 (I.E. MIDI VELOCITY) MULTIPLIED BY FLTK SLIDER gkamp.
kindex1   =         p5 * gkindex1                ; SET INDEX TO FLTK SLIDER gkindex MULTIPLIED BY AMPLITUDE VALUES RECEIVED FROM CALLING INSTRUMENT
kindex2   =         p5 * gkindex2                ; SET INDEX TO FLTK SLIDER gkindex MULTIPLIED BY AMPLITUDE VALUES RECEIVED FROM CALLING INSTRUMENT
          endif                                  ; END OF CONDITIONAL BRANCHING

iporttime =         .01                          ; PORTAMENTO FUNCTION (WILL BE USED TO SMOOTH PARAMETER MOVED BY FLTK WIDGETS)
kporttime linseg    0, .001, iporttime, 1, iporttime ; PORTAMENTO FUNCTION (WILL BE USED TO SMOOTH PARAMETER MOVED BY FLTK WIDGETS)

kindex1   portk     kindex1, kporttime           ; APPLY SMOOTHING PORTAMENTO TO THE VARIABLE 'kindex1'
kindex2   portk     kindex2, kporttime           ; APPLY SMOOTHING PORTAMENTO TO THE VARIABLE 'kindex2'
kbasefreq portk     kbasefreq, kporttime         ; APPLY SMOOTHING PORTAMENTO TO THE VARIABLE 'kbasefreq'
kCarAmp   portk     kCarAmp, kporttime           ; APPLY SMOOTHING PORTAMENTO TO THE VARIABLE 'kCarAmp'

aModPhase1 phasor    kbasefreq * gkModRatio1     ; CREATE A MOVING PHASE VALUE THAT WILL BE USED TO READ CREATE MODULATOR 1
aModulator1 tablei    aModPhase1, gisine, 1, 0, 1 ; MODULATOR 1 IS CREATED
aModulator1 =         aModulator1*kindex1        ; MODULATOR 1 AMPLITUDE RESCALED

aModPhase2 phasor    kbasefreq * gkModRatio2     ; CREATE A MOVING PHASE VALUE THAT WILL BE USED TO READ CREATE MODULATOR 2
aModPhase2 =         aModPhase2 + aModulator1    ; MODULATOR 1 SIGNAL IS ADDED TO MODULATOR 2 PHASE VARIABLE
aModulator2 tablei    aModPhase2, gisine, 1, 0, 1 ; MODULATOR 2 OSCILLATOR IS CREATED
aModulator2 =         aModulator2 * kindex2      ; MODULATOR 2 AMPLITUDE RESCALED

aCarrPhase phasor    kbasefreq * gkCarRatio      ; CREATE A MOVING PHASE VALUE THAT WILL BE USED TO READ CREATE THE CARRIER
aCarrPhase =         aCarrPhase + aModulator2    ; MODULATOR 2 SIGNAL IS ADDED TO CARRIER PHASE VARIABLE
aCarrier  tablei    aCarrPhase, gisine, 1, 0, 1  ; MODULATOR OSCILLATOR IS CREATED
aAntiClick linsegr   0, 0.001, 1, 0.01, 0        ; ANTI CLICK ENVELOPE
aCarrier  =         aCarrier*kCarAmp*aAntiClick  ; CARRIER AMPLITUDE IS RESCALED

          zawm      aCarrier, 1                  ; MIX PM SYNTHESIZED TONES INTO ZAK AUDIO CHANNEL 1
          endin

          instr     3                            ; CHORUS
iporttime =         0.05                         ; DEFINE A RAMPING UP VARIABLE THAT WILL BE USED FOR PORTAMENTO TIME
kporttime linseg    0, 0.01, iporttime, 1, iporttime ; DEFINE A RAMPING UP VARIABLE THAT WILL BE USED FOR PORTAMENTO TIME
kChoDep   portk     gkChoDep, kporttime          ; APPLY PORTAMENTO SMOOTHING TO SLIDER VARIABLE gkChoDep
ain       zar       1                            ; READ AUDIO FROM ZAK CHANNEL 1
ichooffset init      0.001                       ; OFFSET TIME FOR CHORUSING DELAY
achodepth interp    kChoDep                      ; CONVERT kChoDep TO A-RATE
kchofrq   randomi   -gkChoRte, gkChoRte, 1       ; CREATE CHORUS RATE VARIABLE AS RANDOMLY MOVING VARIABLE THE RANGE OF WHICH IS DEFINED BY SLIDER 'Chorus Rate'
adlt      oscili    kChoDep * 0.5, kchofrq*gkChoRte, gisine ; CREATE DELAY TIME VARIABLE
adlt      =         adlt + (achodepth * 0.5) + ichooffset ; OFFSET DELAY TIME VARIABLE

imaxdlt   init      1                            ; DEFINE MAXIMUM DELAY TIME
abuffer   delayr    1                            ; SET UP DELAY BUFFER
atap      deltap3   adlt                         ; READ A DELAY TAP FROM THE BUFFER
          delayw    ain                          ; WRITE AUDIO INTO BUFFER
          zawm      atap, 2                      ; MIX CHORUSED TONES INTO ZAK CHANNEL 2
          endin

          instr     4                            ; AUDIO OUTPUT
adry      zar       1                            ; READ DRY SIGNAL FROM ZAK CHANNEL 1
acho      zar       2                            ; READ CHORUSED AUDIO FROM ZAK CHANNEL 2
amix      ntrpol    adry, acho, gkChoMix         ; MIX DRY AND CHORUSED AND AUDIO
          outs      amix, amix                   ; SEND AUDIO TO OUTPUTS
          zacl      0, 2                         ; CLEAR ZAK VARIABLES
          endin
</CsInstruments>
<CsScore>
i 3 0 36  ; CHORUS VOICES
i 3 0 36  ; CHORUS VOICES
i 3 0 36  ; CHORUS VOICES
i 3 0 36  ; CHORUS VOICES
i 3 0 36  ; CHORUS VOICES
i 3 0 36  ; CHORUS VOICES
i 3 0 36  ; CHORUS VOICES
i 3 0 36  ; CHORUS VOICES
i 3 0 36  ; CHORUS VOICES
i 4 0 36  ; AUDIO OUTPUT
; a MIDI keyboard can play instrument 1: p4 = MIDI key, p5 = velocity
i 2 0 14 0 0
</CsScore>
</CsoundSynthesizer>
