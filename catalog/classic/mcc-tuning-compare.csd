<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-tuning-compare.csd: Equal, Just, Pythagorean
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; FLTK INTERFACE CODE

; LABEL | WIDTH | HEIGHT | X | Y

; TEXT BOXES      TYPE | FONT | SIZE | WIDTH | HEIGHT | X |  Y

; FLlabel isize, ifont, ialign, ired, igreen, iblue

iwidth    =         80
iheight   =         50
itype     =         22
ix        =         50
iy        =         0
idur      =         3600

; SWITCHES                                 ON | OFF | TYPE  |  WIDTH | HEIGHT | X |    Y          | OPCODE | INS | STARTTIM | DUR   |  p4

; FLlabel isize, ifont, ialign, ired, igreen, iblue

gk1       init      0                          ; Partial strengths: C
gk2       init      0                          ; Partial strengths: C 2
gk3       init      0                          ; C
ix        =         ix + iwidth

; FLlabel isize, ifont, ialign, ired, igreen, iblue

gk4       init      0
gk5       init      0
gk6       init      0

; FLlabel isize, ifont, ialign, ired, igreen, iblue

ix        =         ix + iwidth
gk7       init      0                          ; Partial strengths: D
gk8       init      0                          ; Partial strengths: D 9/8
gk9       init      0                          ; D 9/8
ix        =         ix + iwidth

; FLlabel isize, ifont, ialign, ired, igreen, iblue

gk10      init      0
gk11      init      0
gk12      init      0
ix        =         ix + iwidth

; FLlabel isize, ifont, ialign, ired, igreen, iblue

gk13      init      0                          ; Partial strengths: E
gk14      init      0                          ; Partial strengths: E 5/4
gk15      init      0                          ; E 81/64
ix        =         ix + iwidth
gk16      init      0                          ; Partial strengths: F
gk17      init      0                          ; Partial strengths: F 4/3
gk18      init      0                          ; F 4/3
ix        =         ix + iwidth

; FLlabel isize, ifont, ialign, ired, igreen, iblue

gk19      init      0
gk20      init      0
gk21      init      0
ix        =         ix + iwidth

; FLlabel isize, ifont, ialign, ired, igreen, iblue

gk22      init      0                          ; Partial strengths: G
gk23      init      0                          ; Partial strengths: G 3/2
gk24      init      0                          ; G 3/2
ix        =         ix + iwidth

; FLlabel isize, ifont, ialign, ired, igreen, iblue

gk25      init      0
gk26      init      0
gk27      init      0
ix        =         ix + iwidth

; FLlabel isize, ifont, ialign, ired, igreen, iblue

gk28      init      0                          ; Partial strengths: A
gk29      init      0                          ; Partial strengths: A 5/3
gk30      init      0                          ; A 27/16
ix        =         ix + iwidth

; FLlabel isize, ifont, ialign, ired, igreen, iblue

gk31      init      0
gk32      init      0
gk33      init      0
ix        =         ix + iwidth

; FLlabel isize, ifont, ialign, ired, igreen, iblue

gk34      init      0                          ; Partial strengths: B
gk35      init      0                          ; Partial strengths: B 15/8
gk36      init      0                          ; B 243/128
ix        =         ix + iwidth
gk37      init      0                          ; Partial strengths: C 3
gk38      init      0                          ; Partial strengths: C 4
gk39      init      0                          ; C 2

; BORDERS    ITYPE, IFONT, ISIZE, IWIDTH, IHEIGHT, IX, IY

; GENERAL_TEXT_SETTINGS   SIZE | FONT |  ALIGN | RED | GREEN | BLUE

; BUTTON BANKS    TYPE | NUMX | NUMY | WIDTH | HEIGHT | X | Y | OPCODE | INS | STARTTIM | DUR
gkmode    init      0

; GENERAL_TEXT_SETTINGS   SIZE | FONT |  ALIGN | RED | GREEN | BLUE

; TEXT BOXES      TYPE | FONT | SIZE | WIDTH | HEIGHT | X |  Y

; PARTIAL STRENGTH SLIDERS

; BORDERS    ITYPE, IFONT, ISIZE, IWIDTH, IHEIGHT, IX, IY

; TEXT BOXES      TYPE | FONT | SIZE | WIDTH | HEIGHT | X |  Y

iheight   =         60
iwidth    =         25
ix        =         200
iy        =         185
itype     =         24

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

; SLIDERS       MIN  |   MAX | EXP | TYPE | DISP | WIDTH | HEIGHT | X | Y
gkGlobAmp init      0.7                        ; Global amplitude, 0 to 1

; INSTRUCTIONS AND INFO PANEL

; TEXT BOXES                                                                            TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

; ih    FLbox   "",  1,      5,     14,   1100,    20,     5,  40

; END OF FLTK INTERFACE CODE

gisine    ftgen     0, 0, 4096, 10, 1          ; A SINE WAVE
; FN_NUM | INIT_TIME | SIZE | GEN_ROUTINE | NUM_GRADES | REPEAT | BASE_FREQ | BASE_KEY_MIDI | TUNING_RATIOS:-0-|----1----|---2----|----3----|----4----|----5----|----6----|----7----|----8----|----9----|----10----|---11----|-12-|
gijust    ftgen     0, 0, 64, -2, 12, 2, 261.626, 60, 1, 16/15, 9/8, 6/5, 5/4, 4/3, 45/32, 3/2, 8/5, 5/3, 9/5, 15/8, 2 ; RATIOS FOR JUST INTONATION
gipyth    ftgen     0, 0, 64, -2, 12, 2, 261.626, 60, 1, 256/243, 9/8, 32/27, 81/64, 4/3, 729/512, 3/2, 128/81, 27/16, 16/9, 243/128, 2 ; RATIOS FOR PYTHAGOREAN TUNING

          instr     1                          ; MIDI ACTIVATED INSTRUMENT
icpsET    =         cpsmidinn(p4)              ; NOTE PITCH IN CYCLES PER SECOND (EQUALLY TEMPERED)
icpsJI    cpstuni   p4, gijust                 ; NOTE PITCH IN CYCLES PER SECOND (JUST INTONATION)
icpsPy    cpstuni   p4, gipyth                 ; NOTE PITCH IN CYCLES PER SECOND (PYTHAGOREAN)
          if gkmode==0 then                    ; IF 'EQUAL TEMPERAMENT' MIDI MODE HAS BEEN CHOSED...
kcps      =         icpsET                     ; kcps TAKES EQUALLY TEMPERED PITCH VALUE
          elseif gkmode==1 then                ; IF 'JUST INTONATION' MIDI MODE HAS BEEN CHOSED...
kcps      =         icpsJI                     ; kcps TAKES JUST INTONATION PITCH VALUE
          elseif gkmode==2 then                ; IF 'PYTHAGOREAN' MIDI MODE HAS BEEN CHOSED...
kcps      =         icpsPy                     ; kcps TAKES PYTHAGOREAN PITCH VALUE
          endif                                ; END OF CONDITIONAL BRANCHING
iporttime =         0.01                       ; PORTAMENTO TIME
kporttime linseg    0, iporttime, 1, 1, 1      ; CREATE A RAMPING UP FUNCTION FOR PORTAMENTO TIME
kamp1     portk     gkamp1, kporttime          ; APPLY PORTAMENTO SMOOTHING TO SLIDER VARIABLE
kamp2     portk     gkamp2, kporttime          ; APPLY PORTAMENTO SMOOTHING TO SLIDER VARIABLE
kamp3     portk     gkamp3, kporttime          ; APPLY PORTAMENTO SMOOTHING TO SLIDER VARIABLE
kamp4     portk     gkamp4, kporttime          ; APPLY PORTAMENTO SMOOTHING TO SLIDER VARIABLE
kamp5     portk     gkamp5, kporttime          ; APPLY PORTAMENTO SMOOTHING TO SLIDER VARIABLE
kamp6     portk     gkamp6, kporttime          ; APPLY PORTAMENTO SMOOTHING TO SLIDER VARIABLE
kamp7     portk     gkamp7, kporttime          ; APPLY PORTAMENTO SMOOTHING TO SLIDER VARIABLE
kamp8     portk     gkamp8, kporttime          ; APPLY PORTAMENTO SMOOTHING TO SLIDER VARIABLE
kamp9     portk     gkamp9, kporttime          ; APPLY PORTAMENTO SMOOTHING TO SLIDER VARIABLE
kamp10    portk     gkamp10, kporttime         ; APPLY PORTAMENTO SMOOTHING TO SLIDER VARIABLE
kamp11    portk     gkamp11, kporttime         ; APPLY PORTAMENTO SMOOTHING TO SLIDER VARIABLE
kamp12    portk     gkamp12, kporttime         ; APPLY PORTAMENTO SMOOTHING TO SLIDER VARIABLE
kamp13    portk     gkamp13, kporttime         ; APPLY PORTAMENTO SMOOTHING TO SLIDER VARIABLE
kamp14    portk     gkamp14, kporttime         ; APPLY PORTAMENTO SMOOTHING TO SLIDER VARIABLE
kamp15    portk     gkamp15, kporttime         ; APPLY PORTAMENTO SMOOTHING TO SLIDER VARIABLE
kamp16    portk     gkamp16, kporttime         ; APPLY PORTAMENTO SMOOTHING TO SLIDER VARIABLE

a1        oscili    1-kamp1, kcps, gisine      ; CREATE OSCILLATOR FOR PARTIAL OF ADDITIVE SYNTHESIS TONE
a2        oscili    1-kamp2, kcps*2, gisine    ; CREATE OSCILLATOR FOR PARTIAL OF ADDITIVE SYNTHESIS TONE
a3        oscili    1-kamp3, kcps*3, gisine    ; CREATE OSCILLATOR FOR PARTIAL OF ADDITIVE SYNTHESIS TONE
a4        oscili    1-kamp4, kcps*4, gisine    ; CREATE OSCILLATOR FOR PARTIAL OF ADDITIVE SYNTHESIS TONE
a5        oscili    1-kamp5, kcps*5, gisine    ; CREATE OSCILLATOR FOR PARTIAL OF ADDITIVE SYNTHESIS TONE
a6        oscili    1-kamp6, kcps*6, gisine    ; CREATE OSCILLATOR FOR PARTIAL OF ADDITIVE SYNTHESIS TONE
a7        oscili    1-kamp7, kcps*7, gisine    ; CREATE OSCILLATOR FOR PARTIAL OF ADDITIVE SYNTHESIS TONE
a8        oscili    1-kamp8, kcps*8, gisine    ; CREATE OSCILLATOR FOR PARTIAL OF ADDITIVE SYNTHESIS TONE
a9        oscili    1-kamp9, kcps*9, gisine    ; CREATE OSCILLATOR FOR PARTIAL OF ADDITIVE SYNTHESIS TONE
a10       oscili    1-kamp10, kcps*10, gisine  ; CREATE OSCILLATOR FOR PARTIAL OF ADDITIVE SYNTHESIS TONE
a11       oscili    1-kamp11, kcps*11, gisine  ; CREATE OSCILLATOR FOR PARTIAL OF ADDITIVE SYNTHESIS TONE
a12       oscili    1-kamp12, kcps*12, gisine  ; CREATE OSCILLATOR FOR PARTIAL OF ADDITIVE SYNTHESIS TONE
a13       oscili    1-kamp13, kcps*13, gisine  ; CREATE OSCILLATOR FOR PARTIAL OF ADDITIVE SYNTHESIS TONE
a14       oscili    1-kamp14, kcps*14, gisine  ; CREATE OSCILLATOR FOR PARTIAL OF ADDITIVE SYNTHESIS TONE
a15       oscili    1-kamp15, kcps*15, gisine  ; CREATE OSCILLATOR FOR PARTIAL OF ADDITIVE SYNTHESIS TONE
a16       oscili    1-kamp16, kcps*16, gisine  ; CREATE OSCILLATOR FOR PARTIAL OF ADDITIVE SYNTHESIS TONE
asig      sum       a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13, a14, a15, a16 ; SUM (MIX) ALL PARTIALS
aenv      expsegr   0.01, 0.001, 1, 0.05, 0.001 ; CREATE AN AMPLITUDE ENVELOPE WITH A RELEASE SEGMENT
asig      =         (asig*aenv*gkGlobAmp)/16   ; SCALE AUDIO SIGNAL USING GLOBAL AMPLITUDE SLIDER VARIABLE, AMPLITUDE ENVELOPE AND ACCORDING TO THE NUMBER OF PARTIALS PRESENT

          outs      asig, asig                 ; SEND AUDIO TO OUTPUTS
          endin

