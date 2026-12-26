<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-pm-pair-loop.csd: Phase Modulation: Feedback Around the Pair
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; FLTK INTERFACE CODE
; LABEL                                                        | WIDTH | HEIGHT | X | Y

; ON | OFF | TYPE | WIDTH | HEIGHT | X | Y | OPCODE | INS | STARTTIM | IDUR
gkOnOff   init      1                            ; On/Off(MIDI)
gkExit    init      0                            ; Exit

; VALUE DISPLAY BOXES     WIDTH | HEIGHT | X |  Y

; MIN  |   MAX | EXP | TYPE |   DISP     | WIDTH | HEIGHT | X | Y
gkbasefreq init      100                         ; Base frequency, 20 to 20000
gkindex   init      3                            ; Modulation index, 0 to 100
gkCarAmp  init      6000                         ; Carrier amplitude, 0 to 30000
gkFBRatio init      0.1                          ; Feedback ratio, 0 to 1
; BORDERS    ITYPE, IFONT, ISIZE, IWIDTH, IHEIGHT, IX, IY

; MIN | MAX | STEP | TYPE | WIDTH | HEIGHT | X  | Y
gkCarRatio init      1                           ; Carrier frequency, .125 to 8
gkModRatio init      1                           ; Modulator frequency, .125 to 8
; TEXT BOXES          TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

; INSTRUCTIONS AND INFO PANEL
; TEXT BOXES            TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

; END OF FLTK INTERFACE CODE
gisine    ftgen     0, 0, 65537, 10, 1           ; A SINE WAVE THAT CAN BE REFERENCED BY THE GLOBAL VARIABLE 'gisine'
          instr     1                            ; MIDI INPUT INSTRUMENT
          if p4 == 0 then                        ; IF FLTK/MIDI SWITCH IS SET TO 'FLTK'...
          turnoff                                ; TURN THIS INSTRUMENT OFF
          endif                                  ; END OF CONDITIONAL BRANCHING
icps      =         cpsmidinn(p4)                ; READ CYCLES PER SECOND VALUE FROM MIDI INPUT
iamp      =         p5/127                       ; READ IN A NOTE VELOCITY VALUE FROM THE MIDI INPUT
; P1 | P4 | P5
aoutL, aoutR subinstr  2, icps, iamp             ; ACTIVATE A SUB-INSTRUMENT
          outs      aoutL/7123, aoutR/7123       ; SEND AUDIO TO SPEAKERS
          endin

          instr     2                            ; FM INSTRUMENT
kactive1  active    1                            ; SENSE NUMBER OF ACTIVE INSTANCES OF INSTRUMENT 1 (I.E. MIDI ACTIVATED INSTRUMENT)
          if gkOnOff=0&&kactive1=0 then          ; IF FLTK/MIDI SWITCH IS SET TO 'MIDI' AND NO MIDI NOTES ARE ACTIVE...
          turnoff                                ; TURN THIS INSTRUMENT
          endif                                  ; END OF CONDITIONAL BRANCHING
          if p4 == 0 then                        ; IF FLTK/MIDI SWITCH IS SET TO 'FLTK'...
kCarAmp   =         gkCarAmp                     ; SET kamp TO FLTK SLIDER VALUE gkamp
kbasefreq =         gkbasefreq                   ; SET FUNDEMENTAL TO FLTK SLIDER gkfund
kindex    =         gkindex                      ; SET INDEX TO FLTK SLIDER gkindex
          else                                   ; OTHERWISE...
kbasefreq =         p4                           ; SET FUNDEMENTAL TO RECEIVED p4 RECEIVED FROM INSTR 1. I.E. MIDI PITCH
kCarAmp   =         p5 * gkCarAmp                ; SET AMPLITUDE TO RECEIVED p5 RECEIVED FROM INSTR 1 (I.E. MIDI VELOCITY) MULTIPLIED BY FLTK SLIDER gkamp.
kindex    =         p5 * gkindex                 ; SET INDEX TO FLTK SLIDER gkindex MULTIPLIED BY AMPLITUDE VALUES RECEIVED FROM CALLING INSTRUMENT
          endif                                  ; END OF CONDITIONAL BRANCHING
iporttime =         .02                          ; PORTAMENTO FUNCTION (WILL BE USED TO SMOOTH PARAMETER MOVED BY FLTK WIDGETS)
kporttime linseg    0, .001, iporttime, 1, iporttime ; PORTAMENTO FUNCTION (WILL BE USED TO SMOOTH PARAMETER MOVED BY FLTK WIDGETS)
kindex    portk     kindex, kporttime            ; APPLY SMOOTHING PORTAMENTO TO THE VARIABLE 'kindex'
kbasefreq portk     kbasefreq, kporttime         ; APPLY SMOOTHING PORTAMENTO TO THE VARIABLE 'kbasefreq'
kFBRatio  portk     gkFBRatio, kporttime         ; APPLY SMOOTHING PORTAMENTO TO THE VARIABLE 'kFBratio'
kCarAmp   portk     kCarAmp, kporttime           ; APPLY SMOOTHING PORTAMENTO TO THE VARIABLE 'gkCarAmp'
aFB       init      0                            ; CREATE AN INITIAL VALUE FOR THE FEEDBACK SIGNAL
aModPhase phasor    kbasefreq * gkModRatio       ; CREATE A MOVING PHASE VALUE THAT WILL BE USED TO READ CREATE THE MODULATOR
aModulator tablei    aModPhase+aFB, gisine, 1, 0, 1 ; MODULATOR OSCILLATOR IS CREATED. NOTE THAT FEEDBACK SIGNAL IS ADDED TO THE POINTER VARIABLE
aModulator =         aModulator * (kindex*.17)   ; MODULATOR RESCALED
aCarrPhase phasor    kbasefreq * gkCarRatio      ; CREATE A MOVING PHASE VALUE THAT WILL BE USED TO READ CREATE THE CARRIER
aCarrPhase =         aCarrPhase + aModulator     ; MODULATOR SIGNAL IS ADDED TO CARRIER PHASE VARIABLE
aCarrier  tablei    aCarrPhase, gisine, 1, 0, 1  ; MODULATOR OSCILLATOR IS CREATED. NOTE THAT FEEDBACK SIGNAL IS ADDED TO THE POINTER VARIABLE
aFB       =         aCarrier * kFBRatio          ; FEEDBACK SIGNAL UPDATED FOR THE NEXT PASS
aAntiClick linsegr   0, 0.001, 1, 0.01, 0        ; ANTI CLICK ENVELOPE
aCarrier  =         aCarrier*kCarAmp*aAntiClick  ; CARRIER AMPLITUDE IS RESCALED
          outs      aCarrier/7123, aCarrier/7123 ; SEND THE AUDIO OUTPUT OF THE CARRIER WAVEFORM *ONLY* TO THE OUTPUTS
          endin

          instr     999                          ; QUIT
          exitnow
          endin
</CsInstruments>
<CsScore>
; a MIDI keyboard can play instrument 1: p4 = MIDI key, p5 = velocity
i 2 0 14 0 0
</CsScore>
</CsoundSynthesizer>
