<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-eqfil-band.csd: eqfil: One Equalizer Band
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; FLTK INTERFACE CODE

; LABEL   | WIDTH | HEIGHT | X | Y

; SWITCHES                           ON | OFF | TYPE | WIDTH | HEIGHT | X | Y | OPCODE | INS | STARTTIM | IDUR
gkOnOff   init      1                         ; On/Off
gkstor    init      0                         ; Store Internal Space

; VALUE DISPLAY BOXES   LABEL  | WIDTH | HEIGHT | X | Y

; SLIDERS                   MIN    |  MAX  | EXP | TYPE | DISP | WIDTH | HEIGHT | X | Y
gkcf      init      800                       ; Cutoff Frequency, 20 to 20000
gkbw      init      200                       ; Bandwidth, 1 to 10000
gkgain    init      4                         ; Gain, 0.001 to 8
gkamp     init      0.5                       ; Output Amplitude, 0 to 1

; SET INITIAL VALUES OF FLTK VALUATORS
; VALUE | HANDLE

; INSTRUCTIONS AND INFO PANEL

; TEXT BOXES            TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

; END OF FLTK INTERFACE CODE

          instr     1
          if gkOnOff=0 then                   ; IF On/Off SWITCH IS SET TO 'OFF'...
          turnoff                             ; TURN THIS INSTRUMENT OFF
          endif                               ; END OF CONDITIONAL BRANCHING
kporttime linseg    0, 0.001, 0.005           ; CREATE A VARIABLE FUNCTION THAT RAPIDLY RAMPS UP TO A SET VALUE
kcf       portk     gkcf, kporttime           ; SMOOTH MOVEMENT OF SLIDER VARIABLE
; OUTPUTS OPCODE FILE           | SPEED | INSKIP | LOOPING (0=OFF 1=ON)
asigL, asigR diskin2   "Seashore.wav", 1, 0, 1 ; GENERATE 2 AUDIO SIGNALS FROM A STEREO SOUND FILE (NOTE THE USE OF GLOBAL VARIABLES)
ktrig     changed   gkstor
          if ktrig=1 then
          reinit    UPDATE
          endif
UPDATE:
aresL     eqfil     asigL, kcf, gkbw, gkgain, i(gkstor)
aresR     eqfil     asigR, kcf, gkbw, gkgain, i(gkstor)
          rireturn
          outs      aresL*gkamp, aresR*gkamp  ; SEND FILTER OUTPUT TO THE AUDIO OUTPUTS
          endin
</CsInstruments>
<CsScore>
i 1 0 14
</CsScore>
</CsoundSynthesizer>