; CREATE A MACRO FOR FLTK INSTRUMENT TO REDUCE CODE REPETITION
; THIS MACRO WILL TAKE TWO INPUT ARGUMENTS FOR INSTRUMENT NUMBER AND A COUNTER THAT WILL RELATE TO THE NAMES OF THE VARIABLES OUTPUT BY FLTK BUTTONS

; EXECUTE MACRO FOR EACH FLTK BUTTON
          instr     101
          if gk1=0 then
          turnoff
          endif
icps      =         cpsoct(8) * p4

iporttime =         0.01
kporttime linseg    0, iporttime, iporttime, 1, iporttime
kamp1     portk     gkamp1, kporttime
kamp2     portk     gkamp2, kporttime
kamp3     portk     gkamp3, kporttime
kamp4     portk     gkamp4, kporttime
kamp5     portk     gkamp5, kporttime
kamp6     portk     gkamp6, kporttime
kamp7     portk     gkamp7, kporttime
kamp8     portk     gkamp8, kporttime
kamp9     portk     gkamp9, kporttime
kamp10    portk     gkamp10, kporttime
kamp11    portk     gkamp11, kporttime
kamp12    portk     gkamp12, kporttime
kamp13    portk     gkamp13, kporttime
kamp14    portk     gkamp14, kporttime
kamp15    portk     gkamp15, kporttime
kamp16    portk     gkamp16, kporttime

a1        oscili    1-kamp1, icps, gisine
a2        oscili    1-kamp2, icps*2, gisine
a3        oscili    1-kamp3, icps*3, gisine
a4        oscili    1-kamp4, icps*4, gisine
a5        oscili    1-kamp5, icps*5, gisine
a6        oscili    1-kamp6, icps*6, gisine
a7        oscili    1-kamp7, icps*7, gisine
a8        oscili    1-kamp8, icps*8, gisine
a9        oscili    1-kamp9, icps*9, gisine
a10       oscili    1-kamp10, icps*10, gisine
a11       oscili    1-kamp11, icps*11, gisine
a12       oscili    1-kamp12, icps*12, gisine
a13       oscili    1-kamp13, icps*13, gisine
a14       oscili    1-kamp14, icps*14, gisine
a15       oscili    1-kamp15, icps*15, gisine
a16       oscili    1-kamp16, icps*16, gisine
asig      sum       a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13, a14, a15, a16
aenv      expsegr   0.01, 0.001, 1, 0.05, 0.001
asig      =         (asig*aenv*gkGlobAmp)/16

          outs      asig, asig
          endin

          instr     102
          if gk2=0 then
          turnoff
          endif
icps      =         cpsoct(8) * p4

iporttime =         0.01
kporttime linseg    0, iporttime, iporttime, 1, iporttime
kamp1     portk     gkamp1, kporttime
kamp2     portk     gkamp2, kporttime
kamp3     portk     gkamp3, kporttime
kamp4     portk     gkamp4, kporttime
kamp5     portk     gkamp5, kporttime
kamp6     portk     gkamp6, kporttime
kamp7     portk     gkamp7, kporttime
kamp8     portk     gkamp8, kporttime
kamp9     portk     gkamp9, kporttime
kamp10    portk     gkamp10, kporttime
kamp11    portk     gkamp11, kporttime
kamp12    portk     gkamp12, kporttime
kamp13    portk     gkamp13, kporttime
kamp14    portk     gkamp14, kporttime
kamp15    portk     gkamp15, kporttime
kamp16    portk     gkamp16, kporttime

a1        oscili    1-kamp1, icps, gisine
a2        oscili    1-kamp2, icps*2, gisine
a3        oscili    1-kamp3, icps*3, gisine
a4        oscili    1-kamp4, icps*4, gisine
a5        oscili    1-kamp5, icps*5, gisine
a6        oscili    1-kamp6, icps*6, gisine
a7        oscili    1-kamp7, icps*7, gisine
a8        oscili    1-kamp8, icps*8, gisine
a9        oscili    1-kamp9, icps*9, gisine
a10       oscili    1-kamp10, icps*10, gisine
a11       oscili    1-kamp11, icps*11, gisine
a12       oscili    1-kamp12, icps*12, gisine
a13       oscili    1-kamp13, icps*13, gisine
a14       oscili    1-kamp14, icps*14, gisine
a15       oscili    1-kamp15, icps*15, gisine
a16       oscili    1-kamp16, icps*16, gisine
asig      sum       a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13, a14, a15, a16
aenv      expsegr   0.01, 0.001, 1, 0.05, 0.001
asig      =         (asig*aenv*gkGlobAmp)/16

          outs      asig, asig
          endin

          instr     103
          if gk3=0 then
          turnoff
          endif
icps      =         cpsoct(8) * p4

iporttime =         0.01
kporttime linseg    0, iporttime, iporttime, 1, iporttime
kamp1     portk     gkamp1, kporttime
kamp2     portk     gkamp2, kporttime
kamp3     portk     gkamp3, kporttime
kamp4     portk     gkamp4, kporttime
kamp5     portk     gkamp5, kporttime
kamp6     portk     gkamp6, kporttime
kamp7     portk     gkamp7, kporttime
kamp8     portk     gkamp8, kporttime
kamp9     portk     gkamp9, kporttime
kamp10    portk     gkamp10, kporttime
kamp11    portk     gkamp11, kporttime
kamp12    portk     gkamp12, kporttime
kamp13    portk     gkamp13, kporttime
kamp14    portk     gkamp14, kporttime
kamp15    portk     gkamp15, kporttime
kamp16    portk     gkamp16, kporttime

a1        oscili    1-kamp1, icps, gisine
a2        oscili    1-kamp2, icps*2, gisine
a3        oscili    1-kamp3, icps*3, gisine
a4        oscili    1-kamp4, icps*4, gisine
a5        oscili    1-kamp5, icps*5, gisine
a6        oscili    1-kamp6, icps*6, gisine
a7        oscili    1-kamp7, icps*7, gisine
a8        oscili    1-kamp8, icps*8, gisine
a9        oscili    1-kamp9, icps*9, gisine
a10       oscili    1-kamp10, icps*10, gisine
a11       oscili    1-kamp11, icps*11, gisine
a12       oscili    1-kamp12, icps*12, gisine
a13       oscili    1-kamp13, icps*13, gisine
a14       oscili    1-kamp14, icps*14, gisine
a15       oscili    1-kamp15, icps*15, gisine
a16       oscili    1-kamp16, icps*16, gisine
asig      sum       a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13, a14, a15, a16
aenv      expsegr   0.01, 0.001, 1, 0.05, 0.001
asig      =         (asig*aenv*gkGlobAmp)/16

          outs      asig, asig
          endin

          instr     104
          if gk4=0 then
          turnoff
          endif
icps      =         cpsoct(8) * p4

iporttime =         0.01
kporttime linseg    0, iporttime, iporttime, 1, iporttime
kamp1     portk     gkamp1, kporttime
kamp2     portk     gkamp2, kporttime
kamp3     portk     gkamp3, kporttime
kamp4     portk     gkamp4, kporttime
kamp5     portk     gkamp5, kporttime
kamp6     portk     gkamp6, kporttime
kamp7     portk     gkamp7, kporttime
kamp8     portk     gkamp8, kporttime
kamp9     portk     gkamp9, kporttime
kamp10    portk     gkamp10, kporttime
kamp11    portk     gkamp11, kporttime
kamp12    portk     gkamp12, kporttime
kamp13    portk     gkamp13, kporttime
kamp14    portk     gkamp14, kporttime
kamp15    portk     gkamp15, kporttime
kamp16    portk     gkamp16, kporttime

a1        oscili    1-kamp1, icps, gisine
a2        oscili    1-kamp2, icps*2, gisine
a3        oscili    1-kamp3, icps*3, gisine
a4        oscili    1-kamp4, icps*4, gisine
a5        oscili    1-kamp5, icps*5, gisine
a6        oscili    1-kamp6, icps*6, gisine
a7        oscili    1-kamp7, icps*7, gisine
a8        oscili    1-kamp8, icps*8, gisine
a9        oscili    1-kamp9, icps*9, gisine
a10       oscili    1-kamp10, icps*10, gisine
a11       oscili    1-kamp11, icps*11, gisine
a12       oscili    1-kamp12, icps*12, gisine
a13       oscili    1-kamp13, icps*13, gisine
a14       oscili    1-kamp14, icps*14, gisine
a15       oscili    1-kamp15, icps*15, gisine
a16       oscili    1-kamp16, icps*16, gisine
asig      sum       a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13, a14, a15, a16
aenv      expsegr   0.01, 0.001, 1, 0.05, 0.001
asig      =         (asig*aenv*gkGlobAmp)/16

          outs      asig, asig
          endin

          instr     105
          if gk5=0 then
          turnoff
          endif
icps      =         cpsoct(8) * p4

iporttime =         0.01
kporttime linseg    0, iporttime, iporttime, 1, iporttime
kamp1     portk     gkamp1, kporttime
kamp2     portk     gkamp2, kporttime
kamp3     portk     gkamp3, kporttime
kamp4     portk     gkamp4, kporttime
kamp5     portk     gkamp5, kporttime
kamp6     portk     gkamp6, kporttime
kamp7     portk     gkamp7, kporttime
kamp8     portk     gkamp8, kporttime
kamp9     portk     gkamp9, kporttime
kamp10    portk     gkamp10, kporttime
kamp11    portk     gkamp11, kporttime
kamp12    portk     gkamp12, kporttime
kamp13    portk     gkamp13, kporttime
kamp14    portk     gkamp14, kporttime
kamp15    portk     gkamp15, kporttime
kamp16    portk     gkamp16, kporttime

a1        oscili    1-kamp1, icps, gisine
a2        oscili    1-kamp2, icps*2, gisine
a3        oscili    1-kamp3, icps*3, gisine
a4        oscili    1-kamp4, icps*4, gisine
a5        oscili    1-kamp5, icps*5, gisine
a6        oscili    1-kamp6, icps*6, gisine
a7        oscili    1-kamp7, icps*7, gisine
a8        oscili    1-kamp8, icps*8, gisine
a9        oscili    1-kamp9, icps*9, gisine
a10       oscili    1-kamp10, icps*10, gisine
a11       oscili    1-kamp11, icps*11, gisine
a12       oscili    1-kamp12, icps*12, gisine
a13       oscili    1-kamp13, icps*13, gisine
a14       oscili    1-kamp14, icps*14, gisine
a15       oscili    1-kamp15, icps*15, gisine
a16       oscili    1-kamp16, icps*16, gisine
asig      sum       a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13, a14, a15, a16
aenv      expsegr   0.01, 0.001, 1, 0.05, 0.001
asig      =         (asig*aenv*gkGlobAmp)/16

          outs      asig, asig
          endin

          instr     106
          if gk6=0 then
          turnoff
          endif
icps      =         cpsoct(8) * p4

