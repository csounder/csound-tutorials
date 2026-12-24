<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-fm-simplest.csd: FM in Its Simplest Form
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         16
nchnls    =         2
0dbfs     =         1

; FLTK INTERFACE CODE
; LABEL                           | WIDTH | HEIGHT | X | Y

; SWITCHES                                      ON | OFF | TYPE | WIDTH | HEIGHT | X | Y | OPCODE | INS | STARTTIM | DUR
gkOnOff   init      1                            ; On/Off

; VALUE DISPLAY BOXES     WIDTH | HEIGHT | X |  Y

; MIN  |  MAX  | EXP | TYPE |   DISP   | WIDTH | HEIGHT | X | Y
gkModAmp  init      1000                         ; Modulator Amplitude, 0 to 1
gkCarrAmp init      .854                         ; Carrier Amplitude, 0 to 1
; MIN | MAX | STEP | TYPE | WIDTH | HEIGHT | X  | Y
gkModFreq init      200                          ; Modulator Frequency, 0 to 20000
gkCarrFreq init      200                         ; Carrier Frequency, 0 to 20000

; INSTRUCTIONS AND INFO PANEL

; TEXT BOXES            TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

; END OF FLTK INTERFACE CODE
gisine    ftgen     0, 0, 65536, 10, 1           ; A SINE WAVE (INTERPOLATING OSCILLATOR OPCODES ARE USED THEREFORE A SMALL TABLE SIZE (+1) CAN BE USED)
          instr     1
          if gkOnOff=0 then                      ; IF On/Off SWITCH IS SET TO 'OFF'...
          turnoff                                ; TURN THIS INSTRUMENT OFF
          endif                                  ; END OF CONDITIONAL BRANCHING
kporttime linseg    0, 0.001, 0.005, 1, 0.005    ; CREATE A VARIABLE FUNCTION THAT RAPIDLY RAMPS UP TO A SET VALUE
kModAmp   portk     gkModAmp, kporttime          ; SMOOTH SLIDER VARIABLE
aModAmp   interp    kModAmp                      ; INTERPOLATE AND CREATE AN AUDIO RATE VERSION OF K-RATE VARIABLE
; OUTPUT  OPCODE AMPLITUDE   |   FREQUENCY               | FUNCTION_TABLE
aModulator oscili    aModAmp, gkModFreq, gisine  ; DEFINE THE MODULATOR WAVEFORM
aCarrier  oscili    gkCarrAmp, gkCarrFreq+aModulator, gisine ; DEFINE THE CARRIER WAVEFORM (NOTE HOW ITS FREQUENCY IS MODULATED (THROUGH ADDITION) BY THE AUDIO OUTPUT OF THE MODULATOR WAVEFORM)
          outs      aCarrier, aCarrier           ; SEND THE AUDIO OUTPUT OF THE CARRIER WAVEFORM *ONLY* TO THE OUTPUTS
          endin
</CsInstruments>
<CsScore>
i 1 0 14
</CsScore>
</CsoundSynthesizer>
