<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-thirty-harmonics.csd: Thirty Harmonics with Vibrato
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; FLTK INTERFACE CODE
; LABEL                 | WIDTH | HEIGHT | X | Y

; SWITCHES                                               ON | OFF | TYPE | WIDTH | HEIGHT | X | Y | OPCODE | INS | STARTTIM | DUR p4 p5 p6 p7 p8 p9 p10 p11 p12 p13 p14 p15 p16 p17 p18 p19 p20 p21 p22 p23 p24 p25 p26 p27 p28 p29 p30 p31 p32 p33
gkFLTK_MIDI init      1                   ; On (FLTK) / Off (MIDI)
gkviolin  init      0                     ; Violin
gktrumpet init      0                     ; Trumpet
gkclarinet init      0                    ; Clarinet
gkbuzz    init      0                     ; Buzz
gkflat    init      0                     ; Flat
; VALUE_DISPLAY_BOXES     WIDTH | HEIGHT | X | Y

; GENERAL_TEXT_SETTINGS   ISIZE, IFONT, IALIGN, IRED, IGREEN, IBLUE

; SLIDERS                   MIN | MAX | EXP | TYPE | DISP  | WIDTH | HEIGHT | X    | Y
gkPartAmp1 init      1-.55                ; 1, 0 to 1
gkPartAmp2 init      1-.55                ; 2, 0 to 1
gkPartAmp3 init      1-.9                 ; 3, 0 to 1
gkPartAmp4 init      1-.45                ; 4, 0 to 1
gkPartAmp5 init      1-.5                 ; 5, 0 to 1
gkPartAmp6 init      1-.5                 ; 6, 0 to 1
gkPartAmp7 init      1-.8                 ; 7, 0 to 1
gkPartAmp8 init      1-.3                 ; 8, 0 to 1
gkPartAmp9 init      1-.3                 ; 9, 0 to 1
gkPartAmp10 init      1-.3                ; 10, 0 to 1
gkPartAmp11 init      1-.07               ; 11, 0 to 1
gkPartAmp12 init      1-.06               ; 12, 0 to 1
gkPartAmp13 init      1-.26               ; 13, 0 to 1
gkPartAmp14 init      1-.16               ; 14, 0 to 1
gkPartAmp15 init      1-.05               ; 15, 0 to 1
gkPartAmp16 init      1-.05               ; 16, 0 to 1
gkPartAmp17 init      1-.05               ; 17, 0 to 1
gkPartAmp18 init      1-.05               ; 18, 0 to 1
gkPartAmp19 init      1-.05               ; 19, 0 to 1
gkPartAmp20 init      1-.05               ; 20, 0 to 1
gkPartAmp21 init      1-.05               ; 21, 0 to 1
gkPartAmp22 init      1-.04               ; 22, 0 to 1
gkPartAmp23 init      1-.04               ; 23, 0 to 1
gkPartAmp24 init      1-.04               ; 24, 0 to 1
gkPartAmp25 init      1-.023              ; 25, 0 to 1
gkPartAmp26 init      1-.04               ; 26, 0 to 1
gkPartAmp27 init      1-.015              ; 27, 0 to 1
gkPartAmp28 init      1-.01               ; 28, 0 to 1
gkPartAmp29 init      1-.009              ; 29, 0 to 1
gkPartAmp30 init      1-.008              ; 30, 0 to 1
; GENERAL_TEXT_SETTINGS   SIZE | FONT | ALIGN | RED | GREEN | BLUE
; TEXT BOXES                 TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

; SLIDERS                   MIN | MAX  | EXP | TYPE | DISP  | WIDTH | HEIGHT | X  | Y
gkfund    init      440                   ; Fundemental (Hertz), 20 to 10000
gkamp     init      0.1                   ; Global amplitude, 0 to 1
; WIDGET GROUP         WIDTH | HEIGHT | X | Y | BORDER
; VALUE_DISPLAY_BOXES     WIDTH | HEIGHT | X | Y

; KNOBS        MIN  | MAX | EXP | TYPE | DISP    | WIDTH |  X | Y
gkampatt  init      .075                  ; Amplitude envelope: Attack, .001 to 8
gkampattlev init      1                   ; Amplitude envelope: Attack level, 0 to 1
gkampdec  init      .231                  ; Amplitude envelope: Decay, 0 to 15
gkampdeclev init      .31                 ; Amplitude envelope: Decay level, 0 to 1
gkampdec2 init      1.007                 ; Amplitude envelope: Decay 2, 0 to 15
gkampslev init      .632                  ; Amplitude envelope: Sustain, 0 to 1
gkamprel  init      .1                    ; Amplitude envelope: Release, 0 to 15
; SET_INITIAL_VALUES  VALUE         | HANDLE