iporttime =         0.01
kporttime linseg    0, iporttime, iporttime, 1, iporttime
kamp1     portk     gkamp1, kporttime
kamp2     portk     gkamp2, kporttime
kamp3     portk     gkamp3, kporttime
kamp4     portk     gkamp4, kporttime
kamp5     portk     gkamp5, kporttime
kamp6     portk     gkamp6, kporttime
kamp7     portk     gkamp7, kporttime
kamp8     portk     gkamp8, kporttime
kamp9     portk     gkamp9, kporttime
kamp10    portk     gkamp10, kporttime
kamp11    portk     gkamp11, kporttime
kamp12    portk     gkamp12, kporttime
kamp13    portk     gkamp13, kporttime
kamp14    portk     gkamp14, kporttime
kamp15    portk     gkamp15, kporttime
kamp16    portk     gkamp16, kporttime

a1        oscili    1-kamp1, icps, gisine
a2        oscili    1-kamp2, icps*2, gisine
a3        oscili    1-kamp3, icps*3, gisine
a4        oscili    1-kamp4, icps*4, gisine
a5        oscili    1-kamp5, icps*5, gisine
a6        oscili    1-kamp6, icps*6, gisine
a7        oscili    1-kamp7, icps*7, gisine
a8        oscili    1-kamp8, icps*8, gisine
a9        oscili    1-kamp9, icps*9, gisine
a10       oscili    1-kamp10, icps*10, gisine
a11       oscili    1-kamp11, icps*11, gisine
a12       oscili    1-kamp12, icps*12, gisine
a13       oscili    1-kamp13, icps*13, gisine
a14       oscili    1-kamp14, icps*14, gisine
a15       oscili    1-kamp15, icps*15, gisine
a16       oscili    1-kamp16, icps*16, gisine
asig      sum       a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13, a14, a15, a16
aenv      expsegr   0.01, 0.001, 1, 0.05, 0.001
asig      =         (asig*aenv*gkGlobAmp)/16

          outs      asig, asig
          endin

          instr     107
          if gk7=0 then
          turnoff
          endif
icps      =         cpsoct(8) * p4

iporttime =         0.01
kporttime linseg    0, iporttime, iporttime, 1, iporttime
kamp1     portk     gkamp1, kporttime
kamp2     portk     gkamp2, kporttime
kamp3     portk     gkamp3, kporttime
kamp4     portk     gkamp4, kporttime
kamp5     portk     gkamp5, kporttime
kamp6     portk     gkamp6, kporttime
kamp7     portk     gkamp7, kporttime
kamp8     portk     gkamp8, kporttime
kamp9     portk     gkamp9, kporttime
kamp10    portk     gkamp10, kporttime
kamp11    portk     gkamp11, kporttime
kamp12    portk     gkamp12, kporttime
kamp13    portk     gkamp13, kporttime
kamp14    portk     gkamp14, kporttime
kamp15    portk     gkamp15, kporttime
kamp16    portk     gkamp16, kporttime

a1        oscili    1-kamp1, icps, gisine
a2        oscili    1-kamp2, icps*2, gisine
a3        oscili    1-kamp3, icps*3, gisine
a4        oscili    1-kamp4, icps*4, gisine
a5        oscili    1-kamp5, icps*5, gisine
a6        oscili    1-kamp6, icps*6, gisine
a7        oscili    1-kamp7, icps*7, gisine
a8        oscili    1-kamp8, icps*8, gisine
a9        oscili    1-kamp9, icps*9, gisine
a10       oscili    1-kamp10, icps*10, gisine
a11       oscili    1-kamp11, icps*11, gisine
a12       oscili    1-kamp12, icps*12, gisine
a13       oscili    1-kamp13, icps*13, gisine
a14       oscili    1-kamp14, icps*14, gisine
a15       oscili    1-kamp15, icps*15, gisine
a16       oscili    1-kamp16, icps*16, gisine
asig      sum       a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13, a14, a15, a16
aenv      expsegr   0.01, 0.001, 1, 0.05, 0.001
asig      =         (asig*aenv*gkGlobAmp)/16

          outs      asig, asig
          endin

          instr     108
          if gk8=0 then
          turnoff
          endif
icps      =         cpsoct(8) * p4

iporttime =         0.01
kporttime linseg    0, iporttime, iporttime, 1, iporttime
kamp1     portk     gkamp1, kporttime
kamp2     portk     gkamp2, kporttime
kamp3     portk     gkamp3, kporttime
kamp4     portk     gkamp4, kporttime
kamp5     portk     gkamp5, kporttime
kamp6     portk     gkamp6, kporttime
kamp7     portk     gkamp7, kporttime
kamp8     portk     gkamp8, kporttime
kamp9     portk     gkamp9, kporttime
kamp10    portk     gkamp10, kporttime
kamp11    portk     gkamp11, kporttime
kamp12    portk     gkamp12, kporttime
kamp13    portk     gkamp13, kporttime
kamp14    portk     gkamp14, kporttime
kamp15    portk     gkamp15, kporttime
kamp16    portk     gkamp16, kporttime

a1        oscili    1-kamp1, icps, gisine
a2        oscili    1-kamp2, icps*2, gisine
a3        oscili    1-kamp3, icps*3, gisine
a4        oscili    1-kamp4, icps*4, gisine
a5        oscili    1-kamp5, icps*5, gisine
a6        oscili    1-kamp6, icps*6, gisine
a7        oscili    1-kamp7, icps*7, gisine
a8        oscili    1-kamp8, icps*8, gisine
a9        oscili    1-kamp9, icps*9, gisine
a10       oscili    1-kamp10, icps*10, gisine
a11       oscili    1-kamp11, icps*11, gisine
a12       oscili    1-kamp12, icps*12, gisine
a13       oscili    1-kamp13, icps*13, gisine
a14       oscili    1-kamp14, icps*14, gisine
a15       oscili    1-kamp15, icps*15, gisine
a16       oscili    1-kamp16, icps*16, gisine
asig      sum       a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13, a14, a15, a16
aenv      expsegr   0.01, 0.001, 1, 0.05, 0.001
asig      =         (asig*aenv*gkGlobAmp)/16

          outs      asig, asig
          endin

          instr     109
          if gk9=0 then
          turnoff
          endif
icps      =         cpsoct(8) * p4

iporttime =         0.01
kporttime linseg    0, iporttime, iporttime, 1, iporttime
kamp1     portk     gkamp1, kporttime
kamp2     portk     gkamp2, kporttime
kamp3     portk     gkamp3, kporttime
kamp4     portk     gkamp4, kporttime
kamp5     portk     gkamp5, kporttime
kamp6     portk     gkamp6, kporttime
kamp7     portk     gkamp7, kporttime
kamp8     portk     gkamp8, kporttime
kamp9     portk     gkamp9, kporttime
kamp10    portk     gkamp10, kporttime
kamp11    portk     gkamp11, kporttime
kamp12    portk     gkamp12, kporttime
kamp13    portk     gkamp13, kporttime
kamp14    portk     gkamp14, kporttime
kamp15    portk     gkamp15, kporttime
kamp16    portk     gkamp16, kporttime

a1        oscili    1-kamp1, icps, gisine
a2        oscili    1-kamp2, icps*2, gisine
a3        oscili    1-kamp3, icps*3, gisine
a4        oscili    1-kamp4, icps*4, gisine
a5        oscili    1-kamp5, icps*5, gisine
a6        oscili    1-kamp6, icps*6, gisine
a7        oscili    1-kamp7, icps*7, gisine
a8        oscili    1-kamp8, icps*8, gisine
a9        oscili    1-kamp9, icps*9, gisine
a10       oscili    1-kamp10, icps*10, gisine
a11       oscili    1-kamp11, icps*11, gisine
a12       oscili    1-kamp12, icps*12, gisine
a13       oscili    1-kamp13, icps*13, gisine
a14       oscili    1-kamp14, icps*14, gisine
a15       oscili    1-kamp15, icps*15, gisine
a16       oscili    1-kamp16, icps*16, gisine
asig      sum       a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13, a14, a15, a16
aenv      expsegr   0.01, 0.001, 1, 0.05, 0.001
asig      =         (asig*aenv*gkGlobAmp)/16

          outs      asig, asig
          endin

          instr     110
          if gk10=0 then
          turnoff
          endif
icps      =         cpsoct(8) * p4

iporttime =         0.01
kporttime linseg    0, iporttime, iporttime, 1, iporttime
kamp1     portk     gkamp1, kporttime
kamp2     portk     gkamp2, kporttime
kamp3     portk     gkamp3, kporttime
kamp4     portk     gkamp4, kporttime
kamp5     portk     gkamp5, kporttime
kamp6     portk     gkamp6, kporttime
kamp7     portk     gkamp7, kporttime
kamp8     portk     gkamp8, kporttime
kamp9     portk     gkamp9, kporttime
kamp10    portk     gkamp10, kporttime
kamp11    portk     gkamp11, kporttime
kamp12    portk     gkamp12, kporttime
kamp13    portk     gkamp13, kporttime
kamp14    portk     gkamp14, kporttime
kamp15    portk     gkamp15, kporttime
kamp16    portk     gkamp16, kporttime

a1        oscili    1-kamp1, icps, gisine
a2        oscili    1-kamp2, icps*2, gisine
a3        oscili    1-kamp3, icps*3, gisine
a4        oscili    1-kamp4, icps*4, gisine
a5        oscili    1-kamp5, icps*5, gisine
a6        oscili    1-kamp6, icps*6, gisine
a7        oscili    1-kamp7, icps*7, gisine
a8        oscili    1-kamp8, icps*8, gisine
a9        oscili    1-kamp9, icps*9, gisine
a10       oscili    1-kamp10, icps*10, gisine
a11       oscili    1-kamp11, icps*11, gisine
a12       oscili    1-kamp12, icps*12, gisine
a13       oscili    1-kamp13, icps*13, gisine
a14       oscili    1-kamp14, icps*14, gisine
a15       oscili    1-kamp15, icps*15, gisine
a16       oscili    1-kamp16, icps*16, gisine
asig      sum       a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13, a14, a15, a16
aenv      expsegr   0.01, 0.001, 1, 0.05, 0.001
asig      =         (asig*aenv*gkGlobAmp)/16

          outs      asig, asig
          endin

          instr     111
          if gk11=0 then
          turnoff
          endif
icps      =         cpsoct(8) * p4

iporttime =         0.01
kporttime linseg    0, iporttime, iporttime, 1, iporttime
kamp1     portk     gkamp1, kporttime
kamp2     portk     gkamp2, kporttime
kamp3     portk     gkamp3, kporttime
kamp4     portk     gkamp4, kporttime
kamp5     portk     gkamp5, kporttime
kamp6     portk     gkamp6, kporttime
kamp7     portk     gkamp7, kporttime
kamp8     portk     gkamp8, kporttime
kamp9     portk     gkamp9, kporttime
kamp10    portk     gkamp10, kporttime
kamp11    portk     gkamp11, kporttime
kamp12    portk     gkamp12, kporttime
kamp13    portk     gkamp13, kporttime
kamp14    portk     gkamp14, kporttime
kamp15    portk     gkamp15, kporttime
kamp16    portk     gkamp16, kporttime

a1        oscili    1-kamp1, icps, gisine
a2        oscili    1-kamp2, icps*2, gisine
a3        oscili    1-kamp3, icps*3, gisine
a4        oscili    1-kamp4, icps*4, gisine
a5        oscili    1-kamp5, icps*5, gisine
a6        oscili    1-kamp6, icps*6, gisine
a7        oscili    1-kamp7, icps*7, gisine
a8        oscili    1-kamp8, icps*8, gisine
a9        oscili    1-kamp9, icps*9, gisine
a10       oscili    1-kamp10, icps*10, gisine
a11       oscili    1-kamp11, icps*11, gisine
a12       oscili    1-kamp12, icps*12, gisine
a13       oscili    1-kamp13, icps*13, gisine
a14       oscili    1-kamp14, icps*14, gisine
a15       oscili    1-kamp15, icps*15, gisine
a16       oscili    1-kamp16, icps*16, gisine
asig      sum       a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13, a14, a15, a16
aenv      expsegr   0.01, 0.001, 1, 0.05, 0.001
asig      =         (asig*aenv*gkGlobAmp)/16

          outs      asig, asig
          endin

          instr     112
          if gk12=0 then
          turnoff
          endif
