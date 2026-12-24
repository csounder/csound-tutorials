<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-flanger-principle.csd: The Flanger from First Principles
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         1
nchnls    =         2
0dbfs     =         1

; FLTK INTERFACE CODE
; LABEL                    | WIDTH | HEIGHT | X | Y

; ON | OFF | TYPE | WIDTH | HEIGHT | X | Y | OPCODE | INS | STARTTIM | DUR
gkOnOff   init      1                                ; Input On/Off

; GENERAL_TEXT_SETTINGS   SIZE | FONT |  ALIGN | RED | GREEN | BLUE

; BUTTON BANKS     TYPE | NUMX | NUMY | WIDTH | HEIGHT | X | Y | OPCODE | INS | STARTTIM | DUR
gkinput   init      0
gkmode    init      0
; GENERAL_TEXT_SETTINGS   SIZE | FONT |  ALIGN | RED | GREEN | BLUE

; TEXT BOXES      TYPE | FONT | SIZE | WIDTH | HEIGHT | X |  Y

; VALUE_DISPLAY_BOXES     WIDTH | HEIGHT | X | Y

; SLIDERS                     MIN      |  MAX | EXP | TYPE |      DISP    | WIDTH | HEIGHT | X | Y
gkdlt     init      .0001                            ; Delay Time (sec), ksmps/sr to 1
gkmix     init      .5                               ; Dry/Wet Mix, 0 to 1
gkfeedamt init      .9                               ; Feedback Amount, -.99 to .99
gkamp     init      .2                               ; Output Amplitude Rescaling, 0 to 1
gkFlaDepth init      .005                            ; Flanger Modulation Depth (sec), 0 to .2
gkFlaRate init      .05                              ; Flanger Modulation Rate (hz.), .001 to 7
gkingain  init      0                                ; Live Input Gain, 0 to 1
; SET_INITIAL_VALUES  VALUE | HANDLE

; INSTRUCTIONS AND INFO PANEL
; TEXT BOXES            TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

; END OF FLTK INTERFACE CODE
gilfoshape ftgen     0, 0, 131072, 19, 0.5, 1, 180, 1 ; U-SHAPE PARABOLA
          instr     1                                ; PLAYS FILE
          if gkOnOff=0 then                          ; SENSE FLTK ON/OFF SWITCH
          turnoff                                    ; TURN THIS INSTRUMENT OFF IMMEDIATELY
          endif
          if gkinput==0 then                         ; IF INPUT '808loop.wav' IS SELECTED...
gasigL, gasigR diskin2   "808loop.wav", 1, 0, 1      ; GENERATE 2 AUDIO SIGNALS FROM A STEREO SOUND FILE (NOTE THE USE OF GLOBAL VARIABLES)
          else                                       ; OTHERWISE
asigL     diskin2   "fox.wav", 1, 0, 1               ; the live input
asigR     =         asigL
gasigL    =         asigL * gkingain                 ; SCALE USING 'Input Gain' SLIDER
gasigR    =         asigR * gkingain                 ; SCALE USING 'Input Gain' SLIDER
          endif                                      ; END OF CONDITIONAL BRANCHING
          endin

          instr     2                                ; FLANGER-DELAY INSTRUMENT
iporttime =         .1                               ; PORTAMENTO TIME
kporttime linseg    0, .001, iporttime, 1, iporttime ; USE OF AN ENVELOPE VALUE THAT QUICKLY RAMPS UP FROM ZERON TO THE REQUIRED VALUE PREVENTS VARIABLES GLIDING TO THEIR REQUIRED VALUES EACH TIME THE INSTRUMENT IS STARTED
kdlt      portk     gkdlt, kporttime                 ; PORTAMENTO IS APPLIED TO THE VARIABLE 'gkdlt'. A NEW VARIABLE 'kdlt' IS CREATED.
adlt      interp    kdlt                             ; A NEW A-RATE VARIABLE 'adlt' IS CREATED BY INTERPOLATING THE K-RATE VARIABLE 'kdlt'
amod      oscili    gkFlaDepth, gkFlaRate, gilfoshape ; OSCILLATOR THAT MAKES USE OF THE POSITIVE DOMAIN ONLY U-SHAPE PARABOLA WITH FUNCTION TABLE NUMBER gilfoshape
adlt      sum       adlt, amod                       ; STATIC DELAY TIME AND MODULATING DELAY TIME ARE SUMMED
; REMEMBER THAT THE LENGTH OF THE DELAY BUFFER DEFINED WILL HAVE TO TAKE ACCOUNT OF THE SUMMED MAXIMUM OF THE STATIC DELAY TIME AND MODULATING DELAY TIME

          if gkmode=0 then
; ;;LEFT CHANNEL DELAY
abufferL  delayr    1.2                              ; CREATE A DELAY BUFFER OF 5 SECONDS DURATION (EQUIVALENT TO THE MAXIMUM DELAY TIME POSSIBLE USING THIS EXAMPLE)
adelsigL  deltap3   adlt                             ; TAP THE DELAY LINE AT gkdlt SECONDS
          delayw    gasigL + (adelsigL * gkfeedamt)  ; WRITE AUDIO SOURCE AND FEEDBACK SIGNAL INTO THE BEGINNING OF THE BUFFER
; ;;RIGHT CHANNEL DELAY
abufferR  delayr    1.2                              ; CREATE A DELAY BUFFER OF 5 SECONDS DURATION (EQUIVALENT TO THE MAXIMUM DELAY TIME POSSIBLE USING THIS EXAMPLE)
adelsigR  deltap3   adlt                             ; TAP THE DELAY LINE AT gkdlt SECONDS
          delayw    gasigR + (adelsigR * gkfeedamt)  ; WRITE AUDIO SOURCE AND FEEDBACK SIGNAL INTO THE BEGINNING OF THE BUFFER
          elseif gkmode=1 then
adelsigL  flanger   gasigL, adlt, gkfeedamt, 1.2
adelsigR  flanger   gasigR, adlt, gkfeedamt, 1.2
          endif
aL        ntrpol    gasigL, adelsigL, gkmix          ; CREATE DRY/WET MIX
aR        ntrpol    gasigR, adelsigR, gkmix          ; CREATE DRY/WET MIX
          outs      aL * gkamp, aR * gkamp           ; CREATE A MIX BETWEEN THE WET AND THE DRY SIGNALS AT THE OUTPUT
          clear     gasigL, gasigR                   ; CLEAR THE GLOBAL AUDIO SEND VARIABLES
          endin
</CsInstruments>
<CsScore>
; INSTR | START | DURATION
i 2 0 -1  ; INSTRUMENT 2 PLAYS A HELD NOTE

i 1 0 14
</CsScore>
</CsoundSynthesizer>
