<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-lpf18-dirty.csd: lpf18: Three Poles and Distortion
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; FLTK INTERFACE CODE
; LABEL   | WIDTH | HEIGHT | X | Y

; SWITCHES                          ON | OFF | TYPE | WIDTH | HEIGHT | X | Y | OPCODE | INS | STARTTIM | IDUR
gkOnOff   init      1                          ; On/Off

; VALUE DISPLAY BOXES   LABEL  | WIDTH | HEIGHT | X | Y

; SLIDERS                    MIN | MAX | EXP | TYPE |  DISP | WIDTH | HEIGHT | X  | Y
gkfco     init      900                        ; Filter Cutoff, 20 to 19000
gkres     init      0.6                        ; Resonance, 0 to 1
gkdist    init      1.5                        ; Distortion, 0 to 11
gkfrq     init      100                        ; Oscillator Frequency, 20 to 20000
gkgain    init      0.5                        ; Output Amplitude Scaling, 0 to 1
; SET INITIAL VALUES OF FLTK VALUATORS  VALUE | HANDLE

; INSTRUCTIONS AND INFO PANEL
; TEXT BOXES            TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

; END OF FLTK INTERFACE CODE
gisine    ftgen     0, 0, 131072, 10, 1        ; SINE WAVE FUNCTION TABLE
          instr     1
          if gkOnOff=0 then                    ; IF On/Off SWITCH IS SET TO 'OFF'...
          turnoff                              ; TURN THIS INSTRUMENT OFF
          endif                                ; END OF CONDITIONAL BRANCHING
kporttime linseg    0, 0.001, 0.005, 1, 0.005  ; CREATE A VARIABLE FUNCTION THAT RAPIDLY RAMPS UP TO A SET VALUE
kfrq      portk     gkfrq, kporttime           ; SMOOTH MOVEMENT OF SLIDER VARIABLE
kfco      portk     gkfco, kporttime           ; SMOOTH MOVEMENT OF SLIDER VARIABLE
asig      vco       1, kfrq, 1, 0, gisine      ; GENERATE A TRIANGLE WAVE AUDIO SIGNAL (NOTE THAT lpf18 EXPECTS A SIGNAL WITHIN THE RANGE -1 TO 1)
ares      lpf18     asig, kfco, gkres, gkdist
          outs      ares  * gkgain, ares * gkgain ; FILTER OUTPUT IS SENT TO THE AUDIO OUTPUTS AND RESCALED USING gkgain SLIDER VARIABLE
          endin
</CsInstruments>
<CsScore>
i 1 0 14
</CsScore>
</CsoundSynthesizer>