icps      =         cpsoct(8) * p4

iporttime =         0.01
kporttime linseg    0, iporttime, iporttime, 1, iporttime
kamp1     portk     gkamp1, kporttime
kamp2     portk     gkamp2, kporttime
kamp3     portk     gkamp3, kporttime
kamp4     portk     gkamp4, kporttime
kamp5     portk     gkamp5, kporttime
kamp6     portk     gkamp6, kporttime
kamp7     portk     gkamp7, kporttime
kamp8     portk     gkamp8, kporttime
kamp9     portk     gkamp9, kporttime
kamp10    portk     gkamp10, kporttime
kamp11    portk     gkamp11, kporttime
kamp12    portk     gkamp12, kporttime
kamp13    portk     gkamp13, kporttime
kamp14    portk     gkamp14, kporttime
kamp15    portk     gkamp15, kporttime
kamp16    portk     gkamp16, kporttime

a1        oscili    1-kamp1, icps, gisine
a2        oscili    1-kamp2, icps*2, gisine
a3        oscili    1-kamp3, icps*3, gisine
a4        oscili    1-kamp4, icps*4, gisine
a5        oscili    1-kamp5, icps*5, gisine
a6        oscili    1-kamp6, icps*6, gisine
a7        oscili    1-kamp7, icps*7, gisine
a8        oscili    1-kamp8, icps*8, gisine
a9        oscili    1-kamp9, icps*9, gisine
a10       oscili    1-kamp10, icps*10, gisine
a11       oscili    1-kamp11, icps*11, gisine
a12       oscili    1-kamp12, icps*12, gisine
a13       oscili    1-kamp13, icps*13, gisine
a14       oscili    1-kamp14, icps*14, gisine
a15       oscili    1-kamp15, icps*15, gisine
a16       oscili    1-kamp16, icps*16, gisine
asig      sum       a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13, a14, a15, a16
aenv      expsegr   0.01, 0.001, 1, 0.05, 0.001
asig      =         (asig*aenv*gkGlobAmp)/16

          outs      asig, asig
          endin

          instr     113
          if gk13=0 then
          turnoff
          endif
icps      =         cpsoct(8) * p4

iporttime =         0.01
kporttime linseg    0, iporttime, iporttime, 1, iporttime
kamp1     portk     gkamp1, kporttime
kamp2     portk     gkamp2, kporttime
kamp3     portk     gkamp3, kporttime
kamp4     portk     gkamp4, kporttime
kamp5     portk     gkamp5, kporttime
kamp6     portk     gkamp6, kporttime
kamp7     portk     gkamp7, kporttime
kamp8     portk     gkamp8, kporttime
kamp9     portk     gkamp9, kporttime
kamp10    portk     gkamp10, kporttime
kamp11    portk     gkamp11, kporttime
kamp12    portk     gkamp12, kporttime
kamp13    portk     gkamp13, kporttime
kamp14    portk     gkamp14, kporttime
kamp15    portk     gkamp15, kporttime
kamp16    portk     gkamp16, kporttime

a1        oscili    1-kamp1, icps, gisine
a2        oscili    1-kamp2, icps*2, gisine
a3        oscili    1-kamp3, icps*3, gisine
a4        oscili    1-kamp4, icps*4, gisine
a5        oscili    1-kamp5, icps*5, gisine
a6        oscili    1-kamp6, icps*6, gisine
a7        oscili    1-kamp7, icps*7, gisine
a8        oscili    1-kamp8, icps*8, gisine
a9        oscili    1-kamp9, icps*9, gisine
a10       oscili    1-kamp10, icps*10, gisine
a11       oscili    1-kamp11, icps*11, gisine
a12       oscili    1-kamp12, icps*12, gisine
a13       oscili    1-kamp13, icps*13, gisine
a14       oscili    1-kamp14, icps*14, gisine
a15       oscili    1-kamp15, icps*15, gisine
a16       oscili    1-kamp16, icps*16, gisine
asig      sum       a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13, a14, a15, a16
aenv      expsegr   0.01, 0.001, 1, 0.05, 0.001
asig      =         (asig*aenv*gkGlobAmp)/16

          outs      asig, asig
          endin

          instr     114
          if gk14=0 then
          turnoff
          endif
icps      =         cpsoct(8) * p4

iporttime =         0.01
kporttime linseg    0, iporttime, iporttime, 1, iporttime
kamp1     portk     gkamp1, kporttime
kamp2     portk     gkamp2, kporttime
kamp3     portk     gkamp3, kporttime
kamp4     portk     gkamp4, kporttime
kamp5     portk     gkamp5, kporttime
kamp6     portk     gkamp6, kporttime
kamp7     portk     gkamp7, kporttime
kamp8     portk     gkamp8, kporttime
kamp9     portk     gkamp9, kporttime
kamp10    portk     gkamp10, kporttime
kamp11    portk     gkamp11, kporttime
kamp12    portk     gkamp12, kporttime
kamp13    portk     gkamp13, kporttime
kamp14    portk     gkamp14, kporttime
kamp15    portk     gkamp15, kporttime
kamp16    portk     gkamp16, kporttime

a1        oscili    1-kamp1, icps, gisine
a2        oscili    1-kamp2, icps*2, gisine
a3        oscili    1-kamp3, icps*3, gisine
a4        oscili    1-kamp4, icps*4, gisine
a5        oscili    1-kamp5, icps*5, gisine
a6        oscili    1-kamp6, icps*6, gisine
a7        oscili    1-kamp7, icps*7, gisine
a8        oscili    1-kamp8, icps*8, gisine
a9        oscili    1-kamp9, icps*9, gisine
a10       oscili    1-kamp10, icps*10, gisine
a11       oscili    1-kamp11, icps*11, gisine
a12       oscili    1-kamp12, icps*12, gisine
a13       oscili    1-kamp13, icps*13, gisine
a14       oscili    1-kamp14, icps*14, gisine
a15       oscili    1-kamp15, icps*15, gisine
a16       oscili    1-kamp16, icps*16, gisine
asig      sum       a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13, a14, a15, a16
aenv      expsegr   0.01, 0.001, 1, 0.05, 0.001
asig      =         (asig*aenv*gkGlobAmp)/16

          outs      asig, asig
          endin

          instr     115
          if gk15=0 then
          turnoff
          endif
icps      =         cpsoct(8) * p4

iporttime =         0.01
kporttime linseg    0, iporttime, iporttime, 1, iporttime
kamp1     portk     gkamp1, kporttime
kamp2     portk     gkamp2, kporttime
kamp3     portk     gkamp3, kporttime
kamp4     portk     gkamp4, kporttime
kamp5     portk     gkamp5, kporttime
kamp6     portk     gkamp6, kporttime
kamp7     portk     gkamp7, kporttime
kamp8     portk     gkamp8, kporttime
kamp9     portk     gkamp9, kporttime
kamp10    portk     gkamp10, kporttime
kamp11    portk     gkamp11, kporttime
kamp12    portk     gkamp12, kporttime
kamp13    portk     gkamp13, kporttime
kamp14    portk     gkamp14, kporttime
kamp15    portk     gkamp15, kporttime
kamp16    portk     gkamp16, kporttime

a1        oscili    1-kamp1, icps, gisine
a2        oscili    1-kamp2, icps*2, gisine
a3        oscili    1-kamp3, icps*3, gisine
a4        oscili    1-kamp4, icps*4, gisine
a5        oscili    1-kamp5, icps*5, gisine
a6        oscili    1-kamp6, icps*6, gisine
a7        oscili    1-kamp7, icps*7, gisine
a8        oscili    1-kamp8, icps*8, gisine
a9        oscili    1-kamp9, icps*9, gisine
a10       oscili    1-kamp10, icps*10, gisine
a11       oscili    1-kamp11, icps*11, gisine
a12       oscili    1-kamp12, icps*12, gisine
a13       oscili    1-kamp13, icps*13, gisine
a14       oscili    1-kamp14, icps*14, gisine
a15       oscili    1-kamp15, icps*15, gisine
a16       oscili    1-kamp16, icps*16, gisine
asig      sum       a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13, a14, a15, a16
aenv      expsegr   0.01, 0.001, 1, 0.05, 0.001
asig      =         (asig*aenv*gkGlobAmp)/16

          outs      asig, asig
          endin

          instr     116
          if gk16=0 then
          turnoff
          endif
icps      =         cpsoct(8) * p4

iporttime =         0.01
kporttime linseg    0, iporttime, iporttime, 1, iporttime
kamp1     portk     gkamp1, kporttime
kamp2     portk     gkamp2, kporttime
kamp3     portk     gkamp3, kporttime
kamp4     portk     gkamp4, kporttime
kamp5     portk     gkamp5, kporttime
kamp6     portk     gkamp6, kporttime
kamp7     portk     gkamp7, kporttime
kamp8     portk     gkamp8, kporttime
kamp9     portk     gkamp9, kporttime
kamp10    portk     gkamp10, kporttime
kamp11    portk     gkamp11, kporttime
kamp12    portk     gkamp12, kporttime
kamp13    portk     gkamp13, kporttime
kamp14    portk     gkamp14, kporttime
kamp15    portk     gkamp15, kporttime
kamp16    portk     gkamp16, kporttime

a1        oscili    1-kamp1, icps, gisine
a2        oscili    1-kamp2, icps*2, gisine
a3        oscili    1-kamp3, icps*3, gisine
a4        oscili    1-kamp4, icps*4, gisine
a5        oscili    1-kamp5, icps*5, gisine
a6        oscili    1-kamp6, icps*6, gisine
a7        oscili    1-kamp7, icps*7, gisine
a8        oscili    1-kamp8, icps*8, gisine
a9        oscili    1-kamp9, icps*9, gisine
a10       oscili    1-kamp10, icps*10, gisine
a11       oscili    1-kamp11, icps*11, gisine
a12       oscili    1-kamp12, icps*12, gisine
a13       oscili    1-kamp13, icps*13, gisine
a14       oscili    1-kamp14, icps*14, gisine
a15       oscili    1-kamp15, icps*15, gisine
a16       oscili    1-kamp16, icps*16, gisine
asig      sum       a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13, a14, a15, a16
aenv      expsegr   0.01, 0.001, 1, 0.05, 0.001
asig      =         (asig*aenv*gkGlobAmp)/16

          outs      asig, asig
          endin

          instr     117
          if gk17=0 then
          turnoff
          endif
icps      =         cpsoct(8) * p4

iporttime =         0.01
kporttime linseg    0, iporttime, iporttime, 1, iporttime
kamp1     portk     gkamp1, kporttime
kamp2     portk     gkamp2, kporttime
kamp3     portk     gkamp3, kporttime
kamp4     portk     gkamp4, kporttime
kamp5     portk     gkamp5, kporttime
kamp6     portk     gkamp6, kporttime
kamp7     portk     gkamp7, kporttime
kamp8     portk     gkamp8, kporttime
kamp9     portk     gkamp9, kporttime
kamp10    portk     gkamp10, kporttime
kamp11    portk     gkamp11, kporttime
kamp12    portk     gkamp12, kporttime
kamp13    portk     gkamp13, kporttime
kamp14    portk     gkamp14, kporttime
kamp15    portk     gkamp15, kporttime
kamp16    portk     gkamp16, kporttime

