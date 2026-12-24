<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-inharmonic-ten.csd: Tune Every Partial Yourself
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; FLTK INTERFACE CODE
; LABEL                           | WIDTH | HEIGHT | X | Y

; SWITCHES                                              ON | OFF | TYPE | WIDTH | HEIGHT | X | Y | OPCODE | INS | STARTTIM | DUR
gkFLTK_MIDI init      1            ; FLTK/MIDI

; VALUE_DISPLAY_BOXES     WIDTH | HEIGHT | X | Y

; GENERAL_TEXT_SETTINGS   ISIZE, IFONT, IALIGN, IRED, IGREEN, IBLUE

; SLIDERS                   MIN | MAX | EXP | TYPE | DISP  | WIDTH | HEIGHT | X  | Y
gkPartAmp1 init      1-.05         ; 1, 0 to 1
gkPartAmp2 init      1-.1          ; 2, 0 to 1
gkPartAmp3 init      1-.23         ; 3, 0 to 1
gkPartAmp4 init      1-1           ; 4, 0 to 1
gkPartAmp5 init      1-.2          ; 5, 0 to 1
gkPartAmp6 init      1-.18         ; 6, 0 to 1
gkPartAmp7 init      1-.1          ; 7, 0 to 1
gkPartAmp8 init      1-.067        ; 8, 0 to 1
gkPartAmp9 init      1-.05         ; 9, 0 to 1
gkPartAmp10 init      1-.3         ; 10, 0 to 1
; TEXT BOXES                 TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

; SLIDERS                   MIN | MAX  | EXP | TYPE | DISP  | WIDTH | HEIGHT | X | Y
gkfund    init      437            ; Fundemental (Hertz), 20 to 10000
gkamp     init      0.3            ; Global Amplitude, 0 to 1
; VALUE BOXES         MIN | MAX | STEP | TYPE | WIDTH | HEIGHT | X  | Y
gkratio1  init      272/437        ; Ratio 1, .125 to 8
gkratio2  init      538/437        ; Ratio 2, .125 to 8
gkratio3  init      874/437        ; Ratio 3, .125 to 8
gkratio4  init      1281/437       ; Ratio 4, .125 to 8
gkratio5  init      1755/437       ; Ratio 5, .125 to 8
gkratio6  init      2264/437       ; Ratio 6, .125 to 8
gkratio7  init      2813/437       ; Ratio 7, .125 to 8
gkratio8  init      3389/437       ; Ratio 8, .125 to 8
gkratio9  init      4822/437       ; Ratio 9, .125 to 8
gkratio10 init      5255/437       ; Ratio 10, .125 to 8
gkampatt1 init      .003           ; Attack 1, .0001 to 8
gkampatt2 init      .003           ; Attack 2, .0001 to 8
gkampatt3 init      .003           ; Attack 3, .0001 to 8
gkampatt4 init      .003           ; Attack 4, .0001 to 8
gkampatt5 init      .003           ; Attack 5, .0001 to 8
gkampatt6 init      .003           ; Attack 6, .0001 to 8
gkampatt7 init      .003           ; Attack 7, .0001 to 8
gkampatt8 init      .003           ; Attack 8, .0001 to 8
gkampatt9 init      .003           ; Attack 9, .0001 to 8
gkampatt10 init      .003          ; Attack 10, .0001 to 8
gkampdec1 init      4.5            ; Decay 1, .001 to 30
gkampdec2 init      7.22           ; Decay 2, .001 to 30
gkampdec3 init      9.26           ; Decay 3, .001 to 30
gkampdec4 init      9.42           ; Decay 4, .001 to 30
gkampdec5 init      8.7            ; Decay 5, .001 to 30
gkampdec6 init      4.98           ; Decay 6, .001 to 30
gkampdec7 init      4.5            ; Decay 7, .001 to 30
gkampdec8 init      2.22           ; Decay 8, .001 to 30
gkampdec9 init      2.42           ; Decay 9, .001 to 30
gkampdec10 init      1.34          ; Decay 10, .001 to 30
gkamprel1 init      .3             ; Release 1, .001 to 8
gkamprel2 init      .4             ; Release 2, .001 to 8
gkamprel3 init      .5             ; Release 3, .001 to 8
gkamprel4 init      .32            ; Release 4, .001 to 8
gkamprel5 init      .25            ; Release 5, .001 to 8
gkamprel6 init      .1             ; Release 6, .001 to 8
gkamprel7 init      .04            ; Release 7, .001 to 8
gkamprel8 init      .02            ; Release 8, .001 to 8
gkamprel9 init      .01            ; Release 9, .001 to 8
gkamprel10 init      .005          ; Release 10, .001 to 8
; SET_INITIAL_VALUES  VALUE         | HANDLE

; INSTRUCTIONS AND INFO PANEL
; TEXT BOXES            TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

; END OF FLTK INTERFACE CODE
gisine    ftgen     0, 0, 4096, 10, 1 ; A SINE WAVE
          instr     1