; WIDGET GROUP    WIDTH | HEIGHT | X | Y | BORDER
; VALUE_DISPLAY_BOXES     WIDTH | HEIGHT | X | Y

; KNOBS         MIN  | MAX | EXP | TYPE | DISP    | WIDTH |  X | Y
gkmodrate init      4.2                   ; Modulation: Rate, .001 to 20
gkvibdep  init      .004                  ; Modulation: Vibrato depth, 0 to .1
gktremdep init      .17                   ; Modulation: Tremolo depth, 0 to .5
gkmoddel  init      .5                    ; Modulation: Delay time, 0 to 3
gkmodrise init      .87                   ; Modulation: Rise time, 0 to 5
; SET_INITIAL_VALUES  VALUE         | HANDLE

; SET_INITIAL_VALUES  VALUE         | HANDLE

; INSTRUCTIONS AND INFO PANEL

; TEXT BOXES            TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

; END OF FLTK INTERFACE CODE
gisine    ftgen     0, 0, 4096, 10, 1     ; A SINE WAVE
          instr     1                     ; SYNTHESIS INSTRUMENT (FLTK ANF MIDI)
kporttime linseg    0, 0.01, 0.05         ; PORTAMENTO TIME RAMPS UP QUICKLY FROM ZERO
iMIDIActiveValue =         1              ; IF MIDI ACTIVATED
iMIDIflag =         (p4 > 0 ? 1 : 0)      ; IF FLTK ACTIVATED

icps      =         (p4 > 0 ? cpsmidinn(p4) : 220) ; READ MIDI PITCH VALUES - THIS VALUE CAN BE MAPPED TO GRAIN DENSITY AND/OR PITCH DEPENDING ON THE SETTING OF THE MIDI MAPPING SWITCHES
ivel      =         (p4 > 0 ? p5/127 : 1) ; READ NOTE VELOCITY. WILL BE WITHIN THE RANGE 0 AND 1
kbend     pchbend   0, 2                  ; PITCH BEND VARIABLE (IN oct FORMAT)
          if gkFLTK_MIDI==0&&iMIDIflag==0 then ; SENSE FLTK ON/OFF SWITCH & WHETHER THIS IS A MIDI NOTE ITS STATUS WILL BE IGNORED
          turnoff                         ; TURN OFF THIS INSTRUMENT IMMEDIATELY
          endif                           ; END OF THIS CONDITIONAL BRANCH
          if iMIDIflag==1 then            ; IF THIS IS A MIDI ACTIVATED NOTE...
kfund     =         icps*semitone(kbend)  ; MAP MIDI NOTE VALUE TO WGUIDE1 FREQUENCY
kamp      =         gkamp * ivel
          else                            ; OTHERWISE...
kfund     portk     gkfund, kporttime     ; SMOOTH VARIABLE CHANGES WITH PORTK
kamp      portk     gkamp, kporttime      ; APPLY PORTAMENTO SMOOTHING
          endif                           ; END OF THIS CONDITIONAL BRANCH