a1        oscili    1-kamp1, icps, gisine
a2        oscili    1-kamp2, icps*2, gisine
a3        oscili    1-kamp3, icps*3, gisine
a4        oscili    1-kamp4, icps*4, gisine
a5        oscili    1-kamp5, icps*5, gisine
a6        oscili    1-kamp6, icps*6, gisine
a7        oscili    1-kamp7, icps*7, gisine
a8        oscili    1-kamp8, icps*8, gisine
a9        oscili    1-kamp9, icps*9, gisine
a10       oscili    1-kamp10, icps*10, gisine
a11       oscili    1-kamp11, icps*11, gisine
a12       oscili    1-kamp12, icps*12, gisine
a13       oscili    1-kamp13, icps*13, gisine
a14       oscili    1-kamp14, icps*14, gisine
a15       oscili    1-kamp15, icps*15, gisine
a16       oscili    1-kamp16, icps*16, gisine
asig      sum       a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13, a14, a15, a16
aenv      expsegr   0.01, 0.001, 1, 0.05, 0.001
asig      =         (asig*aenv*gkGlobAmp)/16

          outs      asig, asig
          endin

          instr     118
          if gk18=0 then
          turnoff
          endif
icps      =         cpsoct(8) * p4

iporttime =         0.01
kporttime linseg    0, iporttime, iporttime, 1, iporttime
kamp1     portk     gkamp1, kporttime
kamp2     portk     gkamp2, kporttime
kamp3     portk     gkamp3, kporttime
kamp4     portk     gkamp4, kporttime
kamp5     portk     gkamp5, kporttime
kamp6     portk     gkamp6, kporttime
kamp7     portk     gkamp7, kporttime
kamp8     portk     gkamp8, kporttime
kamp9     portk     gkamp9, kporttime
kamp10    portk     gkamp10, kporttime
kamp11    portk     gkamp11, kporttime
kamp12    portk     gkamp12, kporttime
kamp13    portk     gkamp13, kporttime
kamp14    portk     gkamp14, kporttime
kamp15    portk     gkamp15, kporttime
kamp16    portk     gkamp16, kporttime

a1        oscili    1-kamp1, icps, gisine
a2        oscili    1-kamp2, icps*2, gisine
a3        oscili    1-kamp3, icps*3, gisine
a4        oscili    1-kamp4, icps*4, gisine
a5        oscili    1-kamp5, icps*5, gisine
a6        oscili    1-kamp6, icps*6, gisine
a7        oscili    1-kamp7, icps*7, gisine
a8        oscili    1-kamp8, icps*8, gisine
a9        oscili    1-kamp9, icps*9, gisine
a10       oscili    1-kamp10, icps*10, gisine
a11       oscili    1-kamp11, icps*11, gisine
a12       oscili    1-kamp12, icps*12, gisine
a13       oscili    1-kamp13, icps*13, gisine
a14       oscili    1-kamp14, icps*14, gisine
a15       oscili    1-kamp15, icps*15, gisine
a16       oscili    1-kamp16, icps*16, gisine
asig      sum       a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13, a14, a15, a16
aenv      expsegr   0.01, 0.001, 1, 0.05, 0.001
asig      =         (asig*aenv*gkGlobAmp)/16

          outs      asig, asig
          endin

          instr     119
          if gk19=0 then
          turnoff
          endif
icps      =         cpsoct(8) * p4

iporttime =         0.01
kporttime linseg    0, iporttime, iporttime, 1, iporttime
kamp1     portk     gkamp1, kporttime
kamp2     portk     gkamp2, kporttime
kamp3     portk     gkamp3, kporttime
kamp4     portk     gkamp4, kporttime
kamp5     portk     gkamp5, kporttime
kamp6     portk     gkamp6, kporttime
kamp7     portk     gkamp7, kporttime
kamp8     portk     gkamp8, kporttime
kamp9     portk     gkamp9, kporttime
kamp10    portk     gkamp10, kporttime
kamp11    portk     gkamp11, kporttime
kamp12    portk     gkamp12, kporttime
kamp13    portk     gkamp13, kporttime
kamp14    portk     gkamp14, kporttime
kamp15    portk     gkamp15, kporttime
kamp16    portk     gkamp16, kporttime

a1        oscili    1-kamp1, icps, gisine
a2        oscili    1-kamp2, icps*2, gisine
a3        oscili    1-kamp3, icps*3, gisine
a4        oscili    1-kamp4, icps*4, gisine
a5        oscili    1-kamp5, icps*5, gisine
a6        oscili    1-kamp6, icps*6, gisine
a7        oscili    1-kamp7, icps*7, gisine
a8        oscili    1-kamp8, icps*8, gisine
a9        oscili    1-kamp9, icps*9, gisine
a10       oscili    1-kamp10, icps*10, gisine
a11       oscili    1-kamp11, icps*11, gisine
a12       oscili    1-kamp12, icps*12, gisine
a13       oscili    1-kamp13, icps*13, gisine
a14       oscili    1-kamp14, icps*14, gisine
a15       oscili    1-kamp15, icps*15, gisine
a16       oscili    1-kamp16, icps*16, gisine
asig      sum       a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13, a14, a15, a16
aenv      expsegr   0.01, 0.001, 1, 0.05, 0.001
asig      =         (asig*aenv*gkGlobAmp)/16

          outs      asig, asig
          endin

          instr     120
          if gk20=0 then
          turnoff
          endif
icps      =         cpsoct(8) * p4

iporttime =         0.01
kporttime linseg    0, iporttime, iporttime, 1, iporttime
kamp1     portk     gkamp1, kporttime
kamp2     portk     gkamp2, kporttime
kamp3     portk     gkamp3, kporttime
kamp4     portk     gkamp4, kporttime
kamp5     portk     gkamp5, kporttime
kamp6     portk     gkamp6, kporttime
kamp7     portk     gkamp7, kporttime
kamp8     portk     gkamp8, kporttime
kamp9     portk     gkamp9, kporttime
kamp10    portk     gkamp10, kporttime
kamp11    portk     gkamp11, kporttime
kamp12    portk     gkamp12, kporttime
kamp13    portk     gkamp13, kporttime
kamp14    portk     gkamp14, kporttime
kamp15    portk     gkamp15, kporttime
kamp16    portk     gkamp16, kporttime

a1        oscili    1-kamp1, icps, gisine
a2        oscili    1-kamp2, icps*2, gisine
a3        oscili    1-kamp3, icps*3, gisine
a4        oscili    1-kamp4, icps*4, gisine
a5        oscili    1-kamp5, icps*5, gisine
a6        oscili    1-kamp6, icps*6, gisine
a7        oscili    1-kamp7, icps*7, gisine
a8        oscili    1-kamp8, icps*8, gisine
a9        oscili    1-kamp9, icps*9, gisine
a10       oscili    1-kamp10, icps*10, gisine
a11       oscili    1-kamp11, icps*11, gisine
a12       oscili    1-kamp12, icps*12, gisine
a13       oscili    1-kamp13, icps*13, gisine
a14       oscili    1-kamp14, icps*14, gisine
a15       oscili    1-kamp15, icps*15, gisine
a16       oscili    1-kamp16, icps*16, gisine
asig      sum       a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13, a14, a15, a16
aenv      expsegr   0.01, 0.001, 1, 0.05, 0.001
asig      =         (asig*aenv*gkGlobAmp)/16

          outs      asig, asig
          endin

          instr     121
          if gk21=0 then
          turnoff
          endif
icps      =         cpsoct(8) * p4

iporttime =         0.01
kporttime linseg    0, iporttime, iporttime, 1, iporttime
kamp1     portk     gkamp1, kporttime
kamp2     portk     gkamp2, kporttime
kamp3     portk     gkamp3, kporttime
kamp4     portk     gkamp4, kporttime
kamp5     portk     gkamp5, kporttime
kamp6     portk     gkamp6, kporttime
kamp7     portk     gkamp7, kporttime
kamp8     portk     gkamp8, kporttime
kamp9     portk     gkamp9, kporttime
kamp10    portk     gkamp10, kporttime
kamp11    portk     gkamp11, kporttime
kamp12    portk     gkamp12, kporttime
kamp13    portk     gkamp13, kporttime
kamp14    portk     gkamp14, kporttime
kamp15    portk     gkamp15, kporttime
kamp16    portk     gkamp16, kporttime

a1        oscili    1-kamp1, icps, gisine
a2        oscili    1-kamp2, icps*2, gisine
a3        oscili    1-kamp3, icps*3, gisine
a4        oscili    1-kamp4, icps*4, gisine
a5        oscili    1-kamp5, icps*5, gisine
a6        oscili    1-kamp6, icps*6, gisine
a7        oscili    1-kamp7, icps*7, gisine
a8        oscili    1-kamp8, icps*8, gisine
a9        oscili    1-kamp9, icps*9, gisine
a10       oscili    1-kamp10, icps*10, gisine
a11       oscili    1-kamp11, icps*11, gisine
a12       oscili    1-kamp12, icps*12, gisine
a13       oscili    1-kamp13, icps*13, gisine
a14       oscili    1-kamp14, icps*14, gisine
a15       oscili    1-kamp15, icps*15, gisine
a16       oscili    1-kamp16, icps*16, gisine
asig      sum       a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13, a14, a15, a16
aenv      expsegr   0.01, 0.001, 1, 0.05, 0.001
asig      =         (asig*aenv*gkGlobAmp)/16

          outs      asig, asig
          endin

          instr     122
          if gk22=0 then
          turnoff
          endif
icps      =         cpsoct(8) * p4

iporttime =         0.01
kporttime linseg    0, iporttime, iporttime, 1, iporttime
kamp1     portk     gkamp1, kporttime
kamp2     portk     gkamp2, kporttime
kamp3     portk     gkamp3, kporttime
kamp4     portk     gkamp4, kporttime
kamp5     portk     gkamp5, kporttime
kamp6     portk     gkamp6, kporttime
kamp7     portk     gkamp7, kporttime
kamp8     portk     gkamp8, kporttime
kamp9     portk     gkamp9, kporttime
kamp10    portk     gkamp10, kporttime
kamp11    portk     gkamp11, kporttime
kamp12    portk     gkamp12, kporttime
kamp13    portk     gkamp13, kporttime
kamp14    portk     gkamp14, kporttime
kamp15    portk     gkamp15, kporttime
kamp16    portk     gkamp16, kporttime

a1        oscili    1-kamp1, icps, gisine
a2        oscili    1-kamp2, icps*2, gisine
a3        oscili    1-kamp3, icps*3, gisine
a4        oscili    1-kamp4, icps*4, gisine
a5        oscili    1-kamp5, icps*5, gisine
a6        oscili    1-kamp6, icps*6, gisine
a7        oscili    1-kamp7, icps*7, gisine
a8        oscili    1-kamp8, icps*8, gisine
a9        oscili    1-kamp9, icps*9, gisine
a10       oscili    1-kamp10, icps*10, gisine
a11       oscili    1-kamp11, icps*11, gisine
a12       oscili    1-kamp12, icps*12, gisine
a13       oscili    1-kamp13, icps*13, gisine
a14       oscili    1-kamp14, icps*14, gisine
a15       oscili    1-kamp15, icps*15, gisine
a16       oscili    1-kamp16, icps*16, gisine
asig      sum       a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13, a14, a15, a16
aenv      expsegr   0.01, 0.001, 1, 0.05, 0.001
asig      =         (asig*aenv*gkGlobAmp)/16

          outs      asig, asig
          endin

          instr     123
          if gk23=0 then
          turnoff
          endif
icps      =         cpsoct(8) * p4

