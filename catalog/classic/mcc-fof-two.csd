<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-fof-two.csd: FOF2: Grains That Slide
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; FLTK INTERFACE CODE
; LABEL  | WIDTH | HEIGHT | X | Y

; SWITCHES                           ON | OFF | TYPE | WIDTH | HEIGHT | X | Y | OPCODE | INS | STARTTIM | IDUR
gkOnOff   init      1                               ; On/Off

; NUMBER DISPLAY BOXES   WIDTH | HEIGHT | X | Y

; SLIDERS              MIN |  MAX | EXP | TYPE |  DISP   | WIDTH | HEIGHT | X   | Y
gkamp     init      0.05                            ; Amplitude, 0 to 1
gkoct     init      0.5
gkband    init      5.4                             ; Bandwidth, 0 to 100
gkdur     init      0.13                            ; Duration, 0.017 to 1
gkris     init      .003                            ; Rise Time, 0.001 to 0.05
gkdec     init      .007                            ; Decay Time, 0.001 to 0.05
gkphs     init      0                               ; Phase, 0 to 1
gkgliss   init      3
; NUMBER DISPLAY BOXES   WIDTH | HEIGHT | X | Y

; XY PANELS         MINX | MAXX | MINY | MAXY | EXPX | EXPY | DISPX | DISPY | WIDTH | HEIGHT | X | Y
gkfund    init      14
gkform    init      277

; INITIALISATION OF SLIDERS VALUE | HANDLE

; INSTRUCTIONS AND INFO PANEL

; TEXT BOXES            TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

; END OF FLTK INTERFACE CODE
gisine    ftgen     0, 0, 4096, 10, 1               ; SINE WAVE
gifile    ftgen     0, 0, 1048576, 1, "ClassicalGuitar.wav", 0, 4, 1
giexp     ftgen     0, 0, 1024, 19, 0.5, 0.5, 270, 0.5 ; EXPONENTIAL CURVE
; INITIALIZE MIDI CONTROLLERS

          instr     1
iporttime =         0.2                             ; CREATE A VARIABLE THAT WILL BE USED FOR PORTAMENTO TIME
kporttime linseg    0, 0.001, iporttime             ; CREATE A VARIABLE THAT WILL BE USED FOR PORTAMENTO TIME
kgliss    portk     gkgliss, kporttime              ; APPLY PORTAMENTO SMOOTHING TO FLTK SLIDER PARAMETER
iMIDIActiveValue =         1                        ; IF MIDI ACTIVATED
iMIDIflag =         (p4 > 0 ? 1 : 0)                ; IF FLTK ACTIVATED
icps      =         (p4 > 0 ? cpsmidinn(p4) : 220)  ; READ MIDI PITCH VALUES - THIS VALUE CAN BE MAPPED TO GRAIN DENSITY AND/OR PITCH DEPENDING ON THE SETTING OF THE MIDI MAPPING SWITCHES
          if gkOnOff=0&&iMIDIflag=0 then            ; SENSE FLTK ON/OFF SWITCH & WHETHER THIS IS A MIDI NOTE ITS STATUS WILL BE IGNORED
          turnoff                                   ; TURNOFF THIS INSTRUMENT IMMEDIATELY
          endif
          if iMIDIflag=1 then                       ; IF THIS IS A MIDI ACTIVATED NOTE AND MIDI-TO-DENSITY SWITCH IS ON...
kfund     =         icps                            ; MAP TO MIDI NOTE VALUE TO DENSITY
          else                                      ; OTHERWISE...
kfund     portk     gkfund, kporttime               ; USE THE FLTK SLIDER VALUE
          endif                                     ; END OF THIS CONDITIONAL BRANCH
kamp      portk     gkamp, kporttime                ; APPLY PORTAMENTO TO SELECTED FLTK SLIDER VARIABLE AND CREATE NEW NON-GLOBAL VARIABLES TO BE USED BY THE FOF OPCODE
kform     portk     gkform, kporttime               ; APPLY PORTAMENTO TO SELECTED FLTK SLIDER VARIABLE AND CREATE NEW NON-GLOBAL VARIABLES TO BE USED BY THE FOF OPCODE
iolaps    =         500                             ; MAXIMUM ALLOWED NUMBER OF GRAIN OVERLAPS (THE BEST IDEA IS TO SIMPLY OVERESTIMATE THIS VALUE)
ifna      =         gisine                          ; WAVEFORM USED BY THE GRAINS (NORMALLY A SINE WAVE)
ifnb      =         giexp                           ; WAVEFORM USED IN THE DESIGN OF THE EXPONENTIAL ATTACK AND DECAY OF THE GRAINS
itotdur   =         3600                            ; TOTAL DURATION OF THE FOF NOTE. IN NON-REALTIME THIS WILL BE p3. IN REALTIME OVERESTIMATE THIS VALUE, IN THIS CASE 1 HOUR - PERFORMANCE CAN STILL BE INTERRUPTED PREMATURELY
; THE FOF2 OPCODE:
asig      fof2      gkamp, kfund, kform, gkoct, gkband, gkris, gkdur, gkdec, iolaps, ifna, ifnb, itotdur, gkphs, kgliss
aenv      linsegr   1, 0.1, 0
          outs      (asig*aenv)*15, (asig*aenv)*15  ; OUTPUT OF fof OPCODE IS SENT TO THE OUTPUTS
          endin

          instr     2                               ; UPDATE FLTK SLIDERS FROM MIDI CONTROLLER VALUES
; MIDI CONTROLLER SYNCHRONISATION

; NAME    NUM MIN MAX
kgliss    ctrl7     1, 1, 0, 1
ktriggliss changed   kgliss
kgliss    scale     kgliss, 5, -5
koct      ctrl7     1, 2, 0, 1
ktrigoct  changed   koct
koct      scale     koct, 8, 0
          endin
</CsInstruments>
<CsScore>
i 2 0 36  ; UPDATE FLTK SLIDERS FROM MIDI CONTROLLER VALUES
; a MIDI keyboard can play instrument 1: p4 = MIDI key, p5 = velocity
i 1 0 14 0 0
</CsScore>
</CsoundSynthesizer>
