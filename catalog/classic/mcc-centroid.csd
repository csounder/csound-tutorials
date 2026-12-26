<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-centroid.csd: How Bright Is It?
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; FLTK INTERFACE CODE
; LABEL      | WIDTH | HEIGHT | X | Y

; SWITCHES                              ON | OFF | TYPE | WIDTH | HEIGHT | X | Y | OPCODE | INS | STARTTIM | DUR
gkOnOff   init      1                                  ; On/Off
gkmeters  init      1                                  ; Meters On/Off

; VALUE DISPLAY BOXES  LABEL | WIDTH | HEIGHT | X | Y

; SLIDERS        MIN   | MAX | EXP | TYPE |     DISP      | WIDTH | HEIGHT | X  | Y
gkGateThresh init      0.02                            ; Gate threshold, 0.001 to 0.1
gkInGain  init      1                                  ; Input gain, 0 to 3
gkSmooth  init      0.05                               ; Smoothing, 0 to 0.5
gkcent    init      50                                 ; Center output, 50 to 1000
gkOutGain init      0.7                                ; Output gain, 0 to 1
; SET INITIAL VALUES FOR VALUATORS VALUE | HANDLE

; INSTRUCTIONS AND INFO PANEL                 WIDTH | HEIGHT | X | Y
; TEXT BOXES            TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

; END OF FLTK INTERFACE CODE
giWave    ftgen     0, 0, 1024, 10, 1, 0.2, 0.15, 0.1, 0.2, 0.1, 0.05, 0.02, .01 ; A RICH TONE - USED BY THE PITCH TRACKING SYNTHESIZER
          instr     1                                  ;
          if gkOnOff=0 then                            ; IF On/Off SWITCH IS SET TO 'Off'
          turnoff                                      ; TURN THIS INSTRUMENT
          endif                                        ; END OF CONDITIONAL BRANCHING
asig      diskin2   "fox.wav", 1, 0, 1                 ; the live input
krms      rms       asig
kgate     init      1
kgate     =         krms<gkGateThresh ? 0 : 1
agate     interp    kgate
asig      =         asig * agate
fsig      pvsanal   asig*gkInGain, 1024, 256, 1024, 1  ; ANALYSE THE AUDIO SIGNAL. OUTPUT AN F-SIGNAL.
kcent     pvscent   fsig                               ; ANALYSE THE FSIG
kporttime linseg    0, 0.001, 1
kcent     portk     kcent, kporttime*gkSmooth
; METERS
          if gkmeters==1 then
kmetro    metro     16
          if kmetro==1 then
          endif
          endif
aFollow   follow2   asig, 0.05, 0.05
aout      poscil    aFollow, kcent, giWave
          outall    (aout * gkOutGain)*3.3             ; SEND THE RESCALED, RESYNTHESIZED SIGNAL TO THE AUDIO OUTPUTS
          endin
</CsInstruments>
<CsScore>
i 1 0 14
</CsScore>
</CsoundSynthesizer>