iporttime =         0.01
kporttime linseg    0, iporttime, iporttime, 1, iporttime
kamp1     portk     gkamp1, kporttime
kamp2     portk     gkamp2, kporttime
kamp3     portk     gkamp3, kporttime
kamp4     portk     gkamp4, kporttime
kamp5     portk     gkamp5, kporttime
kamp6     portk     gkamp6, kporttime
kamp7     portk     gkamp7, kporttime
kamp8     portk     gkamp8, kporttime
kamp9     portk     gkamp9, kporttime
kamp10    portk     gkamp10, kporttime
kamp11    portk     gkamp11, kporttime
kamp12    portk     gkamp12, kporttime
kamp13    portk     gkamp13, kporttime
kamp14    portk     gkamp14, kporttime
kamp15    portk     gkamp15, kporttime
kamp16    portk     gkamp16, kporttime

a1        oscili    1-kamp1, icps, gisine
a2        oscili    1-kamp2, icps*2, gisine
a3        oscili    1-kamp3, icps*3, gisine
a4        oscili    1-kamp4, icps*4, gisine
a5        oscili    1-kamp5, icps*5, gisine
a6        oscili    1-kamp6, icps*6, gisine
a7        oscili    1-kamp7, icps*7, gisine
a8        oscili    1-kamp8, icps*8, gisine
a9        oscili    1-kamp9, icps*9, gisine
a10       oscili    1-kamp10, icps*10, gisine
a11       oscili    1-kamp11, icps*11, gisine
a12       oscili    1-kamp12, icps*12, gisine
a13       oscili    1-kamp13, icps*13, gisine
a14       oscili    1-kamp14, icps*14, gisine
a15       oscili    1-kamp15, icps*15, gisine
a16       oscili    1-kamp16, icps*16, gisine
asig      sum       a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13, a14, a15, a16
aenv      expsegr   0.01, 0.001, 1, 0.05, 0.001
asig      =         (asig*aenv*gkGlobAmp)/16

          outs      asig, asig
          endin

          instr     124
          if gk24=0 then
          turnoff
          endif
icps      =         cpsoct(8) * p4

iporttime =         0.01
kporttime linseg    0, iporttime, iporttime, 1, iporttime
kamp1     portk     gkamp1, kporttime
kamp2     portk     gkamp2, kporttime
kamp3     portk     gkamp3, kporttime
kamp4     portk     gkamp4, kporttime
kamp5     portk     gkamp5, kporttime
kamp6     portk     gkamp6, kporttime
kamp7     portk     gkamp7, kporttime
kamp8     portk     gkamp8, kporttime
kamp9     portk     gkamp9, kporttime
kamp10    portk     gkamp10, kporttime
kamp11    portk     gkamp11, kporttime
kamp12    portk     gkamp12, kporttime
kamp13    portk     gkamp13, kporttime
kamp14    portk     gkamp14, kporttime
kamp15    portk     gkamp15, kporttime
kamp16    portk     gkamp16, kporttime

a1        oscili    1-kamp1, icps, gisine
a2        oscili    1-kamp2, icps*2, gisine
a3        oscili    1-kamp3, icps*3, gisine
a4        oscili    1-kamp4, icps*4, gisine
a5        oscili    1-kamp5, icps*5, gisine
a6        oscili    1-kamp6, icps*6, gisine
a7        oscili    1-kamp7, icps*7, gisine
a8        oscili    1-kamp8, icps*8, gisine
a9        oscili    1-kamp9, icps*9, gisine
a10       oscili    1-kamp10, icps*10, gisine
a11       oscili    1-kamp11, icps*11, gisine
a12       oscili    1-kamp12, icps*12, gisine
a13       oscili    1-kamp13, icps*13, gisine
a14       oscili    1-kamp14, icps*14, gisine
a15       oscili    1-kamp15, icps*15, gisine
a16       oscili    1-kamp16, icps*16, gisine
asig      sum       a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13, a14, a15, a16
aenv      expsegr   0.01, 0.001, 1, 0.05, 0.001
asig      =         (asig*aenv*gkGlobAmp)/16

          outs      asig, asig
          endin

          instr     125
          if gk25=0 then
          turnoff
          endif
icps      =         cpsoct(8) * p4

iporttime =         0.01
kporttime linseg    0, iporttime, iporttime, 1, iporttime
kamp1     portk     gkamp1, kporttime
kamp2     portk     gkamp2, kporttime
kamp3     portk     gkamp3, kporttime
kamp4     portk     gkamp4, kporttime
kamp5     portk     gkamp5, kporttime
kamp6     portk     gkamp6, kporttime
kamp7     portk     gkamp7, kporttime
kamp8     portk     gkamp8, kporttime
kamp9     portk     gkamp9, kporttime
kamp10    portk     gkamp10, kporttime
kamp11    portk     gkamp11, kporttime
kamp12    portk     gkamp12, kporttime
kamp13    portk     gkamp13, kporttime
kamp14    portk     gkamp14, kporttime
kamp15    portk     gkamp15, kporttime
kamp16    portk     gkamp16, kporttime

a1        oscili    1-kamp1, icps, gisine
a2        oscili    1-kamp2, icps*2, gisine
a3        oscili    1-kamp3, icps*3, gisine
a4        oscili    1-kamp4, icps*4, gisine
a5        oscili    1-kamp5, icps*5, gisine
a6        oscili    1-kamp6, icps*6, gisine
a7        oscili    1-kamp7, icps*7, gisine
a8        oscili    1-kamp8, icps*8, gisine
a9        oscili    1-kamp9, icps*9, gisine
a10       oscili    1-kamp10, icps*10, gisine
a11       oscili    1-kamp11, icps*11, gisine
a12       oscili    1-kamp12, icps*12, gisine
a13       oscili    1-kamp13, icps*13, gisine
a14       oscili    1-kamp14, icps*14, gisine
a15       oscili    1-kamp15, icps*15, gisine
a16       oscili    1-kamp16, icps*16, gisine
asig      sum       a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13, a14, a15, a16
aenv      expsegr   0.01, 0.001, 1, 0.05, 0.001
asig      =         (asig*aenv*gkGlobAmp)/16

          outs      asig, asig
          endin

          instr     126
          if gk26=0 then
          turnoff
          endif
icps      =         cpsoct(8) * p4

iporttime =         0.01
kporttime linseg    0, iporttime, iporttime, 1, iporttime
kamp1     portk     gkamp1, kporttime
kamp2     portk     gkamp2, kporttime
kamp3     portk     gkamp3, kporttime
kamp4     portk     gkamp4, kporttime
kamp5     portk     gkamp5, kporttime
kamp6     portk     gkamp6, kporttime
kamp7     portk     gkamp7, kporttime
kamp8     portk     gkamp8, kporttime
kamp9     portk     gkamp9, kporttime
kamp10    portk     gkamp10, kporttime
kamp11    portk     gkamp11, kporttime
kamp12    portk     gkamp12, kporttime
kamp13    portk     gkamp13, kporttime
kamp14    portk     gkamp14, kporttime
kamp15    portk     gkamp15, kporttime
kamp16    portk     gkamp16, kporttime

a1        oscili    1-kamp1, icps, gisine
a2        oscili    1-kamp2, icps*2, gisine
a3        oscili    1-kamp3, icps*3, gisine
a4        oscili    1-kamp4, icps*4, gisine
a5        oscili    1-kamp5, icps*5, gisine
a6        oscili    1-kamp6, icps*6, gisine
a7        oscili    1-kamp7, icps*7, gisine
a8        oscili    1-kamp8, icps*8, gisine
a9        oscili    1-kamp9, icps*9, gisine
a10       oscili    1-kamp10, icps*10, gisine
a11       oscili    1-kamp11, icps*11, gisine
a12       oscili    1-kamp12, icps*12, gisine
a13       oscili    1-kamp13, icps*13, gisine
a14       oscili    1-kamp14, icps*14, gisine
a15       oscili    1-kamp15, icps*15, gisine
a16       oscili    1-kamp16, icps*16, gisine
asig      sum       a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13, a14, a15, a16
aenv      expsegr   0.01, 0.001, 1, 0.05, 0.001
asig      =         (asig*aenv*gkGlobAmp)/16

          outs      asig, asig
          endin

          instr     127
          if gk27=0 then
          turnoff
          endif
icps      =         cpsoct(8) * p4

iporttime =         0.01
kporttime linseg    0, iporttime, iporttime, 1, iporttime
kamp1     portk     gkamp1, kporttime
kamp2     portk     gkamp2, kporttime
kamp3     portk     gkamp3, kporttime
kamp4     portk     gkamp4, kporttime
kamp5     portk     gkamp5, kporttime
kamp6     portk     gkamp6, kporttime
kamp7     portk     gkamp7, kporttime
kamp8     portk     gkamp8, kporttime
kamp9     portk     gkamp9, kporttime
kamp10    portk     gkamp10, kporttime
kamp11    portk     gkamp11, kporttime
kamp12    portk     gkamp12, kporttime
kamp13    portk     gkamp13, kporttime
kamp14    portk     gkamp14, kporttime
kamp15    portk     gkamp15, kporttime
kamp16    portk     gkamp16, kporttime

a1        oscili    1-kamp1, icps, gisine
a2        oscili    1-kamp2, icps*2, gisine
a3        oscili    1-kamp3, icps*3, gisine
a4        oscili    1-kamp4, icps*4, gisine
a5        oscili    1-kamp5, icps*5, gisine
a6        oscili    1-kamp6, icps*6, gisine
a7        oscili    1-kamp7, icps*7, gisine
a8        oscili    1-kamp8, icps*8, gisine
a9        oscili    1-kamp9, icps*9, gisine
a10       oscili    1-kamp10, icps*10, gisine
a11       oscili    1-kamp11, icps*11, gisine
a12       oscili    1-kamp12, icps*12, gisine
a13       oscili    1-kamp13, icps*13, gisine
a14       oscili    1-kamp14, icps*14, gisine
a15       oscili    1-kamp15, icps*15, gisine
a16       oscili    1-kamp16, icps*16, gisine
asig      sum       a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13, a14, a15, a16
aenv      expsegr   0.01, 0.001, 1, 0.05, 0.001
asig      =         (asig*aenv*gkGlobAmp)/16

          outs      asig, asig
          endin

          instr     128
          if gk28=0 then
          turnoff
          endif
icps      =         cpsoct(8) * p4

iporttime =         0.01
kporttime linseg    0, iporttime, iporttime, 1, iporttime
kamp1     portk     gkamp1, kporttime
kamp2     portk     gkamp2, kporttime
kamp3     portk     gkamp3, kporttime
kamp4     portk     gkamp4, kporttime
kamp5     portk     gkamp5, kporttime
kamp6     portk     gkamp6, kporttime
kamp7     portk     gkamp7, kporttime
kamp8     portk     gkamp8, kporttime
kamp9     portk     gkamp9, kporttime
kamp10    portk     gkamp10, kporttime
kamp11    portk     gkamp11, kporttime
kamp12    portk     gkamp12, kporttime
kamp13    portk     gkamp13, kporttime
kamp14    portk     gkamp14, kporttime
kamp15    portk     gkamp15, kporttime
kamp16    portk     gkamp16, kporttime

a1        oscili    1-kamp1, icps, gisine
a2        oscili    1-kamp2, icps*2, gisine
a3        oscili    1-kamp3, icps*3, gisine
a4        oscili    1-kamp4, icps*4, gisine
a5        oscili    1-kamp5, icps*5, gisine
a6        oscili    1-kamp6, icps*6, gisine
a7        oscili    1-kamp7, icps*7, gisine
a8        oscili    1-kamp8, icps*8, gisine
a9        oscili    1-kamp9, icps*9, gisine
a10       oscili    1-kamp10, icps*10, gisine
a11       oscili    1-kamp11, icps*11, gisine
a12       oscili    1-kamp12, icps*12, gisine
a13       oscili    1-kamp13, icps*13, gisine
a14       oscili    1-kamp14, icps*14, gisine
a15       oscili    1-kamp15, icps*15, gisine
a16       oscili    1-kamp16, icps*16, gisine
asig      sum       a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13, a14, a15, a16
aenv      expsegr   0.01, 0.001, 1, 0.05, 0.001
asig      =         (asig*aenv*gkGlobAmp)/16

          outs      asig, asig
          endin

          instr     129
          if gk29=0 then
          turnoff
          endif
