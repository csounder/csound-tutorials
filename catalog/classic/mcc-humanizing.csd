<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-humanizing.csd: Humanizing
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; FLTK INTERFACE CODE
; LABEL          | WIDTH | HEIGHT | X | Y

; ON | OFF | TYPE | WIDTH | HEIGHT | X | Y | OPCODE | INS | STARTTIM | DUR
gkOnOff   init      1                        ; Tone On/Off
gkvibrOnOff init      0                      ; Vibrato
gkvibratoOnOff init      1                   ; Vibrato 2
gkjitterOnOff init      0                    ; Jitter
gkjitter2OnOff init      0                   ; Jitter 2
gkjsplineOnOff init      0                   ; Jitter spline
gkgaussOnOff init      0                     ; Gauss
gkgaussiOnOff init      0                    ; Gaussian random
; FLsetColor2 255, 255, 50, ihOnOff ;SET SECONDARY COLOUR TO YELLOW
; VALUE_DISPLAY_BOXES      WIDTH | HEIGHT | X | Y

; SLIDERS                 MIN | MAX | EXP | TYPE | DISP     | WIDTH | HEIGHT | X | Y
gkToneFrq init      500                      ; Frequency, 100 to 5000
gkToneAmp init      1                        ; Amplitude, 0 to 1
; FLTABS TABSWIDTH | TABSHEIGHT | X | Y

; FLGROUP LABEL | TAB_WIDTH | TAB_HEIGHT | TAB_X | TAB_Y
; VALUE_DISPLAY_BOXES    WIDTH | HEIGHT | X | Y

; SLIDERS                  MIN | MAX | EXP | TYPE | DISP     | WIDTH | HEIGHT | X | Y
gkvibrAmp init      0.01                     ; Vibrato: Average amplitude, 0 to 0.2
gkvibrFrq init      4                        ; Vibrato: Average frequency, 0 to 20
; SET_INITIAL_VALUES  VALUE | HANDLE

; FLGROUP LABEL | TAB_WIDTH | TAB_HEIGHT | TAB_X | TAB_Y
; VALUE_DISPLAY_BOXES    WIDTH | HEIGHT | X | Y

; SLIDERS                   MIN | MAX | EXP | TYPE |     DISP          | WIDTH | HEIGHT | X | Y
gkvibratoAvAmp init      0.01                ; Vibrato: Average amplitude 2, 0 to 0.2
gkvibratoAvFrq init      4                   ; Vibrato: Average frequency 2, 0 to 20
gkvibratoRndAmp init      1                  ; Vibrato: Random amplitude amount, 0 to 5
gkvibratoRndFrq init      0.2                ; Vibrato: Random frequency amount, 0 to 2
gkvibratoAmpMinRate init      0.5            ; Vibrato: Amplitude minimum rate, 0 to 20
gkvibratoAmpMaxRate init      1              ; Vibrato: Amplitude maximum rate, 0 to 20
gkvibratocpsMinRate init      0.5            ; Vibrato: CPS minimum rate, 0 to 20
gkvibratocpsMaxRate init      1              ; Vibrato: CPS maximum rate, 0 to 20
; SET_INITIAL_VALUES VALUE | HANDLE

; FLGROUP LABEL    | TAB_WIDTH | TAB_HEIGHT | TAB_X | TAB_Y
; VALUE_DISPLAY_BOXES   WIDTH | HEIGHT | X | Y

; SLIDERS                   MIN | MAX | EXP | TYPE |     DISP      | WIDTH | HEIGHT | X | Y
gkjitterAmp init      0.01                   ; Jitter: Amplitude, 0 to 0.2
gkjitterCpsmin init      4                   ; Jitter: CPS minimum, 0 to 20
gkjitterCpsmax init      8                   ; Jitter: CPS maximum, 0 to 20
; SET_INITIAL_VALUES VALUE | HANDLE

; FLGROUP LABEL     | TAB_WIDTH | TAB_HEIGHT | TAB_X | TAB_Y
; VALUE_DISPLAY_BOXES   WIDTH | HEIGHT | X | Y

