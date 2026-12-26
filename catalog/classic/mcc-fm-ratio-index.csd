<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-fm-ratio-index.csd: FM with Ratio and Index
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; FLTK INTERFACE CODE
; LABEL                           | WIDTH | HEIGHT | X | Y

; SWITCHES                                      ON | OFF | TYPE | WIDTH | HEIGHT | X | Y | OPCODE | INS | STARTTIM | DUR
gkOnOff   init      1                                           ; On/Off

; VALUE DISPLAY BOXES    WIDTH | HEIGHT | X |  Y

; SLIDERS                   MIN  |  MAX | EXP | TYPE |   DISP     | WIDTH | HEIGHT | X | Y
gkbasefreq init      100                                        ; Base frequency, 20 to 20000
; XY PANELS          MINX | MAXX | MINY | MAXY | EXPX | EXPY |   DISPX   | DISPY  | WIDTH | HEIGHT | X | Y
gkindex   init      3
; SLIDERS                   MIN  |   MAX | EXP | TYPE |   DISP     | WIDTH | HEIGHT | X | Y
gkCarAmp  init      0.2                                         ; Carrier amplitude, 0 to 1
; BORDERS    ITYPE, IFONT, ISIZE, IWIDTH, IHEIGHT, IX, IY

; TEXT BOXES         MIN | MAX | STEP | TYPE | WIDTH | HEIGHT | X  | Y
gkCarRatio init      1                                          ; Carrier frequency, .125 to 8
gkModRatio init      1                                          ; Modulator frequency, .125 to 8
gkPeakDev init      0                                           ; Peak deviation, 0 to 10000
; TEXT BOXES          TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

; INSTRUCTIONS AND INFO PANEL
; TEXT BOXES            TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

; END OF FLTK INTERFACE CODE
gisine    ftgen     0, 0, 65536, 10, 1                          ; FUNCTION TABLE THAT STORES A SINGLE CYCLE OF A SINE WAVE
          instr     1
          if gkOnOff=0 then                                     ; IF On/Off SWITCH IS SET TO 'OFF'...
          turnoff                                               ; TURN THIS INSTRUMENT OFF
          endif                                                 ; END OF CONDITIONAL BRANCHING
kporttime linseg    0, 0.001, 0.01                              ; CREATE A RAMPING UP FUNCTION TO REPRESENT PORTAMENTO TIME
kindex    portk     gkindex, kporttime                          ; APPLY PORTAMENTO SMOOTHING
kbasefreq portk     gkbasefreq, kporttime                       ; APPLY PORTAMENTO SMOOTHING
kCarAmp   portk     gkCarAmp, kporttime                         ; APPLY PORTAMENTO SMOOTHING
kpeakdeviation =         kbasefreq * kindex                     ; CALCUALATE THE PEAK DEVIATION OF THE MODULATOR FROM THE VALUES GIVEN FOR BASE FREQUENCY AND THE INDEX OF MODULATION
; OUTPUT  OPCODE AMPLITUDE         |     FREQUENCY                         | FUNCTION_TABLE
aModulator oscili    kpeakdeviation, kbasefreq * gkModRatio, gisine ; DEFINE THE MODULATOR WAVEFORM
aCarrier  oscili    kCarAmp, (kbasefreq * gkCarRatio) + aModulator, gisine ; DEFINE THE CARRIER WAVEFORM (NOTE HOW ITS FREQUENCY IS MODULATED (THROUGH ADDITION) BY THE AUDIO OUTPUT OF THE MODULATOR WAVEFORM)
          outs      aCarrier*4.3, aCarrier*4.3                  ; SEND THE AUDIO OUTPUT OF THE CARRIER WAVEFORM *ONLY* TO THE OUTPUTS
ktrig     metro     4                                           ; CREATE A REPEATING TRIGGER SIGNAL
          if ktrig==1 then
ktrig     changed   gkbasefreq
          endif
          endin
</CsInstruments>
<CsScore>
i 1 0 14
</CsScore>
</CsoundSynthesizer>
