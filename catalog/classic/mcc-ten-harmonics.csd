<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-ten-harmonics.csd: Ten Harmonics, Ten Sliders
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; FLTK INTERFACE CODE

; LABEL                 | WIDTH | HEIGHT | X | Y

; SWITCHES                                                ON | OFF | TYPE | WIDTH | HEIGHT | X  | Y | OPCODE | INS | STARTTIM | DUR p4 p5 p6 p7 p8 p9 p10 p11 p12 p13 p14 p15 p16 p17 p18 p19 p20 p21 p22 p23 p24 p25 p26 p27 p28 p29 p30 p31 p32 p33
gkFLTK_MIDI init      1                                         ; ON (FLTK) / OFF (MIDI)

gkReset   init      0                                           ; Reset

; VALUE_DISPLAY_BOXES    WIDTH | HEIGHT | X | Y

; SLIDERS                     MIN | MAX | EXP | TYPE | DISP  | WIDTH | HEIGHT | X   | Y
gkPartAmp1 init      1-.55                                      ; 1, 0 to 1
gkPartAmp2 init      1-.55                                      ; 2, 0 to 1
gkPartAmp3 init      1-.9                                       ; 3, 0 to 1
gkPartAmp4 init      1-.45                                      ; 4, 0 to 1
gkPartAmp5 init      1-.5                                       ; 5, 0 to 1
gkPartAmp6 init      1-.5                                       ; 6, 0 to 1
gkPartAmp7 init      1-.8                                       ; 7, 0 to 1
gkPartAmp8 init      1-.3                                       ; 8, 0 to 1
gkPartAmp9 init      1-.3                                       ; 9, 0 to 1
gkPartAmp10 init      1-.3                                      ; 10, 0 to 1
gkfund    init      440                                         ; Fundemental (Hertz), 20 to 10000
gkamp     init      0.05                                        ; Global Amplitude, 0 to 1
gkwarp    init      1                                           ; Warp Partial Spacings, 0 to 2
gkrnd     init      0                                           ; Partial Spacings Random Factor, 0 to 1

; TEXT BOXES                 TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

; SET_INITIAL_VALUES  VALUE         | HANDLE

; INSTRUCTIONS AND INFO PANEL

; TEXT BOXES            TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

; END OF FLTK INTERFACE CODE

gisine    ftgen     0, 0, 4096, 10, 1                           ; A SINE WAVE

          instr     2                                           ; PARTIAL SPACINGS RANDOM FACTORS (ALWAYS ON)
irnd1     gauss     1                                           ; RANDOM FACTORS
irnd2     gauss     1                                           ; RANDOM FACTORS
irnd3     gauss     1                                           ; RANDOM FACTORS
irnd4     gauss     1                                           ; RANDOM FACTORS
irnd5     gauss     1                                           ; RANDOM FACTORS
irnd6     gauss     1                                           ; RANDOM FACTORS
irnd7     gauss     1                                           ; RANDOM FACTORS
irnd8     gauss     1                                           ; RANDOM FACTORS
irnd9     gauss     1                                           ; RANDOM FACTORS
irnd10    gauss     1                                           ; RANDOM FACTORS

gkrnd1    =         1+(irnd1*gkrnd)
gkrnd2    =         1+(irnd2*gkrnd)
gkrnd3    =         1+(irnd3*gkrnd)
gkrnd4    =         1+(irnd4*gkrnd)
gkrnd5    =         1+(irnd5*gkrnd)
gkrnd6    =         1+(irnd6*gkrnd)
gkrnd7    =         1+(irnd7*gkrnd)
gkrnd8    =         1+(irnd8*gkrnd)
gkrnd9    =         1+(irnd9*gkrnd)
gkrnd10   =         1+(irnd10*gkrnd)
          endin

          instr     1                                           ; SYNTHESIS INSTRUMENT (FLTK AND MIDI)
kporttime linseg    0, 0.01, 0.05                               ; PORTAMENTO TIME RAMPS UP QUICKLY FROM ZERO
iMIDIActiveValue =         1                                    ; IF MIDI ACTIVATED
iMIDIflag =         (p4 > 0 ? 1 : 0)                            ; IF FLTK ACTIVATED