; SLIDERS                    MIN | MAX | EXP | TYPE |     DISP       | WIDTH | HEIGHT |  X | Y
gkjitter2Totamp init      0.04               ; Jitter 2: Total amplitude, 0 to 0.5
gkjitter2Amp1 init      0.2                  ; Jitter 2: Amplitude 1, 0 to 1
gkjitter2Cps1 init      8                    ; Jitter 2: CPS 1, 0.01 to 100
gkjitter2Amp2 init      0.25                 ; Jitter 2: Amplitude 2, 0 to 1
gkjitter2Cps2 init      0.24                 ; Jitter 2: CPS 2, 0.01 to 100
gkjitter2Amp3 init      1                    ; Jitter 2: Amplitude 3, 0 to 1
gkjitter2Cps3 init      0.1                  ; Jitter 2: CPS 3, 0.01 to 100
; SET_INITIAL_VALUES VALUE | HANDLE

; FLGROUP LABEL     | TAB_WIDTH | TAB_HEIGHT | TAB_X | TAB_Y
; VALUE_DISPLAY_BOXES    WIDTH | HEIGHT | X | Y

; SLIDERS                   MIN | MAX | EXP | TYPE |     DISP        | WIDTH | HEIGHT |  X | Y
gkjsplineAmp init      0.01                  ; Jitter spline: Amplitude, 0 to 0.5
gkjsplineCpsMin init      4                  ; Jitter spline: CPS minimum, 0.01 to 100
gkjsplineCpsMax init      8                  ; Jitter spline: CPS maximum, 0.01 to 100
; SET_INITIAL_VALUES VALUE | HANDLE

; FLGROUP LABEL     | TAB_WIDTH | TAB_HEIGHT | TAB_X | TAB_Y
; VALUE_DISPLAY_BOXES    WIDTH | HEIGHT | X | Y

; SLIDERS                     MIN | MAX | EXP | TYPE |     DISP   | WIDTH | HEIGHT |  X | Y
gkgaussAmp init      0.015                   ; Gauss amplitude, 0 to 0.5
gkgaussCPS init      10                      ; CPS, 0.01 to kr/2
; SET_INITIAL_VALUES VALUE | HANDLE

; FLGROUP LABEL    | TAB_WIDTH | TAB_HEIGHT | TAB_X | TAB_Y

; VALUE_DISPLAY_BOXES    WIDTH | HEIGHT | X | Y

; SLIDERS                     MIN | MAX | EXP | TYPE |     DISP   | WIDTH | HEIGHT |  X | Y
gkgaussiRange init      1                    ; Gaussian random: Range, 0 to 1
gkgaussiAmp init      0.03                   ; Gaussian random: Amplitude, 0 to 1
gkgaussiCPS init      20                     ; CPS, 0.01 to kr/2
; SET_INITIAL_VALUES VALUE | HANDLE

; SET_INITIAL_VALUES  VALUE | HANDLE

; INSTRUCTIONS AND INFO PANEL

; TEXT BOXES                   TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

; END OF FLTK INTERFACE CODE
gisine    ftgen     0, 0, 65536, 10, 1
          instr     1                        ; PLAYS FILE
          if gkOnOff=0 then                  ; SENSE FLTK ON/OFF SWITCH
          turnoff                            ; TURN THIS INSTRUMENT OFF IMMEDIATELY
          endif                              ; ENDI OF THIS CONDITIONAL BRANCH
kporttime linseg    0, 0.001, 0.03           ; A FUNCTION THAT RAMPS UP FROM ZERO THAT WILL BE USED TO DEFINE PORTAMENTO TIME
kToneFrq  portk     gkToneFrq, kporttime     ; PORTAMENTO SMOOTHING APPLIED TO THE TONE GENERATOR FREQUENCY CONTROL
; vibr
          if gkvibrOnOff=1 then              ; IF 'vibr' BUTTON IS 'ON'...
; KOUT VIBR KAVERAGEAMP | KAVERAGEFREQ | IFNFLGROUPEND
kvibr     vibr      gkvibrAmp, gkvibrFrq, gisine ; CREATE A RANDOM FUNCTION USING vibr
kToneFrq  =         kToneFrq * (1+kvibr)     ; OFFSET FUNCTION BY +1 AND MULTIPLY TO TONE GENERATOR FREQUENCY CONTROL
          endif
; vibrato
          if gkvibratoOnOff=1 then           ; IF 'vibrato' BUTTON IS 'ON'...
; KOUT  VIBRATO KAVERAGEAMP    | KAVERAGEFREQ | KRANDAMOUNTAMP | KRANDAMOUNTFREQ |     KAMPMINRATE    |   KAMPMAXRATE       |     KCPSMINRATE    |   KCPSMAXRATE      |IFN
kvibrato  vibrato   gkvibratoAvAmp, gkvibratoAvFrq, gkvibratoRndAmp, gkvibratoRndFrq, gkvibratoAmpMinRate, \
                      gkvibratoAmpMaxRate, gkvibratocpsMinRate, gkvibratocpsMaxRate, \
                      gisine ; CREATE A RANDOM FUNCTION USING vibrato
