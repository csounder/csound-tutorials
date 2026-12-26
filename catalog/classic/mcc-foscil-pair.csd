<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-foscil-pair.csd: foscil and foscili
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; FLTK INTERFACE CODE

; LABEL             | WIDTH | HEIGHT | X | Y

; BUTTONS      ON | OFF | TYPE | WIDTH | HEIGHT | X | Y | OPCODE | INS | STARTTIM | IDUR
gkOnOff   init      1                                     ; On/Off(MIDI)

; BORDERS    ITYPE, IFONT, ISIZE, IWIDTH, IHEIGHT, IX, IY

; VALUE DISPLAY BOXES   LABEL  | WIDTH | HEIGHT | X | Y

; SLIDERS                    MIN   |  MAX  | EXP | TYPE |  DISP | WIDTH | HEIGHT | X  |  Y
gkamp     init      0.2                                   ; Amplitude, 0 to 1
gkcps     init      200                                   ; Base frequency, 20 to 20000
gkndx     init      5                                     ; Index, 0 to 20

; VALUE BOXES         MIN | MAX | STEP | TYPE | WIDTH | HEIGHT | X  | Y
gkcar     init      1                                     ; Carrier frequency, .125 to 8
gkmod     init      1                                     ; Modulator frequency, .125 to 8

; TEXT BOXES          TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

; GENERAL_TEXT_SETTINGS   SIZE | FONT |  ALIGN | RED | GREEN | BLUE

; BUTTON BANKS     TYPE | NUMX | NUMY | WIDTH | HEIGHT | X | Y | OPCODE
gkopcode  init      1

; GENERAL_TEXT_SETTINGS   SIZE | FONT |  ALIGN | RED | GREEN | BLUE

; TEXT BOXES       TYPE | FONT | SIZE | WIDTH | HEIGHT | X |  Y

; SET INITIAL VALUES OF FLTK VALUATORS  VALUE | HANDLE

; INSTRUCTIONS AND INFO PANEL

; TEXT BOXES            TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

; END OF FLTK INTERFACE CODE

gisine    ftgen     0, 0, 64, 10, 1                       ; SINE WAVE FUNCTION TABLE (SIZE:64 FOR NON-INTERPOLATING OPCODES)
gisinei   ftgen     0, 0, 65, 10, 1                       ; SINE WAVE FUNCTION TABLE (SIZE:65 FOR INTERPOLATING OPCODES)

          instr     1                                     ; MIDI INPUT INSTRUMENT
          if p4 == 0 then                                 ; IF FLTK/MIDI SWITCH IS SET TO 'FLTK'...
          turnoff                                         ; TURN THIS INSTRUMENT OFF
          endif                                           ; END OF CONDITIONAL BRANCHING
icps      =         cpsmidinn(p4)                         ; READ CYCLES PER SECOND VALUE FROM MIDI INPUT
iamp      =         p5/127                                ; READ IN A NOTE VELOCITY VALUE FROM THE MIDI INPUT
; P1 | P4 | P5
aoutL, aoutR subinstr  2, icps, iamp                      ; ACTIVATE A SUB-INSTRUMENT
          outs      aoutL*4.3, aoutR*4.3                  ; SEND AUDIO TO SPEAKERS
          endin

          instr     2                                     ; FOSCIL/FOSCILI INSTRUMENT
kactive1  active    1                                     ; SENSE NUMBER OF ACTIVE INSTANCES OF INSTRUMENT 1 (I.E. MIDI ACTIVATED INSTRUMENT)
          if gkOnOff=0&&kactive1=0 then                   ; IF FLTK/MIDI SWITCH IS SET TO 'MIDI' AND NO MIDI NOTES ARE ACTIVE...
          turnoff                                         ; TURN THIS INSTRUMENT
          endif                                           ; END OF CONDITIONAL BRANCHING
          if p4 == 0 then                                 ; IF FLTK/MIDI SWITCH IS SET TO 'FLTK'...
kamp      =         gkamp                                 ; SET kamp TO FLTK SLIDER VALUE gkamp
kcps      =         gkcps                                 ; SET FUNDEMENTAL TO FLTK SLIDER gkcps
kndx      =         gkndx                                 ; SET INDEX TO FLTK SLIDER gkndx
          else                                            ; OTHERWISE...
