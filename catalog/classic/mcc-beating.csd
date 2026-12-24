<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-beating.csd: Beating
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; FLTK INTERFACE CODE

; SWITCHES                           ON | OFF | TYPE | WIDTH | HEIGHT | X | Y | OPCODE | INS | STARTTIM | IDUR
gkOnOff   init      1                           ; On/Off

; VALUE DISPLAY BOXES    WIDTH | HEIGHT | X |  Y

; SLIDERS       MIN   |   MAX | EXP | TYPE |    DISP   | WIDTH | HEIGHT | X | Y
gkcps     init      440                         ; Base Frequency (hertz), 50 to 5000
gkgain    init      0.5                         ; Global Gain, 0 to 1
; KOUT, IHANDLE   FLROLLER  "LABEL",   MIN | MAX | STEP | EXP | TYPE | DISP | WIDTH | HEIGHT | X | Y
gkdtn     init      3                           ; Detune (hertz), -100 to 100
; SET INITIAL VALUES FOR VALUATORS

; PARTIAL STRENGTH SLIDERS
; BORDERS    ITYPE, IFONT, ISIZE, IWIDTH, IHEIGHT, IX, IY

; TEXT BOXES      TYPE | FONT | SIZE | WIDTH | HEIGHT | X |  Y

; VALUES USED FOR PARTIAL STRENGTH SLIDERS
iheight   =         60
iwidth    =         20
ix        =         100
iy        =         205
itype     =         24
; MACRO USED FOR PARTIAL STRENGTH SLIDER TO REDUCE CODE REPETITION. ARGUMENT IS A COUNTER.

; EXECUTE MACRO MULTIPLE TIMES
gkamp1    init      1/1
ix        =         ix + iwidth
gkamp2    init      1/2
ix        =         ix + iwidth
gkamp3    init      1/3
ix        =         ix + iwidth
gkamp4    init      1/4
ix        =         ix + iwidth
gkamp5    init      1/5
ix        =         ix + iwidth
gkamp6    init      1/6
ix        =         ix + iwidth
gkamp7    init      1/7
ix        =         ix + iwidth
gkamp8    init      1/8
ix        =         ix + iwidth
gkamp9    init      1/9
ix        =         ix + iwidth
gkamp10   init      1/10
ix        =         ix + iwidth
gkamp11   init      1/11
ix        =         ix + iwidth
gkamp12   init      1/12
ix        =         ix + iwidth
gkamp13   init      1/13
ix        =         ix + iwidth
gkamp14   init      1/14
ix        =         ix + iwidth
gkamp15   init      1/15
ix        =         ix + iwidth
gkamp16   init      1/16
ix        =         ix + iwidth
; SET INITIAL VALUES FOR VALUATORS

; SLIDERS        MIN | MAX | EXP | TYPE | DISP  | WIDTH | HEIGHT | X | Y
gkTone1Amp init      1                          ; Tone 1 Amplitude, 0 to 1
gkTone2Amp init      1                          ; Tone 2 Amplitude, 0 to 1

; BORDERS    ITYPE, IFONT, ISIZE, IWIDTH, IHEIGHT, IX, IY

; GENERAL_TEXT_SETTINGS   SIZE | FONT |  ALIGN | RED | GREEN | BLUE

; BUTTON BANKS    TYPE | NUMX | NUMY | WIDTH | HEIGHT | X | Y | OPCODE | INS | STARTTIM | DUR
gkinterval init      0
; GENERAL_TEXT_SETTINGS   SIZE | FONT |  ALIGN | RED | GREEN | BLUE

; TEXT BOXES      TYPE | FONT | SIZE | WIDTH | HEIGHT | X |  Y

; BORDERS    ITYPE, IFONT, ISIZE, IWIDTH, IHEIGHT, IX, IY

; GENERAL_TEXT_SETTINGS   SIZE | FONT |  ALIGN | RED | GREEN | BLUE

; BUTTON BANKS   TYPE | NUMX | NUMY | WIDTH | HEIGHT | X | Y | OPCODE | INS | STARTTIM | DUR
gkmode    init      0
; GENERAL_TEXT_SETTINGS   SIZE | FONT |  ALIGN | RED | GREEN | BLUE

