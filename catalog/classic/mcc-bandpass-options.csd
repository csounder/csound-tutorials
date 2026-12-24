<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-bandpass-options.csd: A Bandpass with Options
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; FLTK INTERFACE CODE
; LABEL     | WIDTH | HEIGHT | X | Y

; SWITCHES                           ON | OFF | TYPE | WIDTH | HEIGHT | X | Y | OPCODE | INS | STARTTIM | IDUR
gkOnOff   init      1                       ; On/Off(MIDI)
gkslope   init      1                       ; Slope: 24dB/48dB
gkbalance init      1                       ; Balance On/Off

; VALUE DISPLAY BOXES  LABEL  | WIDTH | HEIGHT | X | Y

; MIN | MAX | EXP | TYPE |  DISP  | WIDTH | HEIGHT | X  | Y
gkspeed   init      1
gkhp      init      4                       ; Balance Half Point (Hz), 1 to 20
gkInGain  init      0.5                     ; Live Input Gain, 0 to 1
gkAtt     init      0.05                    ; Attack Time, 0.05 to 10
gkRel     init      0.05                    ; Release, 0.05 to 10
gkgain    init      0.5                     ; Output Amplitude Scaling, 0 to 2
; NUMBER DISPLAY BOXES       WIDTH | HEIGHT | X | Y

; XY PANELS           MINX | MAXX | MINY | MAXY | EXPX | EXPY | DISPX | DISPY | WIDTH | HEIGHT | X | Y
gkfreq    init      900
gkband    init      1

; GENERAL_TEXT_SETTINGS   SIZE | FONT |  ALIGN | RED | GREEN | BLUE

; FLBUTBANK  TYPE | NUMX | NUMY | WIDTH | HEIGHT | X | Y | OPCODE
gkinput   init      0
; GENERAL_TEXT_SETTINGS   SIZE | FONT |  ALIGN | RED | GREEN | BLUE

; TEXT BOXES     TYPE | FONT | SIZE | WIDTH | HEIGHT | X |  Y

; SET INITIAL VALUES OF FLTK VALUATORS  VALUE | HANDLE

; INSTRUCTIONS AND INFO PANEL
; TEXT BOXES            TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

; RECORD OUTPUT PANEL

; BUTTONS                         LABEL       | ON | OFF | TYPE | WIDTH | HEIGHT | X | Y | OPCODE | INS | STARTTIM | DUR
gkfileopen init      0                      ; File Open
gkrecord  init      0                       ; Record

garecL    init      0                       ; INITIALIZE RECORD SIGNAL AUDIO VARIABLE LEFT CHANNEL (TO ZERO / SILENCE)
garecR    init      0                       ; INITIALIZE RECORD SIGNAL AUDIO VARIABLE LEFT CHANNEL (TO ZERO / SILENCE)

; END OF FLTK INTERFACE CODE
giconcave ftgen     0, 0, 1024, 16, 0, 1024, 4, 1 ; CONCAVE CURVE USED TO RESCALE MIDI CONTROLLER VALUES
          instr     1
kporttime linseg    0, 0.001, 0.05          ; CREATE A VARIABLE FUNCTION THAT RAPIDLY RAMPS UP TO A SET VALUE
iMIDIActiveValue =         1                ; IF MIDI ACTIVATED
iMIDIflag =         (p4 > 0 ? 1 : 0)        ; IF FLTK ACTIVATED

icps      =         (p4 > 0 ? cpsmidinn(p4) : 220) ; READ MIDI PITCH VALUES - THIS VALUE CAN BE MAPPED TO GRAIN DENSITY AND/OR PITCH DEPENDING ON THE SETTING OF THE MIDI MAPPING SWITCHES
          if gkOnOff=0&&iMIDIflag=0 then    ; SENSE FLTK ON/OFF SWITCH & WHETHER THIS IS A MIDI NOTE ITS STATUS WILL BE IGNORED
          turnoff                           ; TURNOFF THIS INSTRUMENT IMMEDIATELY
          endif                             ; END OF THIS CONDITIONAL BRANCH
          if iMIDIflag=1 then               ; IF THIS IS A MIDI ACTIVATED NOTE...
kfreq     =         icps                    ; MAP TO MIDI NOTE VALUE TO CUTOFF FREQUENCY
          else                              ; OTHERWISE...
kfreq     portk     gkfreq, kporttime       ; CUTOFF FREQ. IS A SMOOTHED VERSION OF FLTK SLIDER FOR CUTOFF FREQUENCY
          endif                             ; END OF THIS CONDITIONAL BRANCH