kcps      =         p4                                    ; SET FUNDEMENTAL TO RECEIVED p4 RECEIVED FROM INSTR 1. I.E. MIDI PITCH
kamp      =         p5 * gkamp                            ; SET AMPLITUDE TO RECEIVED p5 RECEIVED FROM INSTR 1 (I.E. MIDI VELOCITY) MULTIPLIED BY FLTK SLIDER gkamp.
kndx      =         p5 * gkndx                            ; SET INDEX TO FLTK SLIDER gkndx MULTIPLIED BY AMPLITUDE VALUES RECEIVED FROM CALLING INSTRUMENT
          endif                                           ; END OF CONDITIONAL BRANCHING

iporttime =         .05                                   ; PORTAMENTO FUNCTION (WILL BE USED TO SMOOTH PARAMETER MOVED BY FLTK WIDGETS)
kporttime linseg    0, .001, iporttime, 1, iporttime      ; PORTAMENTO FUNCTION (WILL BE USED TO SMOOTH PARAMETER MOVED BY FLTK WIDGETS)

aAntiClick linsegr   0, 0.001, 1, 0.01, 0                 ; ANTI CLICK ENVELOPE

kndx      portk     kndx, kporttime                       ; APPLY SMOOTHING PORTAMENTO TO THE VARIABLE 'kndx'
kcps      portk     kcps, kporttime                       ; APPLY SMOOTHING PORTAMENTO TO THE VARIABLE 'kcps'
kamp      portk     kamp, kporttime                       ; APPLY SMOOTHING PORTAMENTO TO THE VARIABLE 'kamp'
aAntiClick linsegr   0, 0.001, 1, 0.01, 0                 ; ANTI CLICK ENVELOPE

; SELECT THE APPRORIATE FM OPCODE ACCORDING TO THE SETTING OF THE 'TYPE' TICK BOX SELECTER
          if gkopcode==0 then                             ; IF FIRST TICK BOX IS SELECTED...
; FOSCIL
ares      foscil    kamp, kcps, gkcar, gkmod, kndx, gisine ; FM SYNTHESIS USING FOSCIL
          elseif gkopcode==1 then                         ; IF SECOND TICK BOX IS SELECTED...
; FOSCILI
ares      foscili   kamp, kcps, gkcar, gkmod, kndx, gisinei ; FM SYNTHESIS USING FOSCILI
          elseif gkopcode==2 then                         ; IF THIRD TICK BOX IS SELECTED...
; ;FIRST PRINCIPLES
; FM SYNTHESIS FROM FIRST PRINCIPLES
kpeakdeviation =         kcps * kndx                      ; CALCUALATE THE PEAK DEVIATION OF THE MODULATOR FROM THE VALUES GIVEN FOR BASE FREQUENCY AND THE INDEX OF MODULATION
; OUTPUT  OPCODE AMPLITUDE         |     FREQUENCY                  | FUNCTION_TABLE
amod      oscili    kpeakdeviation, kcps * gkmod, gisinei ; DEFINE THE MODULATOR WAVEFORM
ares      oscili    kamp, (kcps * gkcar) + amod, gisinei  ; DEFINE THE CARRIER WAVEFORM (NOTE HOW ITS FREQUENCY IS MODULATED (THROUGH ADDITION) BY THE AUDIO OUTPUT OF THE MODULATOR WAVEFORM)
; PM
; aModPhase phasor kcps * gkmod  ;CREATE A MOVING PHASE VALUE THAT WILL BE USED TO READ CREATE THE MODULATOR
; aModulator tablei aModPhase,gisinei,1,0,1 ;MODULATOR OSCILLATOR IS CREATED. NOTE THAT FEEDBACK SIGNAL IS ADDED TO THE POINTER VARIABLE
; aModulator = aModulator * kndx  ;MODULATOR RESCALED
; aCarrPhase phasor kcps * gkcar  ;CREATE A MOVING PHASE VALUE THAT WILL BE USED TO READ CREATE THE CARRIER
; aCarrPhase = aCarrPhase + aModulator  ;MODULATOR SIGNAL IS ADDED TO CARRIER PHASE VARIABLE
; aCarrier tablei aCarrPhase,gisinei,1,0,1  ;MODULATOR OSCILLATOR IS CREATED. NOTE THAT FEEDBACK SIGNAL IS ADDED TO THE POINTER VARIABLE
; ares = aCarrier*kamp  ;CARRIER AMPLITUDE IS RESCALED
          endif                                           ; END OF CONDITIONAL BRANCHING
          outs      (ares * aAntiClick)*4.3, (ares * aAntiClick)*4.3 ; SEND AUDIO TO OUTPUTS
          endin
</CsInstruments>
<CsScore>
; a MIDI keyboard can play instrument 1: p4 = MIDI key, p5 = velocity
i 2 0 14 0 0
</CsScore>
</CsoundSynthesizer>