; TEXT BOXES      TYPE | FONT | SIZE | WIDTH | HEIGHT | X |  Y

; INSTRUCTIONS AND INFO PANEL

; TEXT BOXES            TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

; END OF FLTK INTERFACE CODE
gisine    ftgen     0, 0, 131072, 10, 1         ; SINE WAVE
giintervals ftgen     0, 0, 4, -2, 1, 2, 3/2, 4/3 ; TABLE OF JUST INTONATION INTERVALS
          instr     1
          if gkOnOff=0 then                     ; IF ON/OFF BUTTON IS OFF...
          turnoff                               ; TURN THIS INSTRUMENT OFF IMMEDIATELY
          endif                                 ; END OF CONDITIONAL BRANCHING
iporttime =         0.05                        ; PORTAMENTO TIME
kporttime linseg    0, 0.001, iporttime, 1, iporttime ; RAMPING UP FUNCTION FOR PORTAMENTO TIME
kamp1     portk     gkamp1, kporttime           ; APPLY PORTAMENTO TO SLIDER VARIABLE
kamp2     portk     gkamp2, kporttime           ; APPLY PORTAMENTO TO SLIDER VARIABLE
kamp3     portk     gkamp3, kporttime           ; APPLY PORTAMENTO TO SLIDER VARIABLE
kamp4     portk     gkamp4, kporttime           ; APPLY PORTAMENTO TO SLIDER VARIABLE
kamp5     portk     gkamp5, kporttime           ; APPLY PORTAMENTO TO SLIDER VARIABLE
kamp6     portk     gkamp6, kporttime           ; APPLY PORTAMENTO TO SLIDER VARIABLE
kamp7     portk     gkamp7, kporttime           ; APPLY PORTAMENTO TO SLIDER VARIABLE
kamp8     portk     gkamp8, kporttime           ; APPLY PORTAMENTO TO SLIDER VARIABLE
kamp9     portk     gkamp9, kporttime           ; APPLY PORTAMENTO TO SLIDER VARIABLE
kamp10    portk     gkamp10, kporttime          ; APPLY PORTAMENTO TO SLIDER VARIABLE
kamp11    portk     gkamp11, kporttime          ; APPLY PORTAMENTO TO SLIDER VARIABLE
kamp12    portk     gkamp12, kporttime          ; APPLY PORTAMENTO TO SLIDER VARIABLE
kamp13    portk     gkamp13, kporttime          ; APPLY PORTAMENTO TO SLIDER VARIABLE
kamp14    portk     gkamp14, kporttime          ; APPLY PORTAMENTO TO SLIDER VARIABLE
kamp15    portk     gkamp15, kporttime          ; APPLY PORTAMENTO TO SLIDER VARIABLE
kamp16    portk     gkamp16, kporttime          ; APPLY PORTAMENTO TO SLIDER VARIABLE
kcps      portk     gkcps, kporttime            ; APPLY PORTAMENTO TO SLIDER VARIABLE
kTone1Amp portk     gkTone1Amp, kporttime       ; APPLY PORTAMENTO TO SLIDER VARIABLE
kTone2Amp portk     gkTone2Amp, kporttime       ; APPLY PORTAMENTO TO SLIDER VARIABLE
kgain     portk     gkgain, kporttime           ; APPLY PORTAMENTO TO SLIDER VARIABLE
kcps1     =         kcps                        ; PITCH (IN CYCLES PER SECOND) OF FIRST TONE
kinterval table     gkinterval, giintervals     ; INTERVAL BY WHICH SECOND TONE WILL BE TRANSPOSED
kcps2     =         (kcps*kinterval)+gkdtn      ; PITCH (IN CYCLES PER SECOND) PF SECOND TONE
a1_1      poscil3   1-kamp1, kcps1, gisine      ; CREATE OSCILLATOR FOR PARTIAL OF FIRST ADDITIVE SYNTHESIS TONE
a1_2      poscil3   1-kamp2, kcps1*2, gisine    ; CREATE OSCILLATOR FOR PARTIAL OF FIRST ADDITIVE SYNTHESIS TONE
a1_3      poscil3   1-kamp3, kcps1*3, gisine    ; CREATE OSCILLATOR FOR PARTIAL OF FIRST ADDITIVE SYNTHESIS TONE
a1_4      poscil3   1-kamp4, kcps1*4, gisine    ; CREATE OSCILLATOR FOR PARTIAL OF FIRST ADDITIVE SYNTHESIS TONE
a1_5      poscil3   1-kamp5, kcps1*5, gisine    ; CREATE OSCILLATOR FOR PARTIAL OF FIRST ADDITIVE SYNTHESIS TONE
a1_6      poscil3   1-kamp6, kcps1*6, gisine    ; CREATE OSCILLATOR FOR PARTIAL OF FIRST ADDITIVE SYNTHESIS TONE
a1_7      poscil3   1-kamp7, kcps1*7, gisine    ; CREATE OSCILLATOR FOR PARTIAL OF FIRST ADDITIVE SYNTHESIS TONE
a1_8      poscil3   1-kamp8, kcps1*8, gisine    ; CREATE OSCILLATOR FOR PARTIAL OF FIRST ADDITIVE SYNTHESIS TONE
a1_9      poscil3   1-kamp9, kcps1*9, gisine    ; CREATE OSCILLATOR FOR PARTIAL OF FIRST ADDITIVE SYNTHESIS TONE
a1_10     poscil3   1-kamp10, kcps1*10, gisine  ; CREATE OSCILLATOR FOR PARTIAL OF FIRST ADDITIVE SYNTHESIS TONE
a1_11     poscil3   1-kamp11, kcps1*11, gisine  ; CREATE OSCILLATOR FOR PARTIAL OF FIRST ADDITIVE SYNTHESIS TONE
a1_12     poscil3   1-kamp12, kcps1*12, gisine  ; CREATE OSCILLATOR FOR PARTIAL OF FIRST ADDITIVE SYNTHESIS TONE
a1_13     poscil3   1-kamp13, kcps1*13, gisine  ; CREATE OSCILLATOR FOR PARTIAL OF FIRST ADDITIVE SYNTHESIS TONE
a1_14     poscil3   1-kamp14, kcps1*14, gisine  ; CREATE OSCILLATOR FOR PARTIAL OF FIRST ADDITIVE SYNTHESIS TONE
a1_15     poscil3   1-kamp15, kcps1*15, gisine  ; CREATE OSCILLATOR FOR PARTIAL OF FIRST ADDITIVE SYNTHESIS TONE
a1_16     poscil3   1-kamp16, kcps1*16, gisine  ; CREATE OSCILLATOR FOR PARTIAL OF FIRST ADDITIVE SYNTHESIS TONE
a1        sum       a1_1, a1_2, a1_3, a1_4, a1_5, a1_6, a1_7, a1_8, a1_9, a1_10, a1_11, a1_12, a1_13, a1_14, a1_15, a1_16 ; SUM (MIX) ALL PARTIALS OF FIRST TONE
a2_1      poscil3   1-kamp1, kcps2, gisine      ; CREATE OSCILLATOR FOR PARTIAL OF SECOND ADDITIVE SYNTHESIS TONE
a2_2      poscil3   1-kamp2, kcps2*2, gisine    ; CREATE OSCILLATOR FOR PARTIAL OF SECOND ADDITIVE SYNTHESIS TONE
a2_3      poscil3   1-kamp3, kcps2*3, gisine    ; CREATE OSCILLATOR FOR PARTIAL OF SECOND ADDITIVE SYNTHESIS TONE
a2_4      poscil3   1-kamp4, kcps2*4, gisine    ; CREATE OSCILLATOR FOR PARTIAL OF SECOND ADDITIVE SYNTHESIS TONE
a2_5      poscil3   1-kamp5, kcps2*5, gisine    ; CREATE OSCILLATOR FOR PARTIAL OF SECOND ADDITIVE SYNTHESIS TONE
a2_6      poscil3   1-kamp6, kcps2*6, gisine    ; CREATE OSCILLATOR FOR PARTIAL OF SECOND ADDITIVE SYNTHESIS TONE
a2_7      poscil3   1-kamp7, kcps2*7, gisine    ; CREATE OSCILLATOR FOR PARTIAL OF SECOND ADDITIVE SYNTHESIS TONE
a2_8      poscil3   1-kamp8, kcps2*8, gisine    ; CREATE OSCILLATOR FOR PARTIAL OF SECOND ADDITIVE SYNTHESIS TONE
a2_9      poscil3   1-kamp9, kcps2*9, gisine    ; CREATE OSCILLATOR FOR PARTIAL OF SECOND ADDITIVE SYNTHESIS TONE
a2_10     poscil3   1-kamp10, kcps2*10, gisine  ; CREATE OSCILLATOR FOR PARTIAL OF SECOND ADDITIVE SYNTHESIS TONE
a2_11     poscil3   1-kamp11, kcps2*11, gisine  ; CREATE OSCILLATOR FOR PARTIAL OF SECOND ADDITIVE SYNTHESIS TONE
a2_12     poscil3   1-kamp12, kcps2*12, gisine  ; CREATE OSCILLATOR FOR PARTIAL OF SECOND ADDITIVE SYNTHESIS TONE
a2_13     poscil3   1-kamp13, kcps2*13, gisine  ; CREATE OSCILLATOR FOR PARTIAL OF SECOND ADDITIVE SYNTHESIS TONE
a2_14     poscil3   1-kamp14, kcps2*14, gisine  ; CREATE OSCILLATOR FOR PARTIAL OF SECOND ADDITIVE SYNTHESIS TONE
a2_15     poscil3   1-kamp15, kcps2*15, gisine  ; CREATE OSCILLATOR FOR PARTIAL OF SECOND ADDITIVE SYNTHESIS TONE
a2_16     poscil3   1-kamp16, kcps2*16, gisine  ; CREATE OSCILLATOR FOR PARTIAL OF SECOND ADDITIVE SYNTHESIS TONE
a2        sum       a2_1, a2_2, a2_3, a2_4, a2_5, a2_6, a2_7, a2_8, a2_9, a2_10, a2_11, a2_12, a2_13, a2_14, a2_15, a2_16 ; SUM (MIX) ALL PARTIALS OF SECOND TONE
          if gkmode==0 then                     ; IF MONO MIX MODE IS SELECTED...
