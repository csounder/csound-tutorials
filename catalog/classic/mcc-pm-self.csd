<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-pm-self.csd: Phase Modulation: One Oscillator and Feedback
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; FLTK INTERFACE CODE

; LABEL                                       | WIDTH | HEIGHT | X | Y

; ON | OFF | TYPE | WIDTH | HEIGHT | X | Y | OPCODE | INS | STARTTIM | IDUR
gkOnOff   init      1                      ; On/Off(MIDI)
gkExit    init      0                      ; Exit

; VALUE DISPLAY BOXES     WIDTH | HEIGHT | X |  Y

; MIN  |   MAX | EXP | TYPE |   DISP     | WIDTH | HEIGHT | X | Y
gkfreq    init      100                    ; Base Frequency, 20 to 20000
gkAmp     init      .842                   ; Amplitude, 0 to 30000
gkFBRatio init      0.1                    ; Feedback Ratio, 0 to 1

; INSTRUCTIONS AND INFO PANEL

; TEXT BOXES            TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

; END OF FLTK INTERFACE CODE

gisine    ftgen     0, 0, 65537, 10, 1     ; A SINE WAVE THAT CAN BE REFERENCED BY THE GLOBAL VARIABLE 'gisine'

          instr     1                      ; MIDI INPUT INSTRUMENT
          if p4 == 0 then                  ; IF FLTK/MIDI SWITCH IS SET TO 'FLTK'...
          turnoff                          ; TURN THIS INSTRUMENT OFF
          endif                            ; END OF CONDITIONAL BRANCHING
icps      =         cpsmidinn(p4)          ; READ CYCLES PER SECOND VALUE FROM MIDI INPUT
iamp      =         p5/127                 ; READ IN A NOTE VELOCITY VALUE FROM THE MIDI INPUT
; P1 | P4 | P5
aoutL, aoutR subinstr  2, icps, iamp       ; ACTIVATE A SUB-INSTRUMENT
          outs      aoutL, aoutR           ; SEND AUDIO TO SPEAKERS
          endin

          instr     2                      ; FM INSTRUMENT
kactive1  active    1                      ; SENSE NUMBER OF ACTIVE INSTANCES OF INSTRUMENT 1 (I.E. MIDI ACTIVATED INSTRUMENT)
          if gkOnOff=0&&kactive1=0 then    ; IF FLTK/MIDI SWITCH IS SET TO 'MIDI' AND NO MIDI NOTES ARE ACTIVE...
          turnoff                          ; TURN THIS INSTRUMENT
          endif                            ; END OF CONDITIONAL BRANCHING
          if p4 == 0 then                  ; IF FLTK/MIDI SWITCH IS SET TO 'FLTK'...
kAmp      =         gkAmp                  ; SET kamp TO FLTK SLIDER VALUE gkamp
kfreq     =         gkfreq                 ;
          else                             ; OTHERWISE...
kfreq     =         p4                     ; SET FUNDEMENTAL TO RECEIVED p4 RECEIVED FROM INSTR 1. I.E. MIDI PITCH
kAmp      =         p5 * gkAmp             ; SET AMPLITUDE TO RECEIVED p5 RECEIVED FROM INSTR 1 (I.E. MIDI VELOCITY) MULTIPLIED BY FLTK SLIDER gkamp.
          endif                            ; END OF CONDITIONAL BRANCHING

iporttime =         .02                    ; PORTAMENTO FUNCTION (WILL BE USED TO SMOOTH PARAMETER MOVED BY FLTK WIDGETS)
kporttime linseg    0, .001, iporttime, 1, iporttime ; PORTAMENTO FUNCTION (WILL BE USED TO SMOOTH PARAMETER MOVED BY FLTK WIDGETS)

kfreq     portk     kfreq, kporttime       ; APPLY SMOOTHING PORTAMENTO TO THE VARIABLE 'kbasefreq'
kFBRatio  portk     gkFBRatio, kporttime   ; APPLY SMOOTHING PORTAMENTO TO THE VARIABLE 'kFBratio'
kAmp      portk     kAmp, kporttime        ; APPLY SMOOTHING PORTAMENTO TO THE VARIABLE 'gkAmp'

aFB       init      0                      ; CREATE AN INITIAL VALUE FOR THE FEEDBACK SIGNAL
aCarPhase phasor    kfreq                  ; CREATE A MOVING PHASE VALUE THAT WILL BE USED TO READ CREATE THE CARRIER
aCarrier  tablei    aCarPhase+aFB, gisine, 1, 0, 1 ; CARRIER OSCILLATOR IS CREATED. NOTE THAT FEEDBACK SIGNAL IS ADDED TO THE POINTER VARIABLE
aFB       =         aCarrier * kFBRatio    ; FEEDBACK SIGNAL UPDATED FOR THE NEXT PASS
aAntiClick linsegr   0, 0.001, 1, 0.01, 0  ; ANTI CLICK ENVELOPE
          outs      aCarrier*kAmp*aAntiClick, aCarrier*kAmp*aAntiClick ; SEND THE AUDIO OUTPUT OF THE CARRIER WAVEFORM TO THE OUTPUTS - RESCALE WITH 'gkAmp' VARIABLE
          endin

          instr     999
          exitnow
          endin
</CsInstruments>
<CsScore>
; a MIDI keyboard can play instrument 1: p4 = MIDI key, p5 = velocity
i 2 0 14 0 0
</CsScore>
</CsoundSynthesizer>
