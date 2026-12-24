<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-fof-basic.csd: FOF
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; FLTK INTERFACE CODE
; LABEL | WIDTH | HEIGHT | X | Y

; SWITCHES                           ON | OFF | TYPE | WIDTH | HEIGHT | X | Y | OPCODE | INS | STARTTIM | IDUR
gkOnOff   init      1                                 ; On/Off

; NUMBER DISPLAY BOXES   WIDTH | HEIGHT | X | Y

; SLIDERS             MIN | MAX | EXP | TYPE |  DISP   | WIDTH | HEIGHT | X   | Y
gkamp     init      0.3                               ; Amplitude, 0 to 1
gkoct     init      0                                 ; Octaviation Factor, 0 to 8
gkband    init      50                                ; Bandwidth, 0 to 100
gkdur     init      .1                                ; Duration, .017 to 1
gkris     init      .003                              ; Rise Time, 0.001 to 0.5
gkdec     init      .007                              ; Decay Time, 0.001 to 0.5
; NUMBER DISPLAY BOXES   WIDTH | HEIGHT | X | Y

; XY PANELS         MINX | MAXX | MINY | MAXY | EXPX | EXPY | DISPX | DISPY | WIDTH | HEIGHT | X | Y
gkfund    init      60
gkform    init      1200

; INITIALISATION OF SLIDERS VALUE | HANDLE

; INSTRUCTIONS AND INFO PANEL

; TEXT BOXES            TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

; END OF FLTK INTERFACE CODE
gisine    ftgen     0, 0, 4096, 10, 1                 ; SINE WAVE
giexp     ftgen     0, 0, 1024, 19, 0.5, 0.5, 270, 0.5 ; EXPONENTIAL CURVE
          instr     1
iporttime =         0                                 ; .2 ; CREATE A VARIABLE THAT WILL BE USED FOR PORTAMENTO TIME
kporttime linseg    0, 0.001, iporttime               ; CREATE A VARIABLE THAT WILL BE USED FOR PORTAMENTO TIME
iMIDIActiveValue =         1                          ; IF MIDI ACTIVATED
iMIDIflag =         (p4 > 0 ? 1 : 0)                  ; IF FLTK ACTIVATED
icps      =         (p4 > 0 ? cpsmidinn(p4) : 220)    ; READ MIDI PITCH VALUES - THIS VALUE CAN BE MAPPED TO GRAIN DENSITY AND/OR PITCH DEPENDING ON THE SETTING OF THE MIDI MAPPING SWITCHES
          if gkOnOff=0&&iMIDIflag=0 then              ; SENSE FLTK ON/OFF SWITCH & WHETHER THIS IS A MIDI NOTE ITS STATUS WILL BE IGNORED
          turnoff                                     ; TURNOFF THIS INSTRUMENT IMMEDIATELY
          endif
          if iMIDIflag=1 then                         ; IF THIS IS A MIDI ACTIVATED NOTE AND MIDI-TO-DENSITY SWITCH IS ON...
kfund     =         icps                              ; MAP TO MIDI NOTE VALUE TO DENSITY
          else                                        ; OTHERWISE...
kfund     portk     gkfund, kporttime                 ; USE THE FLTK SLIDER VALUE
          endif                                       ; END OF THIS CONDITIONAL BRANCH
kamp      portk     gkamp, kporttime                  ; APPLY PORTAMENTO TO SELECTED FLTK SLIDER VARIABLE AND CREATE NEW NON-GLOBAL VARIABLES TO BE USED BY THE FOF OPCODE
kform     portk     gkform, kporttime                 ; APPLY PORTAMENTO TO SELECTED FLTK SLIDER VARIABLE AND CREATE NEW NON-GLOBAL VARIABLES TO BE USED BY THE FOF OPCODE
iolaps    =         500                               ; MAXIMUM ALLOWED NUMBER OF GRAIN OVERLAPS (THE BEST IDEA IS TO SIMPLY OVERESTIMATE THIS VALUE)
ifna      =         gisine                            ; WAVEFORM USED BY THE GRAINS (NORMALLY A SINE WAVE)
ifnb      =         giexp                             ; WAVEFORM USED IN THE DESIGN OF THE EXPONENTIAL ATTACK AND DECAY OF THE GRAINS
itotdur   =         3600                              ; TOTAL DURATION OF THE FOF NOTE. IN NON-REALTIME THIS WILL BE p3. IN REALTIME OVERESTIMATE THIS VALUE, IN THIS CASE 1 HOUR - PERFORMANCE CAN STILL BE INTERRUPTED PREMATURELY
; THE FOF OPCODE:
asig      fof       gkamp, kfund, kform, gkoct, gkband, gkris, gkdur, gkdec, iolaps, ifna, ifnb, itotdur ; [, iphs] [, ifmode] [, iskip
aenv      linsegr   0, 0.03, 1, 0.03, 0               ; ANTI CLICK
          outs      (asig*aenv)*2.6, (asig*aenv)*2.6  ; OUTPUT OF fof OPCODE IS SENT TO THE OUTPUTS
          endin
</CsInstruments>
<CsScore>
; a MIDI keyboard can play instrument 1: p4 = MIDI key, p5 = velocity
i 1 0 14 0 0
</CsScore>
</CsoundSynthesizer>