kband     portk     gkband, kporttime       ; SMOOTH MOVEMENT OF SLIDER VARIABLE
kspeed    portk     gkspeed, kporttime      ; SMOOTH MOVEMENT OF SLIDER VARIABLE
kband     limit     kband*kfreq, 0, 10000   ; SCALE BANDWIDTH ACCORDING TO CUTOFF FREQUENCY VALUE - LIMIT VALUE TO PREVENT FILTER 'EXPLOSION'
kactive   active    p1                      ; SCAN THE NUMBER OF INSTANCES OF THIS INSTRUMENT
          if gkinput=0 then
; OUTPUTS OPCODE FILE                   | SPEED | INSKIP | LOOPING (0=OFF 1=ON)
asigL, asigR diskin2   "SynthPad.wav", kspeed, 0, 1 ; GENERATE 2 AUDIO SIGNALS FROM A STEREO SOUND FILE (NOTE THE USE OF GLOBAL VARIABLES)
          elseif gkinput=1 then
; OUTPUTS OPCODE FILE                  | SPEED | INSKIP | LOOPING (0=OFF 1=ON)
asigL, asigR diskin2   "Seashore.wav", kspeed, 0, 1 ; GENERATE 2 AUDIO SIGNALS FROM A STEREO SOUND FILE (NOTE THE USE OF GLOBAL VARIABLES)
          else
asigL     diskin2   "fox.wav", 1, 0, 1      ; the live input
asigR     =         asigL
asigL     =         asigL * gkInGain
asigR     =         asigR * gkInGain
          endif
aresL     butbp     asigL, kfreq, kband, 0  ; FILTER EACH CHANNEL SEPARATELY
aresR     butbp     asigR, kfreq, kband, 0  ; FILTER EACH CHANNEL SEPARATELY
          if gkslope=1 then                 ; IF SLOPE SWITCH IS ON 48dB PER OCTAVE
aresL     butbp     aresL, kfreq, kband, 0  ; FILTER EACH CHANNEL SEPARATELY
aresR     butbp     aresR, kfreq, kband, 0  ; FILTER EACH CHANNEL SEPARATELY
          endif                             ; END OF THIS CONDITIONAL BRANCH
          if gkbalance=1 then               ; IF BALANCVE SWITCH IS ON
ktrig     changed   gkhp
          if ktrig=1 then
          reinit    UPDATE
          endif
UPDATE:
aresL     balance   aresL, asigL, i(gkhp)   ; APPLY 'BALANCE' DYNAMICS PROCESSING
aresR     balance   aresR, asigR, i(gkhp)   ; APPLY 'BALANCE' DYNAMICS PROCESSING
          rireturn
          endif                             ; END OF THIS CONDITIONAL BRANCH
aenv      expsegr   0.0001, i(gkAtt), 1, i(gkRel), 0.0001 ; CLOUD AMPLITUDE ENVELOPE
aresL     =         aresL * gkgain * aenv   ; SCALE AUDIO SIGNAL WITH FLTK GAIN SLIDER AND ENVELOPE
aresR     =         aresR * gkgain * aenv   ; SCALE AUDIO SIGNAL WITH FLTK GAIN SLIDER AND ENVELOPE
garecL    =         garecL + aresL          ; ADD LOCAL AUDIO TO GLOBAL RECORD AUDIO VARIABLE
garecR    =         garecR + aresR          ; ADD LOCAL AUDIO TO GLOBAL RECORD AUDIO VARIABLE
          outs      aresL, aresR            ; SEND AUDIO TO OUTPUTS
          endin

          instr     2                       ; MIDI CONTROLLER SYNCHRONISATION
; A MACRO IS DEFINE TO PREVENT CODE REPETITION

; NAME  NUM  MIN    MAX    CURVE
kfreq     ctrl7     1, 1, 0, 1, giconcave
ktrigfreq changed   kfreq
          if ktrigfreq=1 then
gkfreq    scale     kfreq, 15000, 20
          endif                             ; EXPAND MACRO
kband     ctrl7     1, 2, 0, 1, giconcave
ktrigband changed   kband
          if ktrigband=1 then
gkband    scale     kband, 5, 0.01
          endif                             ; EXPAND MACRO
kspeed    ctrl7     1, 3, 0, 1, giconcave
ktrigspeed changed   kspeed
          if ktrigspeed=1 then
gkspeed   scale     kspeed, 2, 0.125
          endif                             ; EXPAND MACRO
          endin

          instr     99                      ; RECORDING INSTRUMENT
          if gkrecord=1 then                ; IF 'Record' switch is on...
; OPCODE FILENAME               | FORMAT | OUT1  | OUT2 etc...
          endif
          clear     garecL, garecR          ; CLEAR GLOBAL AUDIO RECORD VARIABLES
          endin
</CsInstruments>
<CsScore>
i 2 0 36  ; MIDI/FLTK SYNCHRONIZATION
; a MIDI keyboard can play instrument 1: p4 = MIDI key, p5 = velocity
i 1 0 14 0 0
</CsScore>
</CsoundSynthesizer>
