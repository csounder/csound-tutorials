<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-tx81z-models.csd: The Yamaha TX81Z Models
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; FLTK INTERFACE CODE
; LABEL                  | WIDTH | HEIGHT | X | Y

; VALUE DISPLAY BOXES   LABEL  | WIDTH | HEIGHT | X | Y

; SLIDERS                    MIN   |  MAX  | EXP | TYPE |    DISP    | WIDTH | HEIGHT | X  |  Y
gkamp     init      0.5                            ; Amplitude (CC#7), 0 to 1
gkc1      init      1                              ; Control 1 (CC#3), 0 to 99
gkc2      init      1                              ; Control 2 (CC#4), 0 to 99
gkvdepth  init      0.2                            ; Vibrato Depth (CC#1), 0.0001 to 1
gkvrate   init      0                              ; Vibrato Rate (CC#2), 0 to 10
; GENERAL_TEXT_SETTINGS   SIZE | FONT |  ALIGN | RED | GREEN | BLUE

; BUTTON BANKS     TYPE | NUMX | NUMY | WIDTH | HEIGHT | X | Y | OPCODE
gkpreset  init      0
; GENERAL_TEXT_SETTINGS   SIZE | FONT |  ALIGN | RED | GREEN | BLUE

; TEXT BOXES       TYPE | FONT | SIZE | WIDTH | HEIGHT | X |  Y

; SET INITIAL VALUES OF FLTK VALUATORS  VALUE | HANDLE

; INSTRUCTIONS AND INFO PANEL

; TEXT BOXES            TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

; END OF FLTK INTERFACE CODE
gisine    ftgen     0, 0, 1024, 10, 1
gitwopeaks ftgen     0, 0, 1024, 1, "twopeaks.aiff", 0, 0, 0
gifwavblnk ftgen     0, 0, 1024, 1, "fwavblnk.aiff", 0, 0, 0
          instr     1                              ; TX81Z INSTRUMENT
ioct      =         octmidinn(p4)
; PITCH BEND INFORMATION IS READ
iSemitoneBendRange =         2                     ; PITCH BEND RANGE IN SEMITONES (WILL BE DEFINED FURTHER LATER) - SUGGESTION - THIS COULD BE CONTROLLED BY AN FLTK COUNTER
imin      =         0                              ; EQUILIBRIUM POSITION
imax      =         iSemitoneBendRange * .0833333  ; MAX PITCH DISPLACEMENT (IN oct FORMAT)
kbend     init      0                              ; PITCH BEND VARIABLE (IN oct FORMAT)
kfreq     =         cpsoct(ioct+ kbend)
iporttime =         0.1                            ; PORTAMENTO TIME
kporttime linseg    0, 0.001, iporttime, 1, iporttime ; PORTAMENTO TIME RISES UP QUICKLY TO DESIRED VALUE
kc1       portk     gkc1, kporttime                ; PORTAMENTO IS APPLIED TO CONTROL VARIABLES
kc2       portk     gkc2, kporttime                ; PORTAMENTO IS APPLIED TO CONTROL VARIABLES
ikvel     =         0+p5*(1-(0))/127               ; KEY VELOCITY IS READ
kamp      portk     gkamp * ikvel, kporttime       ; AMPLITUDE IS DERIVED FROM ON-SCREEN AMPLITUDE CONTROL AND KEY VELOCITY / PORTAMENTO IS APPLIED
; SELECT THE APPRORIATE FM OPCODE ACCORDING TO THE SETTING OF THE 'TYPE' TICK BOX SELECTER
          if gkpreset==0 then
; HAMMOND B3 ORGAN
; OUTPUT OPCODE AMPLITUDE | FREQUENCY | CONTROL_1 | CONTROL_2 | VIBRATO_DEPTH | VIBRATO_RATE | F.TABLE_1 | F.TABLE_2 | F.TABLE_3 | F.TABLE_4 | VIBRATO_F.TABLE
ares      fmb3      kamp, kfreq, kc1, kc2, gkvdepth, gkvrate, gisine, gisine, gisine, gisine, gisine
          elseif gkpreset==1 then
; TUBULAR BELL
; OUTPUT OPCODE AMPLITUDE | FREQUENCY | CONTROL_1 | CONTROL_2 | VIBRATO_DEPTH | VIBRATO_RATE | F.TABLE_1 | F.TABLE_2 | F.TABLE_3 | F.TABLE_4 | VIBRATO_F.TABLE
ares      fmbell    kamp, kfreq, kc1, kc2, gkvdepth, gkvrate, gisine, gisine, gisine, gisine, gisine
          elseif gkpreset==2 then
; HEAVY METAL
; OUTPUT OPCODE AMPLITUDE | FREQUENCY | CONTROL_1 | CONTROL_2 | VIBRATO_DEPTH | VIBRATO_RATE | F.TABLE_1 | F.TABLE_2 | F.TABLE_3 | F.TABLE_4 | VIBRATO_F.TABLE
ares      fmmetal   kamp, kfreq, kc1, kc2, gkvdepth, gkvrate, gisine, gitwopeaks, gitwopeaks, gisine, gisine
          elseif gkpreset==3 then
; PERCUSSIVE FLUTE
; OUTPUT OPCODE  AMPLITUDE | FREQUENCY | CONTROL_1 | CONTROL_2 | VIBRATO_DEPTH | VIBRATO_RATE | F.TABLE_1 | F.TABLE_2 | F.TABLE_3 | F.TABLE_4 | VIBRATO_F.TABLE
ares      fmpercfl  kamp, kfreq, kc1, kc2, gkvdepth, gkvrate, gisine, gisine, gisine, gisine, gisine
          elseif gkpreset==4 then
; RHODES ELECTRIC PIANO
; OUTPUT OPCODE  AMPLITUDE | FREQUENCY | CONTROL_1 | CONTROL_2 | VIBRATO_DEPTH | VIBRATO_RATE | F.TABLE_1 | F.TABLE_2 | F.TABLE_3 | F.TABLE_4 | VIBRATO_F.TABLE
ares      fmrhode   kamp, kfreq, kc1, kc2, gkvdepth, gkvrate, gisine, gisine, gisine, gifwavblnk, gisine
          elseif gkpreset==5 then
; VOICE
; OUTPUT OPCODE AMPLITUDE | FREQUENCY | CONTROL_1 | CONTROL_2 | VIBRATO_DEPTH | VIBRATO_RATE | F.TABLE_1 | F.TABLE_2 | F.TABLE_3 | F.TABLE_4 | VIBRATO_F.TABLE
ares      fmvoice   kamp, kfreq, kc1, kc2, gkvdepth, gkvrate, gisine, gisine, gisine, gisine, gisine
          elseif gkpreset==6 then
; WURLITZER ELECTRIC PIANO
; OUTPUT OPCODE  AMPLITUDE | FREQUENCY | CONTROL_1 | CONTROL_2 | VIBRATO_DEPTH | VIBRATO_RATE | F.TABLE_1 | F.TABLE_2 | F.TABLE_3 | F.TABLE_4  | VIBRATO_F.TABLE
ares      fmwurlie  kamp, kfreq, kc1, kc2, gkvdepth, gkvrate, gisine, gisine, gisine, gifwavblnk, gisine
          endif
aenv      linsegr   0, 0.0001, 1, 3600, 1, 0.1, 0  ; A SIMPLE MIDI RESPONSIVE ENVELOPE TO PREVENT CLICKS AT THE START AND END OF NOTES
          outs      (ares * aenv)*3.3, (ares * aenv)*3.3 ; SEND AUDIO TO OUTPUTS - MULTIPLY BY AMPLITUDE ENVELOPE
          endin

          instr     2                              ; SCAN MIDI CONTROLLERS AND UPDATE FLTK ON-SCREEN SLIDER. THIS IMPLEMENTS DUAL FLTK AND MIDI CAPABILITY
; OUTPUT   OPCODE  CHANNEL | CC.NUMBER |  MIN  | MAX
kvdepth   init      0.0001                         ; controller 1, 0.0001 to 1
kvrate    init      5                              ; controller 2, 0 to 10
kc1       init      49.5                           ; controller 3, 0 to 99
kc2       init      49.5                           ; controller 4, 0 to 99
kamp      init      0.8                            ; controller 7, 0 to 1
ktrig1    changed   kvdepth                        ; IF THE VARIABLE CHANGES FROM ITS PREVIOUS VALUE
ktrig2    changed   kvrate                         ; IF THE VARIABLE CHANGES FROM ITS PREVIOUS VALUE
ktrig3    changed   kc1                            ; IF THE VARIABLE CHANGES FROM ITS PREVIOUS VALUE
ktrig4    changed   kc2                            ; IF THE VARIABLE CHANGES FROM ITS PREVIOUS VALUE
ktrig7    changed   kamp                           ; IF THE VARIABLE CHANGES FROM ITS PREVIOUS VALUE
; I.E. IF THE MIDI SLIDER IS MOVED THEN THE VARIABLE ktrig WILL ASSUME THE VALUE '1', OTHERWISE IT WILL BE ZERO.
; OPCODE      |   TRIGGER |  VALUE  | HANDLE

          endin
</CsInstruments>
<CsScore>
i 2 0 14  ; i2 IMPLEMENTS DUAL FLTK AND MIDI CAPABILITIES AND ALSO KEEPS PERFORMANCE GOING FOR 1 HOUR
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