; AMPLITUDE ENVELOPE (WITH MIDI RELEASE SEGMENT)
aenv      linsegr   0, i(gkampatt), i(gkampattlev), i(gkampdec), i(gkampdeclev), i(gkampdec2), i(gkampslev), i(gkamprel), 0
; AMPLITUDE MODULATION (TREMOLO) AND VIBRATO
gkTremPhase =         .5                  ; PHASE OF THE TREMOLO LFO WAVEFORM (IN RADIANS) WITH RESPECT TO THE PHASE OF THE VIBRATO WAVEFORM WHICH IS AT ZERO RADIANS (N.B. .5 RADIANS=180 DEGREES)
kmodenv   linseg    0, i(gkmoddel), 0, i(gkmodrise), 1, (1), 1 ; ENVELOPE WHICH ALLOWS THE MODULATION FUNCTIONS TO RISE GRADUALLY AFTER THE NOTE HAS BEGUN
kvib      oscili    gkvibdep*kmodenv, gkmodrate, gisine ; VIBRATO LFO
kvib      =         kvib + 1              ; VIBRATO FUNCTION OSCILLATES ABOUT 1
ktrem     oscili    gktremdep*kmodenv, gkmodrate, gisine, i(gkTremPhase) ; TREMOLO LFO
ktrem     =         1-(ktrem+gktremdep)   ; TREMOLO OSCILLATES DOWN FROM A MAXIMUM VALUE OF 1
kfund     =         kfund*kvib            ; APPLY VIBRATO MODULATION TO THE FUNDEMENTAL (WHICH WILL IN TURN BE PASSED ON TO EACH OF THE PARTIALS)
kamp      =         kamp*ktrem            ; APPLY TREMOLO MODULATION TO THE AMPLITUDE VARIABLE THAT WILL BE APPLIED TO EACH OF THE PARTIALS
; SEPARATE OSCILLATORS CREATE EACH OF THE PARTIALS
; OUTPUT  OPCODE AMPLITUDE     | FREQUENCY | FUNCTION_TABLE
apart1    oscili    kamp*(1-gkPartAmp1), kfund, gisine
apart2    oscili    kamp*(1-gkPartAmp2), kfund+(kfund), gisine
apart3    oscili    kamp*(1-gkPartAmp3), kfund+(kfund*2), gisine
apart4    oscili    kamp*(1-gkPartAmp4), kfund+(kfund*3), gisine
apart5    oscili    kamp*(1-gkPartAmp5), kfund+(kfund*4), gisine
apart6    oscili    kamp*(1-gkPartAmp6), kfund+(kfund*5), gisine
apart7    oscili    kamp*(1-gkPartAmp7), kfund+(kfund*6), gisine
apart8    oscili    kamp*(1-gkPartAmp8), kfund+(kfund*7), gisine
apart9    oscili    kamp*(1-gkPartAmp9), kfund+(kfund*8), gisine
apart10   oscili    kamp*(1-gkPartAmp10), kfund+(kfund*9), gisine
apart11   oscili    kamp*(1-gkPartAmp11), kfund+(kfund*10), gisine
apart12   oscili    kamp*(1-gkPartAmp12), kfund+(kfund*11), gisine
apart13   oscili    kamp*(1-gkPartAmp13), kfund+(kfund*12), gisine
apart14   oscili    kamp*(1-gkPartAmp14), kfund+(kfund*13), gisine
apart15   oscili    kamp*(1-gkPartAmp15), kfund+(kfund*14), gisine
apart16   oscili    kamp*(1-gkPartAmp16), kfund+(kfund*15), gisine
apart17   oscili    kamp*(1-gkPartAmp17), kfund+(kfund*16), gisine
apart18   oscili    kamp*(1-gkPartAmp18), kfund+(kfund*17), gisine
apart19   oscili    kamp*(1-gkPartAmp19), kfund+(kfund*18), gisine
apart20   oscili    kamp*(1-gkPartAmp20), kfund+(kfund*19), gisine
apart21   oscili    kamp*(1-gkPartAmp21), kfund+(kfund*20), gisine
apart22   oscili    kamp*(1-gkPartAmp22), kfund+(kfund*21), gisine
apart23   oscili    kamp*(1-gkPartAmp23), kfund+(kfund*22), gisine
apart24   oscili    kamp*(1-gkPartAmp24), kfund+(kfund*23), gisine
apart25   oscili    kamp*(1-gkPartAmp25), kfund+(kfund*24), gisine
apart26   oscili    kamp*(1-gkPartAmp26), kfund+(kfund*25), gisine
apart27   oscili    kamp*(1-gkPartAmp27), kfund+(kfund*26), gisine
apart28   oscili    kamp*(1-gkPartAmp28), kfund+(kfund*27), gisine
apart29   oscili    kamp*(1-gkPartAmp29), kfund+(kfund*28), gisine
apart30   oscili    kamp*(1-gkPartAmp30), kfund+(kfund*29), gisine
; SUM THE 30 OSCILLATORS:
amix      sum       apart1, apart2, apart3, apart4, apart5, apart6, apart7, apart8, apart9, apart10, apart11, apart12, \
                      apart13, apart14, apart15, apart16, apart17, apart18, apart19, apart20, apart21, apart22, \
                      apart23, apart24, apart25, apart26, apart27, apart28, apart29, apart30
          outs      (amix * aenv)*2.7, (amix * aenv)*2.7 ; SEND MIXED SIGNAL TOaTHE OUTPUTS aND APPLY THE AMPLITUDE ENVELOPE
          endin

          instr     3                     ; PRESETS
; OPCODE  TRIGGER | VALUE | DESTINATION_HANDLE

          endin
</CsInstruments>
<CsScore>
; a MIDI keyboard can play instrument 1: p4 = MIDI key, p5 = velocity
i 1 0 14 0 0
</CsScore>
</CsoundSynthesizer>