icps      =         (p4 > 0 ? cpsmidinn(p4) : 220)              ; READ MIDI PITCH VALUES - THIS VALUE CAN BE MAPPED TO GRAIN DENSITY AND/OR PITCH DEPENDING ON THE SETTING OF THE MIDI MAPPING SWITCHES
ivel      =         (p4 > 0 ? p5/127 : 1)                       ; READ NOTE VELOCITY. WILL BE WITHIN THE RANGE 0 AND 1
kbend     pchbend   0, 2                                        ; PITCH BEND VARIABLE (IN oct FORMAT)

          if gkFLTK_MIDI==0&&iMIDIflag==0 then                  ; SENSE FLTK ON/OFF SWITCH & WHETHER THIS IS A MIDI NOTE ITS STATUS WILL BE IGNORED
          turnoff                                               ; TURN OFF THIS INSTRUMENT IMMEDIATELY
          endif                                                 ; END OF THIS CONDITIONAL BRANCH

          if iMIDIflag==1 then                                  ; IF THIS IS A MIDI ACTIVATED NOTE...
kfund     =         icps*semitone(kbend)                        ; MAP MIDI NOTE VALUE TO WGUIDE1 FREQUENCY
kamp      =         gkamp * ivel
          else                                                  ; OTHERWISE...
kfund     portk     gkfund, kporttime                           ; SMOOTH VARIABLE CHANGES WITH PORTK
kamp      portk     gkamp, kporttime                            ; APPLY PORTAMENTO SMOOTHING
          endif                                                 ; END OF THIS CONDITIONAL BRANCH

; SEPARATE OSCILLATORS CREATE EACH OF THE PARTIALS. EACH PARTIAL FOLLOWS THE HARMONIC SERIES
; OUTPUT  OPCODE AMPLITUDE             | FREQUENCY                      | FUNCTION_TABLE
apart1    oscili    kamp*(1-gkPartAmp1), kfund * gkrnd1, gisine ; FUNDEMENTAL
apart2    oscili    kamp*(1-gkPartAmp2), (kfund+(kfund*gkwarp)) * gkrnd2, gisine ; 1ST HARMONIC
apart3    oscili    kamp*(1-gkPartAmp3), (kfund+(kfund*2*gkwarp)) * gkrnd3, gisine ; 2ND HARMONIC
apart4    oscili    kamp*(1-gkPartAmp4), (kfund+(kfund*3*gkwarp)) * gkrnd4, gisine ; 3RD HARMONIC
apart5    oscili    kamp*(1-gkPartAmp5), (kfund+(kfund*4*gkwarp)) * gkrnd5, gisine ; 4TH HARMONIC
apart6    oscili    kamp*(1-gkPartAmp6), (kfund+(kfund*5*gkwarp)) * gkrnd6, gisine ; 5TH HARMONIC
apart7    oscili    kamp*(1-gkPartAmp7), (kfund+(kfund*6*gkwarp)) * gkrnd7, gisine ; 6TH HARMONIC
apart8    oscili    kamp*(1-gkPartAmp8), (kfund+(kfund*7*gkwarp)) * gkrnd8, gisine ; 7TH HARMONIC
apart9    oscili    kamp*(1-gkPartAmp9), (kfund+(kfund*8*gkwarp)) * gkrnd9, gisine ; 8TH HARMONIC
apart10   oscili    kamp*(1-gkPartAmp10), (kfund+(kfund*9*gkwarp)) * gkrnd10, gisine ; 9TH HARMONIC

; SUM THE 10 OSCILLATORS:
amix      sum       apart1, apart2, apart3, apart4, apart5, apart6, apart7, apart8, apart9, apart10
aenv      linsegr   0, 0.01, 1, 0.1, 0                          ; CREATE AN AMPLITUDE ENVELOPE WITH 'ANTI CLICK' ATTACK AND A RELEASE SEGMENT
          outs      (amix*aenv)*4.4, (amix*aenv)*4.4            ; SEND MIXED SIGNAL MULTIPLIED BY THE AMPLITUDE ENVELOPE TO THE OUTPUTS
          endin

          instr     4                                           ; SET WARP SLIDER TO '1'

          endin
</CsInstruments>
<CsScore>
i 2 0 36  ; PARTIAL SPACINGS RANDOM FACTORS INSTRUMENTS PLAYS A NOTE FOR 1 HOUR (AND KEEPS PERFORMANCE GOING)
; a MIDI keyboard can play instrument 1: p4 = MIDI key, p5 = velocity
i 1 0 14 0 0
</CsScore>
</CsoundSynthesizer>
