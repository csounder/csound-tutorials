<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-random-joystick.csd: A Joystick Moved by Chance
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; FLTK INTERFACE CODE
; LABEL                                       | WIDTH | HEIGHT | X | Y

; VALUE_DISPLAY_BOXES     WIDTH | HEIGHT | X | Y

; XY PANELS    MINX | MAXX | MINY | MAXY | EXPX | EXPY | DISPX | DISPY | WIDTH | HEIGHT | X | Y
gkx       init      0
gky       init      0
; SLIDER                 MIN | MAX | EXP | TYPE | DISP | WIDTH | HEIGHT |  X  | Y
gkMinX    init      0                        ; , 0 to 1
gkMaxX    init      1                        ; , 0 to 1
gkMinY    init      0                        ; , 0 to 1
gkMaxY    init      1                        ; , 0 to 1
gkXFreq   init      1                        ; X:Frequency, .001 to 10
gkYFreq   init      1                        ; Y:Frequency, .001 to 10
gkXi_h    init      1                        ; X:Interpolating <-> Sample and Hold, 0 to 1
gkYi_h    init      1                        ; Y:Interpolating <-> Sample and Hold, 0 to 1
gkgain    init      0.03                     ; Gain, 0 to 0.2
; SET_INITIAL_VALUES  VALUE | HANDLE

; INSTRUCTIONS AND INFO PANEL
; TEXT BOXES            TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

gisine    ftgen     0, 0, 1024, 10, 1        ; SINE WAVE
giexp     ftgen     0, 0, 1024, 19, .5, .5, 270, .5 ; EXPONENTIAL CURVE
          instr     1
kxh       randomh   gkMinX, gkMaxX, gkXFreq  ; GENERATE SAMPLE AND HOLD TYPE RANDOM VALUES
kyh       randomh   gkMinY, gkMaxY, gkYFreq  ; GENERATE SAMPLE AND HOLD TYPE RANDOM VALUES
kxi       lineto    kxh, 1/gkXFreq           ; INTERPOLATE VALUES
kyi       lineto    kyh, 1/gkYFreq           ; INTERPOLATE VALUES
kx        ntrpol    kxi, kxh, gkXi_h         ; CROSSFADE BETWEEN INTERPOLATING AND SAMPLE AND HOLD TYPE RANDOM VALUES
ky        ntrpol    kyi, kyh, gkYi_h         ; CROSSFADE BETWEEN INTERPOLATING AND SAMPLE AND HOLD TYPE RANDOM VALUES
kmetro    metro     20                       ; THIS METRONOME IS USED TO LIMIT THE MAXIMUM RATE OF WIDGET UPDATE
          if kmetro==1 then
ktrigx    changed   kx                       ; CREATE A TRIGGER (MOMENTARY 1 VALUE) EACH TIME kx CHANGES
ktrigy    changed   ky                       ; CREATE A TRIGGER (MOMENTARY 1 VALUE) EACH TIME ky CHANGES

          endif
; SOUND IS PRODUCED BY THE FOF OPCODE:
; ASIG  FOF  GKAMP  |      KFUND          |      KFORM        | GKOCT | GKBAND | GKRIS | GKDUR | GKDEC | IOLAPS | IFNA |  IFNB |  ITOTDUR
asig      fof       gkgain, cpsoct(((1-ky)*4)+4), cpsoct((kx*6)+6), 0, 50, .003, .1, .007, 500, gisine, giexp, 3600
          outs      asig*13, asig*13
          endin
</CsInstruments>
<CsScore>
i 1 0 36  ; INSTRUMENT 1 PLAYS FOR 1 HOUR
</CsScore>
</CsoundSynthesizer>