kToneFrq  =         kToneFrq * (1+kvibrato)  ; OFFSET FUNCTION BY +1 AND MULTIPLY TO TONE GENERATOR FREQUENCY CONTROL
          endif
; jitter
          if gkjitterOnOff=1 then            ; IF 'jitter' BUTTON IS 'ON'...
; KOUT JITTER KAMP        |    KCPSMIN    |   KCPSMAX
kjitter   jitter    gkjitterAmp, gkjitterCpsmin, gkjitterCpsmax ; CREATE A RANDOM FUNCTION USING jitter
kToneFrq  =         kToneFrq * (1+kjitter)   ; OFFSET FUNCTION BY +1 AND MULTIPLY TO TONE GENERATOR FREQUENCY CONTROL
          endif
; jitter2
          if gkjitter2OnOff=1 then           ; IF 'jitter2' BUTTON IS 'ON'...
; KOUT  JITTER2 KTOTAMP         |    KAMP1     |    KCPS1     |   KAMP2      |   KCPS2      |    KAMP3     |   KCPS3
kjitter2  jitter2   gkjitter2Totamp, gkjitter2Amp1, gkjitter2Cps1, gkjitter2Amp2, gkjitter2Cps2, gkjitter2Amp3, gkjitter2Cps3 ; CREATE A RANDOM FUNCTION USING jitter2
kToneFrq  =         kToneFrq * (1+kjitter2)  ; OFFSET FUNCTION BY +1 AND MULTIPLY TO TONE GENERATOR FREQUENCY CONTROL
          endif
; jspline
          if gkjsplineOnOff=1 then           ; IF 'jspline' BUTTON IS 'ON'...
; KOUT  JSPLINE AMPLITUDE    |    KCPSMIN     |   KCPSMAX
kjspline  jspline   gkjsplineAmp, gkjsplineCpsMin, gkjsplineCpsMax ; CREATE A RANDOM FUNCTION USING jspline
kToneFrq  =         kToneFrq * (1+kjspline)  ; OFFSET FUNCTION BY +1 AND MULTIPLY TO TONE GENERATOR FREQUENCY CONTROL
          endif
; gauss
          if gkgaussOnOff=1 then             ; IF 'gauss' BUTTON IS 'ON'...
kgauss    gauss     gkgaussAmp               ; GENERATE GAUSSIAN NOISE (FREQUENCY IS EQUAL TO kr/CONTROL RATE)
kmetro    metro     gkgaussCPS               ; CREATE A METRONOME THAT WILL BE USED TO DOWNSAMPLE GAUSSIAN NOISE FUNCTION
kgaussSH  samphold  kgauss, kmetro           ; SAMPLE AND HOLD GAUSSIAN NOISE FUNCTION
kToneFrq  =         kToneFrq * (1+kgaussSH)  ; OFFSET FUNCTION BY +1 AND MULTIPLY TO TONE GENERATOR FREQUENCY CONTROL
          endif                              ; END OF THIS CONDITIONAL BRANCH
; gaussi
          if gkgaussiOnOff=1 then            ; IF 'gaussi' BUTTON IS 'ON'...
kgaussi   gaussi    gkgaussiRange, gkgaussiAmp, gkgaussiCPS ; GENERATE INTERPOLATING GAUSSIAN NOISE
kToneFrq  =         kToneFrq * (1+kgaussi)   ; OFFSET FUNCTION BY +1 AND MULTIPLY TO TONE GENERATOR FREQUENCY CONTROL
          endif                              ; END OF THIS CONDITIONAL BRANCH
aenv      linsegr   0, 0.02, 0.3, 0.02, 0    ; CREATE AN AMPLITUDE ENVELOPE THAT WILL BE USED TO PREVENT CLICKS AT THE BEGINNING AND THE END OF NOTES
a1        poscil    gkToneAmp*aenv, kToneFrq, gisine ; CREATE AN AUDIO SINE TONE USING CSOUND'S PRECISION OSCILLATOR
          outs      a1*2.8                   ; SEND AUDIO TO OUTPUTS
          endin
</CsInstruments>
<CsScore>
i 1 0 14
</CsScore>
</CsoundSynthesizer>