icps      =         cpsoct(8) * p4

iporttime =         0.01
kporttime linseg    0, iporttime, iporttime, 1, iporttime
kamp1     portk     gkamp1, kporttime
kamp2     portk     gkamp2, kporttime
kamp3     portk     gkamp3, kporttime
kamp4     portk     gkamp4, kporttime
kamp5     portk     gkamp5, kporttime
kamp6     portk     gkamp6, kporttime
kamp7     portk     gkamp7, kporttime
kamp8     portk     gkamp8, kporttime
kamp9     portk     gkamp9, kporttime
kamp10    portk     gkamp10, kporttime
kamp11    portk     gkamp11, kporttime
kamp12    portk     gkamp12, kporttime
kamp13    portk     gkamp13, kporttime
kamp14    portk     gkamp14, kporttime
kamp15    portk     gkamp15, kporttime
kamp16    portk     gkamp16, kporttime

a1        oscili    1-kamp1, icps, gisine
a2        oscili    1-kamp2, icps*2, gisine
a3        oscili    1-kamp3, icps*3, gisine
a4        oscili    1-kamp4, icps*4, gisine
a5        oscili    1-kamp5, icps*5, gisine
a6        oscili    1-kamp6, icps*6, gisine
a7        oscili    1-kamp7, icps*7, gisine
a8        oscili    1-kamp8, icps*8, gisine
a9        oscili    1-kamp9, icps*9, gisine
a10       oscili    1-kamp10, icps*10, gisine
a11       oscili    1-kamp11, icps*11, gisine
a12       oscili    1-kamp12, icps*12, gisine
a13       oscili    1-kamp13, icps*13, gisine
a14       oscili    1-kamp14, icps*14, gisine
a15       oscili    1-kamp15, icps*15, gisine
a16       oscili    1-kamp16, icps*16, gisine
asig      sum       a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13, a14, a15, a16
aenv      expsegr   0.01, 0.001, 1, 0.05, 0.001
asig      =         (asig*aenv*gkGlobAmp)/16

          outs      asig, asig
          endin

          instr     130
          if gk30=0 then
          turnoff
          endif
icps      =         cpsoct(8) * p4

iporttime =         0.01
kporttime linseg    0, iporttime, iporttime, 1, iporttime
kamp1     portk     gkamp1, kporttime
kamp2     portk     gkamp2, kporttime
kamp3     portk     gkamp3, kporttime
kamp4     portk     gkamp4, kporttime
kamp5     portk     gkamp5, kporttime
kamp6     portk     gkamp6, kporttime
kamp7     portk     gkamp7, kporttime
kamp8     portk     gkamp8, kporttime
kamp9     portk     gkamp9, kporttime
kamp10    portk     gkamp10, kporttime
kamp11    portk     gkamp11, kporttime
kamp12    portk     gkamp12, kporttime
kamp13    portk     gkamp13, kporttime
kamp14    portk     gkamp14, kporttime
kamp15    portk     gkamp15, kporttime
kamp16    portk     gkamp16, kporttime

a1        oscili    1-kamp1, icps, gisine
a2        oscili    1-kamp2, icps*2, gisine
a3        oscili    1-kamp3, icps*3, gisine
a4        oscili    1-kamp4, icps*4, gisine
a5        oscili    1-kamp5, icps*5, gisine
a6        oscili    1-kamp6, icps*6, gisine
a7        oscili    1-kamp7, icps*7, gisine
a8        oscili    1-kamp8, icps*8, gisine
a9        oscili    1-kamp9, icps*9, gisine
a10       oscili    1-kamp10, icps*10, gisine
a11       oscili    1-kamp11, icps*11, gisine
a12       oscili    1-kamp12, icps*12, gisine
a13       oscili    1-kamp13, icps*13, gisine
a14       oscili    1-kamp14, icps*14, gisine
a15       oscili    1-kamp15, icps*15, gisine
a16       oscili    1-kamp16, icps*16, gisine
asig      sum       a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13, a14, a15, a16
aenv      expsegr   0.01, 0.001, 1, 0.05, 0.001
asig      =         (asig*aenv*gkGlobAmp)/16

          outs      asig, asig
          endin

          instr     131
          if gk31=0 then
          turnoff
          endif
icps      =         cpsoct(8) * p4

iporttime =         0.01
kporttime linseg    0, iporttime, iporttime, 1, iporttime
kamp1     portk     gkamp1, kporttime
kamp2     portk     gkamp2, kporttime
kamp3     portk     gkamp3, kporttime
kamp4     portk     gkamp4, kporttime
kamp5     portk     gkamp5, kporttime
kamp6     portk     gkamp6, kporttime
kamp7     portk     gkamp7, kporttime
kamp8     portk     gkamp8, kporttime
kamp9     portk     gkamp9, kporttime
kamp10    portk     gkamp10, kporttime
kamp11    portk     gkamp11, kporttime
kamp12    portk     gkamp12, kporttime
kamp13    portk     gkamp13, kporttime
kamp14    portk     gkamp14, kporttime
kamp15    portk     gkamp15, kporttime
kamp16    portk     gkamp16, kporttime

a1        oscili    1-kamp1, icps, gisine
a2        oscili    1-kamp2, icps*2, gisine
a3        oscili    1-kamp3, icps*3, gisine
a4        oscili    1-kamp4, icps*4, gisine
a5        oscili    1-kamp5, icps*5, gisine
a6        oscili    1-kamp6, icps*6, gisine
a7        oscili    1-kamp7, icps*7, gisine
a8        oscili    1-kamp8, icps*8, gisine
a9        oscili    1-kamp9, icps*9, gisine
a10       oscili    1-kamp10, icps*10, gisine
a11       oscili    1-kamp11, icps*11, gisine
a12       oscili    1-kamp12, icps*12, gisine
a13       oscili    1-kamp13, icps*13, gisine
a14       oscili    1-kamp14, icps*14, gisine
a15       oscili    1-kamp15, icps*15, gisine
a16       oscili    1-kamp16, icps*16, gisine
asig      sum       a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13, a14, a15, a16
aenv      expsegr   0.01, 0.001, 1, 0.05, 0.001
asig      =         (asig*aenv*gkGlobAmp)/16

          outs      asig, asig
          endin

          instr     132
          if gk32=0 then
          turnoff
          endif
icps      =         cpsoct(8) * p4

iporttime =         0.01
kporttime linseg    0, iporttime, iporttime, 1, iporttime
kamp1     portk     gkamp1, kporttime
kamp2     portk     gkamp2, kporttime
kamp3     portk     gkamp3, kporttime
kamp4     portk     gkamp4, kporttime
kamp5     portk     gkamp5, kporttime
kamp6     portk     gkamp6, kporttime
kamp7     portk     gkamp7, kporttime
kamp8     portk     gkamp8, kporttime
kamp9     portk     gkamp9, kporttime
kamp10    portk     gkamp10, kporttime
kamp11    portk     gkamp11, kporttime
kamp12    portk     gkamp12, kporttime
kamp13    portk     gkamp13, kporttime
kamp14    portk     gkamp14, kporttime
kamp15    portk     gkamp15, kporttime
kamp16    portk     gkamp16, kporttime

a1        oscili    1-kamp1, icps, gisine
a2        oscili    1-kamp2, icps*2, gisine
a3        oscili    1-kamp3, icps*3, gisine
a4        oscili    1-kamp4, icps*4, gisine
a5        oscili    1-kamp5, icps*5, gisine
a6        oscili    1-kamp6, icps*6, gisine
a7        oscili    1-kamp7, icps*7, gisine
a8        oscili    1-kamp8, icps*8, gisine
a9        oscili    1-kamp9, icps*9, gisine
a10       oscili    1-kamp10, icps*10, gisine
a11       oscili    1-kamp11, icps*11, gisine
a12       oscili    1-kamp12, icps*12, gisine
a13       oscili    1-kamp13, icps*13, gisine
a14       oscili    1-kamp14, icps*14, gisine
a15       oscili    1-kamp15, icps*15, gisine
a16       oscili    1-kamp16, icps*16, gisine
asig      sum       a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13, a14, a15, a16
aenv      expsegr   0.01, 0.001, 1, 0.05, 0.001
asig      =         (asig*aenv*gkGlobAmp)/16

          outs      asig, asig
          endin

          instr     133
          if gk33=0 then
          turnoff
          endif
icps      =         cpsoct(8) * p4

iporttime =         0.01
kporttime linseg    0, iporttime, iporttime, 1, iporttime
kamp1     portk     gkamp1, kporttime
kamp2     portk     gkamp2, kporttime
kamp3     portk     gkamp3, kporttime
kamp4     portk     gkamp4, kporttime
kamp5     portk     gkamp5, kporttime
kamp6     portk     gkamp6, kporttime
kamp7     portk     gkamp7, kporttime
kamp8     portk     gkamp8, kporttime
kamp9     portk     gkamp9, kporttime
kamp10    portk     gkamp10, kporttime
kamp11    portk     gkamp11, kporttime
kamp12    portk     gkamp12, kporttime
kamp13    portk     gkamp13, kporttime
kamp14    portk     gkamp14, kporttime
kamp15    portk     gkamp15, kporttime
kamp16    portk     gkamp16, kporttime

a1        oscili    1-kamp1, icps, gisine
a2        oscili    1-kamp2, icps*2, gisine
a3        oscili    1-kamp3, icps*3, gisine
a4        oscili    1-kamp4, icps*4, gisine
a5        oscili    1-kamp5, icps*5, gisine
a6        oscili    1-kamp6, icps*6, gisine
a7        oscili    1-kamp7, icps*7, gisine
a8        oscili    1-kamp8, icps*8, gisine
a9        oscili    1-kamp9, icps*9, gisine
a10       oscili    1-kamp10, icps*10, gisine
a11       oscili    1-kamp11, icps*11, gisine
a12       oscili    1-kamp12, icps*12, gisine
a13       oscili    1-kamp13, icps*13, gisine
a14       oscili    1-kamp14, icps*14, gisine
a15       oscili    1-kamp15, icps*15, gisine
a16       oscili    1-kamp16, icps*16, gisine
asig      sum       a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13, a14, a15, a16
aenv      expsegr   0.01, 0.001, 1, 0.05, 0.001
asig      =         (asig*aenv*gkGlobAmp)/16

          outs      asig, asig
          endin

          instr     134
          if gk34=0 then
          turnoff
          endif
icps      =         cpsoct(8) * p4

iporttime =         0.01
kporttime linseg    0, iporttime, iporttime, 1, iporttime
kamp1     portk     gkamp1, kporttime
kamp2     portk     gkamp2, kporttime
kamp3     portk     gkamp3, kporttime
kamp4     portk     gkamp4, kporttime
kamp5     portk     gkamp5, kporttime
kamp6     portk     gkamp6, kporttime
kamp7     portk     gkamp7, kporttime
kamp8     portk     gkamp8, kporttime
kamp9     portk     gkamp9, kporttime
kamp10    portk     gkamp10, kporttime
kamp11    portk     gkamp11, kporttime
kamp12    portk     gkamp12, kporttime
kamp13    portk     gkamp13, kporttime
kamp14    portk     gkamp14, kporttime
kamp15    portk     gkamp15, kporttime
kamp16    portk     gkamp16, kporttime

