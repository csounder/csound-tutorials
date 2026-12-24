<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-pitch-pll.csd: A Phase-Locked Loop Follows
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         16
nchnls    =         2
0dbfs     =         1

; FLTK INTERFACE CODE
; LABEL  WIDTH | HEIGHT | X | Y

; SWITCHES                     ON | OFF | TYPE | WIDTH | HEIGHT | X | Y | OPCODE | INS | STARTTIM | DUR
gkOnOff   init      1                        ; On/Off

; VALUE DISPLAY BOXES  LABEL | WIDTH | HEIGHT | X | Y

; SLIDERS                     MIN   | MAX | EXP | TYPE |  DISP   | WIDTH | HEIGHT | X  | Y
gkInGain  init      1                        ; Input Gain, 0 to 5
gkGateThresh init      -20                   ; Gate Threshold, -90 to 0
gkd       init      0.1                      ; Feedback, 0 to 1
gkloopf   init      20                       ; LPF CF: Freq. Range, 20 to 20000
gkloopq   init      1/3                      ; LPF Q: Rise Time of FO, 0.001 to 1
gklf      init      20                       ; Lowest Frequency, 20 to 5000
gkhf      init      1500                     ; Highest Frequency, 20 to 5000
gkthresh  init      0.001                    ; Threshold, 0.0001 to 0.1

; SET INITIAL VALUES FOR SLIDERS  VALUE | HANDLE

; SWITCHES                     ON | OFF | TYPE | WIDTH | HEIGHT | X | Y | OPCODE | INS | STARTTIM | DUR
gkmeters  init      1                        ; Meter On/Off
; VALUE DISPLAY BOXES   LABEL | WIDTH | HEIGHT | X | Y

; SLIDERS                  MIN   | MAX | EXP | TYPE |  DISP   | WIDTH | HEIGHT | X  | Y
gkcps     init      20                       ; CPS, 20 to 10000
gklocks   init      0                        ; Lock, 0 to 1

; SET INITIAL VALUES FOR SLIDERS  VALUE | HANDLE

; INSTRUCTIONS AND INFO PANEL                     WIDTH | HEIGHT | X | Y
; TEXT BOXES            TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

; END OF FLTK INTERFACE CODE
giWave    ftgen     0, 0, 1024, 10, 1, 0.2, 0.15, 0.1, 0.2, 0.1, 0.05, 0.02, .01 ; A RICH TONE - USED BY THE PITCH TRACKING SYNTHESIZER

          instr     1
          if gkOnOff=0 then                  ; IF FLTK ON/OFF SWITCH IS OFF...
          turnoff                            ; ...TURN THIS INSTRUMENT OFF IMMEDIATELY
          endif                              ; END OF THIS CONDITIONAL BRANCH
aL        diskin2   "fox.wav", 1, 0, 1       ; the live input
krms      rms       aL                       ; CREATE AN RMS READINGS OF AUDIO SIGNAL
kgate     =         (krms<gkGateThresh?0 : 1)  ; IF RMS READING DROPS BELOW GATE THRESHOLD, GATE FLIPS TO ZERO, OTHERWISE IT IS '1'
agate     interp    kgate
aL        =         aL*agate                 ; APPLY GATE TO THE AUDIO SIGNAL
acps, alock plltrack  aL, gkd, gkloopf, gkloopq, gklf, gkhf, gkthresh
klock     downsamp  alock                    ; DOWNSAMPLE A-RATE TO K-RATE
aEnv      linsegr   0, 0.05, 1, 0.05, 0
aFollow   follow2   aL, 0.05, 0.05
asig      poscil    agate*aFollow*aEnv, acps, giWave ; CREATE AN AUDIO OSCILLATOR (TRIANGLE WAVE) USING SCANNED PITCH AND AMPLITUDE
          outall    asig*2.3                 ; SEND AUDIO TO OUTPUT
          if gkmeters==1 then                ; IF DISPLAY METERS BUTTON IS ACTIVE...
kmetro    metro     10                       ; METERS UPDATE TRIGGER - 10 TIMES A SECOND
kcps      downsamp  acps                     ; DOWNSAMPLE A-RATE TO K-RATE

          endif                              ; END OF CONDITIONAL BRANCH
          endin
</CsInstruments>
<CsScore>
i 1 0 14
</CsScore>
</CsoundSynthesizer>
