<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-atonex-hp.csd: atonex: Highpass in Layers
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; FLTK INTERFACE CODE
; LABEL  | WIDTH | HEIGHT | X | Y

; SWITCHES                          ON | OFF | TYPE | WIDTH | HEIGHT | X | Y | OPCODE | INS | STARTTIM | IDUR
gkOnOff   init      1                                      ; On/Off

; VALUE DISPLAY BOXES   LABEL  | WIDTH | HEIGHT | X | Y

; COUNTERS        MIN | MAX | STEP1 | STEP2 | TYPE | WIDTH | HEIGHT | X | Y | OPCODE
gknumlayer init      4                                     ; Number of Layers, 1 to 500
gkskip    init      0                                      ; Initialisation 0-On 1-Off, 0 to 1
; SLIDERS                    MIN | MAX | EXP | TYPE | DISP | WIDTH | HEIGHT | X  | Y
gkfco     init      2000                                   ; Filter Cutoff (Hz.), 20 to 20000
gkgain    init      1                                      ; Output Amplitude Scaling, 0 to 1
; SET INITIAL VALUES OF FLTK VALUATORS
; VALUE | HANDLE

; INSTRUCTIONS AND INFO PANEL
; TEXT BOXES            TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

; END OF FLTK INTERFACE CODE
          instr     1
          if gkOnOff=0 then                                ; IF On/Off SWITCH IS SET TO 'OFF'...
          turnoff                                          ; TURN THIS INSTRUMENT OFF
          endif                                            ; END OF CONDITIONAL BRANCHING
kporttime linseg    0, 0.001, 0.005, 1, 0.005              ; CREATE A VARIABLE FUNCTION THAT RAPIDLY RAMPS UP TO A SET VALUE
kfco      portk     gkfco, kporttime                       ; SMOOTH MOVEMENT OF SLIDER VARIABLE
; OUTPUTS OPCODE FILE           | SPEED | INSKIP | LOOPING (0=OFF 1=ON)
asigL, asigR diskin2   "Seashore.wav", 1, 0, 1             ; GENERATE 2 AUDIO SIGNALS FROM A STEREO SOUND FILE
kSwitch   changed   gkskip, gknumlayer                     ; GENERATE A MOMENTARY '1' PULSE IN OUTPUT 'kSwitch' IF ANY OF THE SCANNED INPUT VARIABLES CHANGE. (OUTPUT 'kSwitch' IS NORMALLY ZERO)
          if kSwitch=1 then                                ; IF I-RATE VARIABLE CHANGE TRIGGER IS '1'...
          reinit    START                                  ; BEGIN A REINITIALISATION PASS FROM LABEL 'START'
          endif
START:
aresL     atonex    asigL, kfco, i(gknumlayer), i(gkskip)  ; FILTER EACH CHANNEL SEPARATELY
aresR     atonex    asigR, kfco, i(gknumlayer), i(gkskip)  ; FILTER EACH CHANNEL SEPARATELY
          rireturn                                         ; RETURN FROM REINITIALISATION PASS TO PERFORMANCE TIME PASSES
          outs      (aresL * gkgain)*5.2, (aresR * gkgain)*5.2 ; SEND FILTER OUTPUT TO THE AUDIO OUTPUTS, RESCALE USING SLIDER VARIABLE gkgain
          endin
</CsInstruments>
<CsScore>
i 1 0 14
</CsScore>
</CsoundSynthesizer>