a1        oscili    1-kamp1, icps, gisine
a2        oscili    1-kamp2, icps*2, gisine
a3        oscili    1-kamp3, icps*3, gisine
a4        oscili    1-kamp4, icps*4, gisine
a5        oscili    1-kamp5, icps*5, gisine
a6        oscili    1-kamp6, icps*6, gisine
a7        oscili    1-kamp7, icps*7, gisine
a8        oscili    1-kamp8, icps*8, gisine
a9        oscili    1-kamp9, icps*9, gisine
a10       oscili    1-kamp10, icps*10, gisine
a11       oscili    1-kamp11, icps*11, gisine
a12       oscili    1-kamp12, icps*12, gisine
a13       oscili    1-kamp13, icps*13, gisine
a14       oscili    1-kamp14, icps*14, gisine
a15       oscili    1-kamp15, icps*15, gisine
a16       oscili    1-kamp16, icps*16, gisine
asig      sum       a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13, a14, a15, a16
aenv      expsegr   0.01, 0.001, 1, 0.05, 0.001
asig      =         (asig*aenv*gkGlobAmp)/16

          outs      asig, asig
          endin

          instr     135
          if gk35=0 then
          turnoff
          endif
icps      =         cpsoct(8) * p4

iporttime =         0.01
kporttime linseg    0, iporttime, iporttime, 1, iporttime
kamp1     portk     gkamp1, kporttime
kamp2     portk     gkamp2, kporttime
kamp3     portk     gkamp3, kporttime
kamp4     portk     gkamp4, kporttime
kamp5     portk     gkamp5, kporttime
kamp6     portk     gkamp6, kporttime
kamp7     portk     gkamp7, kporttime
kamp8     portk     gkamp8, kporttime
kamp9     portk     gkamp9, kporttime
kamp10    portk     gkamp10, kporttime
kamp11    portk     gkamp11, kporttime
kamp12    portk     gkamp12, kporttime
kamp13    portk     gkamp13, kporttime
kamp14    portk     gkamp14, kporttime
kamp15    portk     gkamp15, kporttime
kamp16    portk     gkamp16, kporttime

a1        oscili    1-kamp1, icps, gisine
a2        oscili    1-kamp2, icps*2, gisine
a3        oscili    1-kamp3, icps*3, gisine
a4        oscili    1-kamp4, icps*4, gisine
a5        oscili    1-kamp5, icps*5, gisine
a6        oscili    1-kamp6, icps*6, gisine
a7        oscili    1-kamp7, icps*7, gisine
a8        oscili    1-kamp8, icps*8, gisine
a9        oscili    1-kamp9, icps*9, gisine
a10       oscili    1-kamp10, icps*10, gisine
a11       oscili    1-kamp11, icps*11, gisine
a12       oscili    1-kamp12, icps*12, gisine
a13       oscili    1-kamp13, icps*13, gisine
a14       oscili    1-kamp14, icps*14, gisine
a15       oscili    1-kamp15, icps*15, gisine
a16       oscili    1-kamp16, icps*16, gisine
asig      sum       a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13, a14, a15, a16
aenv      expsegr   0.01, 0.001, 1, 0.05, 0.001
asig      =         (asig*aenv*gkGlobAmp)/16

          outs      asig, asig
          endin

          instr     136
          if gk36=0 then
          turnoff
          endif
icps      =         cpsoct(8) * p4

iporttime =         0.01
kporttime linseg    0, iporttime, iporttime, 1, iporttime
kamp1     portk     gkamp1, kporttime
kamp2     portk     gkamp2, kporttime
kamp3     portk     gkamp3, kporttime
kamp4     portk     gkamp4, kporttime
kamp5     portk     gkamp5, kporttime
kamp6     portk     gkamp6, kporttime
kamp7     portk     gkamp7, kporttime
kamp8     portk     gkamp8, kporttime
kamp9     portk     gkamp9, kporttime
kamp10    portk     gkamp10, kporttime
kamp11    portk     gkamp11, kporttime
kamp12    portk     gkamp12, kporttime
kamp13    portk     gkamp13, kporttime
kamp14    portk     gkamp14, kporttime
kamp15    portk     gkamp15, kporttime
kamp16    portk     gkamp16, kporttime

a1        oscili    1-kamp1, icps, gisine
a2        oscili    1-kamp2, icps*2, gisine
a3        oscili    1-kamp3, icps*3, gisine
a4        oscili    1-kamp4, icps*4, gisine
a5        oscili    1-kamp5, icps*5, gisine
a6        oscili    1-kamp6, icps*6, gisine
a7        oscili    1-kamp7, icps*7, gisine
a8        oscili    1-kamp8, icps*8, gisine
a9        oscili    1-kamp9, icps*9, gisine
a10       oscili    1-kamp10, icps*10, gisine
a11       oscili    1-kamp11, icps*11, gisine
a12       oscili    1-kamp12, icps*12, gisine
a13       oscili    1-kamp13, icps*13, gisine
a14       oscili    1-kamp14, icps*14, gisine
a15       oscili    1-kamp15, icps*15, gisine
a16       oscili    1-kamp16, icps*16, gisine
asig      sum       a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13, a14, a15, a16
aenv      expsegr   0.01, 0.001, 1, 0.05, 0.001
asig      =         (asig*aenv*gkGlobAmp)/16

          outs      asig, asig
          endin

          instr     137
          if gk37=0 then
          turnoff
          endif
icps      =         cpsoct(8) * p4

iporttime =         0.01
kporttime linseg    0, iporttime, iporttime, 1, iporttime
kamp1     portk     gkamp1, kporttime
kamp2     portk     gkamp2, kporttime
kamp3     portk     gkamp3, kporttime
kamp4     portk     gkamp4, kporttime
kamp5     portk     gkamp5, kporttime
kamp6     portk     gkamp6, kporttime
kamp7     portk     gkamp7, kporttime
kamp8     portk     gkamp8, kporttime
kamp9     portk     gkamp9, kporttime
kamp10    portk     gkamp10, kporttime
kamp11    portk     gkamp11, kporttime
kamp12    portk     gkamp12, kporttime
kamp13    portk     gkamp13, kporttime
kamp14    portk     gkamp14, kporttime
kamp15    portk     gkamp15, kporttime
kamp16    portk     gkamp16, kporttime

a1        oscili    1-kamp1, icps, gisine
a2        oscili    1-kamp2, icps*2, gisine
a3        oscili    1-kamp3, icps*3, gisine
a4        oscili    1-kamp4, icps*4, gisine
a5        oscili    1-kamp5, icps*5, gisine
a6        oscili    1-kamp6, icps*6, gisine
a7        oscili    1-kamp7, icps*7, gisine
a8        oscili    1-kamp8, icps*8, gisine
a9        oscili    1-kamp9, icps*9, gisine
a10       oscili    1-kamp10, icps*10, gisine
a11       oscili    1-kamp11, icps*11, gisine
a12       oscili    1-kamp12, icps*12, gisine
a13       oscili    1-kamp13, icps*13, gisine
a14       oscili    1-kamp14, icps*14, gisine
a15       oscili    1-kamp15, icps*15, gisine
a16       oscili    1-kamp16, icps*16, gisine
asig      sum       a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13, a14, a15, a16
aenv      expsegr   0.01, 0.001, 1, 0.05, 0.001
asig      =         (asig*aenv*gkGlobAmp)/16

          outs      asig, asig
          endin

          instr     138
          if gk38=0 then
          turnoff
          endif
icps      =         cpsoct(8) * p4

iporttime =         0.01
kporttime linseg    0, iporttime, iporttime, 1, iporttime
kamp1     portk     gkamp1, kporttime
kamp2     portk     gkamp2, kporttime
kamp3     portk     gkamp3, kporttime
kamp4     portk     gkamp4, kporttime
kamp5     portk     gkamp5, kporttime
kamp6     portk     gkamp6, kporttime
kamp7     portk     gkamp7, kporttime
kamp8     portk     gkamp8, kporttime
kamp9     portk     gkamp9, kporttime
kamp10    portk     gkamp10, kporttime
kamp11    portk     gkamp11, kporttime
kamp12    portk     gkamp12, kporttime
kamp13    portk     gkamp13, kporttime
kamp14    portk     gkamp14, kporttime
kamp15    portk     gkamp15, kporttime
kamp16    portk     gkamp16, kporttime

a1        oscili    1-kamp1, icps, gisine
a2        oscili    1-kamp2, icps*2, gisine
a3        oscili    1-kamp3, icps*3, gisine
a4        oscili    1-kamp4, icps*4, gisine
a5        oscili    1-kamp5, icps*5, gisine
a6        oscili    1-kamp6, icps*6, gisine
a7        oscili    1-kamp7, icps*7, gisine
a8        oscili    1-kamp8, icps*8, gisine
a9        oscili    1-kamp9, icps*9, gisine
a10       oscili    1-kamp10, icps*10, gisine
a11       oscili    1-kamp11, icps*11, gisine
a12       oscili    1-kamp12, icps*12, gisine
a13       oscili    1-kamp13, icps*13, gisine
a14       oscili    1-kamp14, icps*14, gisine
a15       oscili    1-kamp15, icps*15, gisine
a16       oscili    1-kamp16, icps*16, gisine
asig      sum       a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13, a14, a15, a16
aenv      expsegr   0.01, 0.001, 1, 0.05, 0.001
asig      =         (asig*aenv*gkGlobAmp)/16

          outs      asig, asig
          endin

          instr     139
          if gk39=0 then
          turnoff
          endif
icps      =         cpsoct(8) * p4

iporttime =         0.01
kporttime linseg    0, iporttime, iporttime, 1, iporttime
kamp1     portk     gkamp1, kporttime
kamp2     portk     gkamp2, kporttime
kamp3     portk     gkamp3, kporttime
kamp4     portk     gkamp4, kporttime
kamp5     portk     gkamp5, kporttime
kamp6     portk     gkamp6, kporttime
kamp7     portk     gkamp7, kporttime
kamp8     portk     gkamp8, kporttime
kamp9     portk     gkamp9, kporttime
kamp10    portk     gkamp10, kporttime
kamp11    portk     gkamp11, kporttime
kamp12    portk     gkamp12, kporttime
kamp13    portk     gkamp13, kporttime
kamp14    portk     gkamp14, kporttime
kamp15    portk     gkamp15, kporttime
kamp16    portk     gkamp16, kporttime

a1        oscili    1-kamp1, icps, gisine
a2        oscili    1-kamp2, icps*2, gisine
a3        oscili    1-kamp3, icps*3, gisine
a4        oscili    1-kamp4, icps*4, gisine
a5        oscili    1-kamp5, icps*5, gisine
a6        oscili    1-kamp6, icps*6, gisine
a7        oscili    1-kamp7, icps*7, gisine
a8        oscili    1-kamp8, icps*8, gisine
a9        oscili    1-kamp9, icps*9, gisine
a10       oscili    1-kamp10, icps*10, gisine
a11       oscili    1-kamp11, icps*11, gisine
a12       oscili    1-kamp12, icps*12, gisine
a13       oscili    1-kamp13, icps*13, gisine
a14       oscili    1-kamp14, icps*14, gisine
a15       oscili    1-kamp15, icps*15, gisine
a16       oscili    1-kamp16, icps*16, gisine
asig      sum       a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13, a14, a15, a16
aenv      expsegr   0.01, 0.001, 1, 0.05, 0.001
asig      =         (asig*aenv*gkGlobAmp)/16

          outs      asig, asig
          endin
</CsInstruments>
<CsScore>
; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.57 48 100
i 1 0.6 0.57 55 80
i 1 1.2 0.57 60 90
i 1 1.8 0.57 63 85
i 1 2.4 0.57 67 95
i 1 3   0.57 72 110
i 1 3.6 0.57 70 90
i 1 4.2 1.14 67 80
</CsScore>
</CsoundSynthesizer>