amix      sum       a1*kTone1Amp, a2*kTone2Amp  ; MIX THE TWO TONES
amix      =         (amix*kgain) / 16           ; RESCALE AMPLTUDE WITH 'Gain' SLIDER AND ALSO SCALE AMPLITUDE DOWN TO COMPENSATE FOR THE SUMMATION OF THE 16 PARTIALS
          outs      amix, amix                  ; SEND MIX OF TWO TONES TO EACH SPEAKER
          else                                  ; ELSE (BINAURAL MODE IS SELECTED)...
a1        =         (a1*kTone1Amp*kgain)/16     ; RESCALE AMPLTUDE OF TONE 1 WITH 'TONE 1 AMPLITUDE' SLIDER AND ALSO SCALE AMPLITUDE DOWN TO COMPENSATE FOR THE SUMMATION OF THE 16 PARTIALS
a2        =         (a2*kTone2Amp*kgain)/16     ; RESCALE AMPLTUDE OF TONE 2 WITH 'TONE 2 AMPLITUDE' SLIDER AND ALSO SCALE AMPLITUDE DOWN TO COMPENSATE FOR THE SUMMATION OF THE 16 PARTIALS
          outs      a1, a2                      ; SEND TONE 1 AND TONE 2 SEPARATELY TO THE LEFT AND RIGHT SPEAKERS
          endif                                 ; END OF CONDITIONAL BRANCHING
          endin
</CsInstruments>
<CsScore>
i 1 0 14
</CsScore>
</CsoundSynthesizer>
