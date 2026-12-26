<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-pitch-follow.csd: The Computer Follows the Pitch
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         16
nchnls    =         2
0dbfs     =         1

; FLTK INTERFACE CODE
; LABEL  WIDTH | HEIGHT | X | Y

; SWITCHES                     ON | OFF | TYPE | WIDTH | HEIGHT | X | Y | OPCODE | INS | STARTTIM | DUR
gkOnOff   init      1                   ; On/Off
gkskip    init      0                   ; Skip Initialisation
gkmeters  init      0                   ; Meters On/Off

; VALUE DISPLAY BOXES   LABEL | WIDTH | HEIGHT | X | Y

; SLIDERS                     MIN   | MAX | EXP | TYPE |  DISP   | WIDTH | HEIGHT | X  | Y
gkupdte   init      .02                 ; Update Period (seconds), .001 to .1
gklo      init      4                   ; Lower Pitch Detection Limit (oct), 4 to 14
gkhi      init      9                   ; Upper Pitch Detection Limit (oct), 4 to 14
gkdbthresh init      -10                ; Threshold of Detection (db), -90 to 20
gkstrt    init      7                   ; Starting Pitch of Tracker (oct), 4 to 14
gkq       init      10                  ; Q of Filters, 0 to 50
gkrolloff init      .75                 ; Rolloff, .001 to .99
gk_       init      4                   ; Octave output, 4 to 12
; COUNTERS       MIN | MAX | STEP1 | STEP2 | TYPE | WIDTH | HEIGHT | X | Y | OPCODE
gkfrqs    init      120                 ; Octave divisions, 1 to 120
gkconf    init      10                  ; Conformations, 1 to 100
gkocts    init      6                   ; Octave decimations, 1 to 100
gknptls   init      5                   ; No of harmonics, 1 to 50
; SET INITIAL VALUES FOR SLIDERS  VALUE | HANDLE

; INSTRUCTIONS AND INFO PANEL                 WIDTH | HEIGHT | X | Y

; TEXT BOXES            TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

; END OF FLTK INTERFACE CODE
          instr     1
          if gkOnOff==0 then
          turnoff                       ; TURN THIS INSTRUMENT OFF IMMEDIATELY
          endif
asig      diskin2   "fox.wav", 1, 0, 1  ; the live input
kSwitch   changed   gkupdte, gklo, gkhi, gkdbthresh, gkfrqs, gkconf, gkstrt, gkocts, gkq, gknptls, gkrolloff ; GENERATE A MOMENTARY '1' PULSE IN OUTPUT 'kSwitch' IF ANY OF THE SCANNED INPUT VARIABLES CHANGE. (OUTPUT 'kSwitch' IS NORMALLY ZERO)
          if kSwitch==1 then
          reinit    UPDATE
          endif
UPDATE:
; CREATE A PITCH TRACKING VARIABLE AND AN AMPLITUDE TRACKING VARIABLE USING THE 'pitch' OPCODE - IMPROVED RESULTS CAN BE ACHIEVED BY FIRST ATTENUATING THE AMPLITUDE OF THE INPUT SIGNAL, YOU WILL NOTICE THAT 'aL' IS FIRST DIVIDED BY 10
koct, kamp pitch     asig/50, i(gkupdte), i(gklo), i(gkhi), i(gkdbthresh), i(gkfrqs), i(gkconf), i(gkstrt), i(gkocts), \
                      i(gkq), i(gknptls), i(gkrolloff), i(gkskip)
          rireturn
kamp      port      kamp, 0.01          ; SMOOTH OUT DISCONTINUITIES IN THE AMPLITUDE PARAMETER STREAM
aamp      interp    kamp/500            ; RECALIBRATE THE AMPLITUDE FOLLOWING SIGNAL - ALSO INTERPOLATE TO CREATE AN A-RATE SIGNAL TO PREVENT CLICKS AS THE AMPLITUDE FLUCTUATES
asig      oscili    aamp, cpsoct(koct), 1 ; CREATE A SYNTHESIZED TONE THAT MIMICS THE FREQUENCY AND AMPLITUDE ATTRIBUTES OF THE INPUT SIGNAL
          outall    asig                ; SEND THE SYNTHESIZED TONE TO THE OUTPUT
; METERS
          if gkmeters==1 then
kmetro    metro     ksmps
          if kmetro==1 then
          endif
          endif
          endin
</CsInstruments>
<CsScore>
f 1 0 1024 10 1 0.2 0.15 0.1 0.2 0.1 0.05 0.02 0.01  ; A RICH TONE - USED BY THE PITCH TRACKING SYNTHESIZER

i 1 0 14
</CsScore>
</CsoundSynthesizer>
