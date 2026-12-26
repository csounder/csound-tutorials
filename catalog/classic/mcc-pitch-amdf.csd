<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-pitch-amdf.csd: Follow the Pitch in Hertz
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; FLTK INTERFACE CODE
; LABEL  WIDTH | HEIGHT | X | Y

; SWITCHES                     ON | OFF | TYPE | WIDTH | HEIGHT | X | Y | OPCODE | INS | STARTTIM | DUR
gkOnOff   init      1                           ; On/Off
gkmeters  init      1                           ; Meters On/Off

; VALUE DISPLAY BOXES   LABEL | WIDTH | HEIGHT | X | Y

; SLIDERS                     MIN   | MAX | EXP | TYPE |  DISP   | WIDTH | HEIGHT | X  | Y
gkInGain  init      1                           ; Input gain, 0 to 2
gkGateThresh init      0.02                     ; Gate threshold, 0 to 0.3
gkmincps  init      100                         ; Minimum Frequency (cps), 20 to 10000
gkmaxcps  init      600                         ; Maximum Frequency (cps), 20 to 10000
gkinitcps init      0                           ; Initial CPS, 0 to 10000
gkrms     init      0                           ; Rms, 0 to 1
gkcps     init      20                          ; Cps, 20 to 10000
; COUNTERS      MIN | MAX | STEP1 | STEP2 | TYPE | WIDTH | HEIGHT | X | Y | OPCODE
gkmedi    init      1                           ; Median CPS, 0 to 111
gkdowns   init      1                           ; Downsamp, 1 to 4
gkexcps   init      0                           ; Analysis frequency, 0 to 1000
gkRMSmedi init      1                           ; Median RMS, 0 to 111

; SET INITIAL VALUES FOR SLIDERS  VALUE | HANDLE

; INSTRUCTIONS AND INFO PANEL                 WIDTH | HEIGHT | X | Y
; TEXT BOXES            TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

; END OF FLTK INTERFACE CODE
giWave    ftgen     0, 0, 1024, 10, 1, 0.2, 0.15, 0.1, 0.2, 0.1, 0.05, 0.02, 0.01 ; A RICH TONE - USED BY THE PITCH TRACKING SYNTHESISER
          instr     1
          if gkOnOff=0 then                     ; IF FLTK ON/OFF SWITCH IS OFF...
          turnoff                               ; ...TURN THIS INSTRUMENT OFF IMMEDIATELY
          endif                                 ; END OF THIS CONDITIONAL BRANCH
aL        diskin2   "fox.wav", 1, 0, 1          ; the live input
aL        =         aL * gkInGain               ; RESCALE AUDIO SIGNAL USING INPUT GAIN CONTROL
; ;;;;;;;;AUDIO GATE
afollow   follow2   aL, .0001, .03              ; CREATE A AMPLITUDE FOLLOWING UNIPOLAR SIGNAL
kfollow   downsamp  afollow                     ; DOWNSAMPLE TO CREATE A K-RATE VERSION OF THE AMPLITUDE FOLLOWING SIGNAL
kgate     =         (kfollow<gkGateThresh?0 : 1)  ; CREATE A GATE SIGNAL (EITHER 1 OR ZERO DEPENDING UPON COMPARISON WITH THE THRESHOLD VALUE
kgateport port      kgate, 0.01                 ; SMOOTH THE OPENING AND CLOSING OF THE GATE TO PREVENT CLICKS
aL        =         aL*kgateport                ; APPLY THE GATING SIGNAL
; CREATE A PITCH TRACKING VARIABLE AND AN AMPLITUDE TRACKING VARIABLE USING THE 'pitchamdf' OPCODE - IMPROVED RESULTS CAN BE ACHIEVED BY FIRST ATTENUATING THE AMPLITUDE OF THE INPUT SIGNAL, YOU WILL NOTICE THAT 'aL' IS FIRST DIVIDED BY 10
kSwitch   changed   gkmincps, gkmaxcps, gkinitcps, gkmedi, gkdowns, gkexcps, gkRMSmedi ; GENERATE A MOMENTARY '1' PULSE IN OUTPUT 'kSwitch' IF ANY OF THE SCANNED INPUT VARIABLES CHANGE. (OUTPUT 'kSwitch' IS NORMALLY ZERO)
          if kSwitch=1 then                     ; IF A CHANGE HAS BEEN DETECTED...
          reinit    UPDATE                      ; BEGIN A REINITIALISATION PASS BEGINNING AT LABEL 'UPDATE'
          endif                                 ; END OF CONDITIONAL BRANCHING
UPDATE:                                         ; LABEL
kcps, krms pitchamdf aL, i(gkmincps), i(gkmaxcps), i(gkinitcps), i(gkmedi), i(gkdowns), i(gkexcps), i(gkRMSmedi) ; TRACK PITCH AND RMS
          rireturn                              ; END OF INITIALISATION PASS
arms      interp    krms*10                     ; RECALIBRATE THE AMPLITUDE FOLLOWING SIGNAL UPWARDS - ALSO INTERPOLATE TO CREATE AN A-RATE SIGNAL TO PREVENT CLICKS AS THE AMPLITUDE FLUCTUATES
asig      poscil    1, kcps, giWave             ; CREATE A SYNTHESIZED TONE THAT MIMICS THE FREQUENCY AND AMPLITUDE ATTRIBUTES OF THE INPUT SIGNAL
ares      gain      asig, krms
          outs      ares, ares                  ; SEND THE SYNTHESIZED TONE TO THE OUTPUTS
; ;;;;;;;UPDATE METERS
          if kgate=0 then                       ; IF GATE IS ON...
krms      =         0                           ; SET RMS TO MINIMUM - THIS IS TO PREVENT ERRATIC METER MOVEMENT WHEN GATE IS ON
kcps      =         20                          ; SET CPS TO MINIMUM - THIS IS TO PREVENT ERRATIC METER MOVEMENT WHEN GATE IS ON
          endif                                 ; END OF CONDITIONAL BRANCHING
          if gkmeters==1 then
ktrigger  metro     ksmps                       ; UPDATE RATE FOR METERS

          endif
          endin
</CsInstruments>
<CsScore>
i 1 0 36  ; INSTRUMENT 1 PLAYS A NOTE FOR 1 HOUR (THIS ALSO KEEPS PERFORMANCE GOING)
</CsScore>
</CsoundSynthesizer>
