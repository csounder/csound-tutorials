<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-rbj-filters.csd: rbjeq: Six Filters from One Recipe
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; FLTK INTERFACE CODE
; LABEL   | WIDTH | HEIGHT | X | Y

; VALUE DISPLAY BOXES   LABEL  | WIDTH | HEIGHT | X | Y

; COUNTERS           MIN | MAX | STEP1 | STEP2 | TYPE | WIDTH | HEIGHT | X |  Y  | OPCODE
gkskip    init      0                                     ; Initialisation 0-On 1-Off, 0 to 1
; SLIDERS                   MIN | MAX | EXP | TYPE |    DISP | WIDTH | HEIGHT | X | Y
gkSawFrq  init      200                                   ; Sawtooth Frequency, 20 to 5000
gkfco     init      1200                                  ; Cutoff Frequency, 20 to 20000
gklvl     init      1                                     ; Gain, 0.001 to 16
gkQ       init      .1                                    ; Q, .0001 to 0.1
gkS       init      1                                     ; Slope, 0 to 1
gkamp     init      0.4                                   ; Output Gain, 0 to 1
; GENERAL_TEXT_SETTINGS   SIZE | FONT |  ALIGN | RED | GREEN | BLUE

; BUTTON BANKS    TYPE | NUMX | NUMY | WIDTH | HEIGHT | X | Y | OPCODE | INS | STARTTIM | DUR
gkmode    init      0
gkOnOff   init      2
; GENERAL_TEXT_SETTINGS   SIZE | FONT |  ALIGN | RED | GREEN | BLUE

; TEXT BOXES      TYPE | FONT | SIZE | WIDTH | HEIGHT | X |  Y

; SET INITIAL VALUES OF FLTK VALUATORS
; VALUE | HANDLE

; INSTRUCTIONS AND INFO PANEL
; TEXT BOXES            TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

; END OF FLTK INTERFACE CODE
          instr     1
          if gkOnOff=0 then                               ; IF On/Off SWITCH IS SET TO 'OFF'...
          turnoff                                         ; TURN THIS INSTRUMENT OFF
          endif                                           ; END OF CONDITIONAL BRANCHING
kporttime linseg    0, 0.001, 0.005, 1, 0.005             ; CREATE A VARIABLE FUNCTION THAT RAPIDLY RAMPS UP TO A SET VALUE
kfco      portk     gkfco, kporttime                      ; SMOOTH MOVEMENT OF SLIDER VARIABLE
kSawFrq   portk     gkSawFrq, kporttime                   ; SMOOTH MOVEMENT OF SLIDER VARIABLE
          if gkOnOff==1 then                              ; IF ON/OFF RADIO SELECTER IS 'SOUND FILE' ...
gasigL, gasigR diskin2   "Seashore.wav", 1, 0, 1          ; GENERATE 2 AUDIO SIGNALS FROM A STEREO SOUND FILE (NOTE THE USE OF GLOBAL VARIABLES)
          elseif gkOnOff==2 then                          ; IF ON/OFF RADIO SELECTER IS 'SAWTOOTH' ...
gasigL    vco2      1, kSawFrq                            ; SAWTOOTH WAVE
gasigR    =         gasigL                                ; SET RIGHT CHANNEL THE SAME AS LEFT CHANNEL
          endif                                           ; END OF CONDITIONAL BRANCHING
kSwitch   changed   gkmode, gkskip                        ; GENERATE A MOMENTARY '1' PULSE IN OUTPUT 'kSwitch' IF ANY OF THE SCANNED INPUT VARIABLES CHANGE. (OUTPUT 'kSwitch' IS NORMALLY ZERO)
          if kSwitch=1 then                               ; IF I-RATE VARIABLE CHANGE TRIGGER IS '1'...
          reinit    START                                 ; BEGIN A REINITIALISATION PASS FROM LABEL 'START'
          endif
START:
imode     init      (i(gkmode) * 2) + i(gkskip)           ; MODE PARAMETER IS A SUM OF 'FILTER MODE' TIMES 2, AND INITIALISATION SKIP VALUE
; MODE VALUES ARE: 0=RESONANT LOWPASS
; 2=RESONANT HIGHPASS
; 4=BANDPASS
; 6=BAND-REJECT
; 8=PEAKING EQ
; 10=LOW SHELF EQ
; 12=HIGH SHELF EQ
          denorm    gasigL, gasigR                        ; ADD A SMALL AMOUNT OF NOISE TO AUDIO SIGNALS TO PREVENT SLOW DOWNS (ON INTEL PROCESSORS) IF ORIGINAL AUDIO SIGNAL IS SILENT
aresL     rbjeq     gasigL, kfco, gklvl, gkfco*gkQ, gkS, imode ; APPLY rbjeq TO BOTH CHANNELS OF AUDIO SIGNAL
aresR     rbjeq     gasigR, kfco, gklvl, gkfco*gkQ, gkS, imode ; APPLY rbjeq TO BOTH CHANNELS OF AUDIO SIGNAL
          rireturn                                        ; RETURN FROM REINITIALISATION PASS TO PERFORMANCE TIME PASSES
          outs      (aresL*gkamp)*.15, (aresR*gkamp)*.15  ; SEND FILTER OUTPUT TO THE AUDIO OUTPUTS AND MULTIPLY BY OUTPUT GAIN FLTK SLIDER VARIABLE
          endin
</CsInstruments>
<CsScore>
i 1 0 10
</CsScore>
</CsoundSynthesizer>
