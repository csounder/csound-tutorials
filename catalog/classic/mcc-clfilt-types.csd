<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-clfilt-types.csd: clfilt: Four Filter Designs
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; FLTK INTERFACE CODE
; LABEL   | WIDTH | HEIGHT | X | Y

; ////SOUND GENERATOR SECTION////
; BORDERS    TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y
; SWITCHES                          ON | OFF | TYPE | WIDTH | HEIGHT | X | Y | OPCODE | INS | STARTTIM | IDUR
gkOnOff   init      1                                           ; On/Off
; GENERAL_TEXT_SETTINGS   SIZE | FONT |  ALIGN | RED | GREEN | BLUE
; BUTTON BANKS    TYPE | NUMX | NUMY | WIDTH | HEIGHT | X | Y | OPCODE | INS | STARTTIM | DUR
gkinput   init      0
; GENERAL_TEXT_SETTINGS   SIZE | FONT |  ALIGN | RED | GREEN | BLUE
; VALUE DISPLAY BOXES   LABEL  | WIDTH | HEIGHT | X | Y
; SLIDERS                   MIN | MAX | EXP | TYPE |     DISP   | WIDTH | HEIGHT | X   | Y
gkOscFrq  init      200                                         ; Oscillator Frequency, 1 to 5000
; TEXT BOXES      TYPE | FONT | SIZE | WIDTH | HEIGHT | X |  Y

; ////FILTER SECTION////

; VALUE DISPLAY BOXES   LABEL  | WIDTH | HEIGHT | X | Y

; COUNTERS        MIN | MAX | STEP1 | STEP2 | TYPE | WIDTH | HEIGHT | X  | Y | OPCODE
gktype    init      0                                           ; Type, 0 to 1
gknpol    init      6                                           ; Number of Poles, 2 to 80
gkkind    init      0                                           ; Filter Design, 0 to 3
gkskip    init      0                                           ; Initialisation 0-On 1-Off, 0 to 1
; SLIDERS                        MIN | MAX | EXP | TYPE |     DISP   | WIDTH | HEIGHT | X   | Y
gkfreq    init      900                                         ; Filter Cutoff, 20 to 20000
gkamp     init      1                                           ; Output Amplitude Rescaling, 0 to 10
gkpbr     init      1                                           ; Pass Band Ripple (Chebyshev Type I and Elliptical), 0.1 to 50
gksba     init      -60                                         ; Stop Band Attenuation (Chebyshev Type II and Elliptical), -120 to -1
; SET INITIAL VALUES OF FLTK VALUATORS  VALUE | HANDLE

; TEXT BOXES        TYPE | FONT | SIZE | WIDTH | HEIGHT | X  | Y

; INSTRUCTIONS AND INFO PANEL
; TEXT BOXES            TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

; END OF FLTK INTERFACE CODE
          instr     1
          if gkOnOff=0 then                                     ; IF On/Off SWITCH IS SET TO 'OFF'...
          turnoff                                               ; TURN THIS INSTRUMENT OFF
          endif                                                 ; END OF CONDITIONAL BRANCHING
kporttime linseg    0, 0.001, 0.005                             ; CREATE A VARIABLE FUNCTION THAT RAPIDLY RAMPS UP TO A SET VALUE
kfreq     portk     gkfreq, kporttime                           ; SMOOTH MOVEMENT OF SLIDER VARIABLE
kOscFrq   portk     gkOscFrq, kporttime                         ; SMOOTH MOVEMENT OF SLIDER VARIABLE
          if gkinput=0 then                                     ; IF FIRST INPUT OPTIONS HAS BEEN CHOSEN...
; OUTPUTS OPCODE FILE           | SPEED | INSKIP | LOOPING (0=OFF 1=ON)
asigL, asigR diskin2   "Seashore.wav", 1, 0, 1                  ; GENERATE 2 AUDIO SIGNALS FROM A STEREO SOUND FILE (NOTE THE USE OF GLOBAL VARIABLES)
          else                                                  ; OTHERWISE...
asigL     vco2      0.2, gkOscFrq                               ; GENERATE A SAWTOOTH WAVEFORM
asigR     =         asigL                                       ; COPY THE SAWTOOTH INTO THE RIGHT CHANNEL
          endif                                                 ; END OF THIS CONDITIONAL BRANCH
kSwitch   changed   gktype, gknpol, gkkind, gkpbr, gksba, gkskip ; GENERATE A MOMENTARY '1' PULSE IN OUTPUT 'kSwitch' IF ANY OF THE SCANNED INPUT VARIABLES CHANGE. (OUTPUT 'kSwitch' IS NORMALLY ZERO)
          if kSwitch=1 then                                     ; IF I-RATE VARIABLE CHANGE TRIGGER IS '1'...
          reinit    START                                       ; BEGIN A REINITIALISATION PASS FROM LABEL 'START'
          endif
START:
aresL     clfilt    asigL, kfreq, i(gktype), i(gknpol), i(gkkind), i(gkpbr), i(gksba), i(gkskip) ; FILTER EACH CHANNEL SEPARATELY
aresR     clfilt    asigR, kfreq, i(gktype), i(gknpol), i(gkkind), i(gkpbr), i(gksba), i(gkskip) ; FILTER EACH CHANNEL SEPARATELY
          rireturn                                              ; RETURN FROM REINITIALISATION PASS TO PERFORMANCE TIME PASSES
          outs      aresL * gkamp, aresR * gkamp                ; SEND FILTER OUTPUT TO THE AUDIO OUTPUTS AND SCALE USING THE FLTK SLIDER VARIABLE gkamp
          endin
</CsInstruments>
<CsScore>
i 1 0 14
</CsScore>
</CsoundSynthesizer>