kporttime linseg    0, 0.01, 0.05  ; PORTAMENTO TIME RAMPS UP QUICKLY FROM ZERO
iMIDIActiveValue =         1       ; IF MIDI ACTIVATED
iMIDIflag =         (p4 > 0 ? 1 : 0) ; IF FLTK ACTIVATED

icps      =         (p4 > 0 ? cpsmidinn(p4) : 220) ; READ MIDI PITCH VALUES - THIS VALUE CAN BE MAPPED TO GRAIN DENSITY AND/OR PITCH DEPENDING ON THE SETTING OF THE MIDI MAPPING SWITCHES
ivel      =         (p4 > 0 ? p5/127 : 1) ; READ NOTE VELOCITY. WILL BE WITHIN THE RANGE 0 AND 1
          if gkFLTK_MIDI==0&&iMIDIflag==0 then ; SENSE FLTK ON/OFF SWITCH & WHETHER THIS IS A MIDI NOTE ITS STATUS WILL BE IGNORED
          turnoff                  ; TURN OFF THIS INSTRUMENT IMMEDIATELY
          endif                    ; END OF THIS CONDITIONAL BRANCH
          if iMIDIflag==1 then     ; IF THIS IS A MIDI ACTIVATED NOTE...
kfund     =         icps           ; MAP MIDI NOTE VALUE TO WGUIDE1 FREQUENCY
kamp      =         gkamp * ivel
          else                     ; OTHERWISE...
kfund     portk     gkfund, kporttime ; SMOOTH VARIABLE CHANGES WITH PORTK
kamp      =         gkamp
          endif                    ; END OF THIS CONDITIONAL BRANCH
; AMPLITUDE ENVELOPES (WITH MIDI RELEASE SEGMENT)
aenv1     expsegr   .001, i(gkampatt1), 1.001, i(gkampdec1), .001, i(gkamprel1), .001
aenv2     expsegr   .001, i(gkampatt2), 1.001, i(gkampdec2), .001, i(gkamprel2), .001
aenv3     expsegr   .001, i(gkampatt3), 1.001, i(gkampdec3), .001, i(gkamprel3), .001
aenv4     expsegr   .001, i(gkampatt4), 1.001, i(gkampdec4), .001, i(gkamprel4), .001
aenv5     expsegr   .001, i(gkampatt5), 1.001, i(gkampdec5), .001, i(gkamprel5), .001
aenv6     expsegr   .001, i(gkampatt6), 1.001, i(gkampdec6), .001, i(gkamprel6), .001
aenv7     expsegr   .001, i(gkampatt7), 1.001, i(gkampdec7), .001, i(gkamprel7), .001
aenv8     expsegr   .001, i(gkampatt8), 1.001, i(gkampdec8), .001, i(gkamprel8), .001
aenv9     expsegr   .001, i(gkampatt9), 1.001, i(gkampdec9), .001, i(gkamprel9), .001
aenv10    expsegr   .001, i(gkampatt10), 1.001, i(gkampdec10), .001, i(gkamprel10), .001
; SEPARATE OSCILLATORS CREATE EACH OF THE PARTIALS (NOTE THAT FLTK VERTICAL SLIDERS ARE INVERTED TO ALLOW MINIMUM VALUES TO BE LOWEST ON THE SCREEN)
; OUTPUT  OPCODE AMPLITUDE                         | FREQUENCY    | FUNCTION_TABLE
apart1    oscili    kamp*(aenv1  - 0.001) * (1-gkPartAmp1), kfund*gkratio1, gisine
apart2    oscili    kamp*(aenv2  - 0.001) * (1-gkPartAmp2), kfund*gkratio2, gisine
apart3    oscili    kamp*(aenv3  - 0.001) * (1-gkPartAmp3), kfund*gkratio3, gisine
apart4    oscili    kamp*(aenv4  - 0.001) * (1-gkPartAmp4), kfund*gkratio4, gisine
apart5    oscili    kamp*(aenv5  - 0.001) * (1-gkPartAmp5), kfund*gkratio5, gisine
apart6    oscili    kamp*(aenv6  - 0.001) * (1-gkPartAmp6), kfund*gkratio6, gisine
apart7    oscili    kamp*(aenv7  - 0.001) * (1-gkPartAmp7), kfund*gkratio7, gisine
apart8    oscili    kamp*(aenv8  - 0.001) * (1-gkPartAmp8), kfund*gkratio8, gisine
apart9    oscili    kamp*(aenv9  - 0.001) * (1-gkPartAmp9), kfund*gkratio9, gisine
apart10   oscili    kamp*(aenv10 - 0.001) * (1-gkPartAmp10), kfund*gkratio10, gisine
; SUM THE 10 OSCILLATORS:
amix      sum       apart1, apart2, apart3, apart4, apart5, apart6, apart7, apart8, apart9, apart10
          outs      amix, amix     ; SEND MIXED SIGNAL TO THE OUTPUTS
          endin
</CsInstruments>
<CsScore>
; a MIDI keyboard can play instrument 1: p4 = MIDI key, p5 = velocity
i 1 0 14 0 0
</CsScore>
</CsoundSynthesizer>
