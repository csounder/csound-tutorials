<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-sample-hold-lfo.csd: Sample and Hold an LFO
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; LABEL               | WIDTH | HEIGHT | X | Y

; BORDERS    ITYPE, IFONT, ISIZE, IWIDTH, IHEIGHT, IX, IY

; SWITCHES                                   ON | OFF | TYPE | WIDTH | HEIGHT | X | Y | OPCODE | INS | STARTTIM | DUR
gkOnOff   init      1                             ; Note On/Off
gkEnvOnOff init      1                            ; Envelope On/Off

; VALUE DISPLAY BOXES LABEL  | WIDTH | HEIGHT | X |  Y

; SLIDERS                    MIN | MAX | EXP | TYPE |   DISP   | WIDTH | HEIGHT | X  | Y
gkgain    init      0.7                           ; Output Gain, 0 to 1
gkSHrate  init      5                             ; Sample and Hold Trigger Rate, 0.1 to 50
gkLFOrate init      0.5                           ; LFO Rate, 0.01 to 10
gkLFOrange init      2                            ; LFO Range, 0.01 to 4
gkLFOoffset init      7                           ; LFO Offset, 5 to 11
gkEnvDur  init      0.8                           ; Envelope Duration, 0.05 to 3

; FLBUTBANK  TYPE | NUMX | NUMY | WIDTH | HEIGHT | X | Y | IOPCODE | P1 | P2 | P3
gkSourceType init      2
gkSound   init      0
; GENERAL_TEXT_SETTINGS   SIZE | FONT | ALIGN | RED | GREEN | BLUE

; TEXT BOXES     TYPE | FONT | SIZE | WIDTH | HEIGHT | X  | Y

; SET INITIAL VALUES OF FLTK VALUATORS
; VALUE | HANDLE

; INSTRUCTIONS AND INFO PANEL

; TEXT BOXES            TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

gisine    ftgen     0, 0, 65536, 10, 1

          instr     1                             ; SAMPLE AND HOLD NOTE SEQUENCER
          if gkOnOff=0 then                       ; IF ON/OFF SWITCH IS 'OFF'...
          turnoff                                 ; TURN OFF THIS INSTRUMENT
          endif                                   ; END OF CONDITIONAL BRANCH
; MAKE VARIOUS SETTINGS BASED ON LFO TYPE CHOICE
          if gkSourceType=0 then
kLFOtype  =         0                             ; SINE WAVE
          elseif gkSourceType=1 then
kLFOtype  =         1                             ; TRIANGLE
          elseif gkSourceType=2 then
kLFOtype  =         5                             ; SAWTOOTH DOWN (UNIPOLAR)
          elseif gkSourceType=3 then
kLFOtype  =         4                             ; SAWTOOTH UP (UNIPOLAR)
          endif
          if gkSourceType=4 then
aoct      noise     gkLFOrange, 0                 ; NOISE WAVEFORM
          else
ktrig     changed   kLFOtype                      ; GENERATE A 'BANG' TRIGGER (MOMENTARY '1') IF LFO TYPE SELECTION IS CHANGED
          if ktrig=1 then                         ; IF 'BANG' IS RECEIVED...
          reinit    RESTART_LFO                   ; BEGIN A REINITIALISATION PASS BEGINNING FROM LABEL 'RESTART_LFO'
          endif                                   ; END OF CONDITIONAL BRANCH
RESTART_LFO:                                      ; LABEL
aoct      lfo       gkLFOrange, gkLFOrate, i(kLFOtype) ; LFO GENERATES FREQUENCY VALUES FOR OSCILLATOR
          rireturn                                ; RETURN FROM REINITIALISATION PASS
          if gkSourceType=2||gkSourceType=3 then  ; SAWTOOTH WAVEFORMS WITH lfo OPCODE ARE UNIPOLAR. WE WILL RE-RANGE LFO OUTPUT SO THAT IT IS BI-POLAR IF EITHER OF THESE TYPES HAS BEEN SELECTED
aoct      =         (aoct * 2) - gkLFOrange       ; RE-RANGE LFO
          endif                                   ; END OF CONDITIONAL BRANCH
          endif                                   ; END OF CONDITIONAL BRANCH
kgate     metro     gkSHrate                      ; TRAIN OF GATE TRIGGERS TO BE USED BY SAMPLE AND HOLD MECHANISM
          if gkEnvOnOff=1 then                    ; IF 'ENVELOPE' OPTION HAS BEEN SELECTED...
; ALSO RESTART A PERCUSSIVE ENVELOPE WHENEVER A GATE TRIGGER IS RECEIVED TO ARTICULATE CHANGES IN PITCH IN THE OSCILLATOR
          if kgate=1 then                         ; IF TRIGGER IS RECEIVED (I.E. = 1)...
          reinit    RESTART_ENVELOPE              ; RE-INITIALISE FROM LABEL 'RESTART_ENVELOPE'
          endif                                   ; END OF CONDITIONAL BRANCH
RESTART_ENVELOPE:                                 ; A LABEL
aenv      expseg    0.001, 0.01, 1, i(gkEnvDur), 0.0001 ; PERCUSSIVE TYPE AMPLITUDE ENVELOPE
          rireturn                                ; RETURN FROM RE-INITIALISATION PASS TO NORMAL PERFORMANCE PASSES
aenv      tone      aenv, 500                     ; SMOOTH AMPLITUDE ENVELOPE A LITTLE (TO REMOVE CLICKS WHENEVER AN ENVELOPE IS INTERRUPTED BY A RE-INITIALISATION)
          else                                    ; OTHERWISE...
aenv      =         1                             ; AMPLITUDE IS A CONSTANT (NO ENVELOPE)
          endif                                   ; END OF CONDITIONAL BRANCH
aoct      samphold  aoct + gkLFOoffset, kgate     ; APPLY SAMPLE-AND-HOLD TO THE LFO GENERATED FREQUENCY VALUES (AND ADD AN OFFSET)

; A SIMPLE SINE WAVE SONIFICATION
          if gkSound==0 then
asig      poscil    0.7*aenv*gkgain, cpsoct(aoct), gisine ; AUDIO OSCILLATOR
          outs      asig, asig                    ; SEND AUDIO TO OUTPUTS

; A MORE COMPLEX SYNTH SONIFICATION
          else
koct      downsamp  aoct                          ; NEED TO DOWNSAMPLE TO K-RATE FOR vco2
asig      vco2      0.4*gkgain, cpsoct(koct)      ; CREATE A VCO SAWTOOTH OSCILLATOR
kcfbas    rspline   7, 12, 0.05, 0.2              ; FILTER FREQ. BASE VALUE
kenvdep   rspline   0, 2, 0.1, 0.5                ; FILTER FREQ. ENVELOPE DEPTH
kcfenv    loopseg   gkSHrate, 0, 0, kenvdep, 1, 0 ; FILTER FREQ. ENVELOPE
kres      rspline   0.4, 0.85, 0.05, 0.2          ; FILTER RESONANCE
kdist     rspline   0, 10, 0.1, 0.2               ; FILTER DISTORTION
afilt     lpf18     asig, cpsoct(kcfenv+kcfbas), kres, kdist ; FILTER THE SAWTOOTH AUDIO
asig      balance   afilt, asig                   ; BALANCE THE SIGNAL TO PREVENT LARGE VARIATIONS IN AMPLITUDE WHEN DISTORTION OR RESONANCE ARE HIGH
asig      =         asig* aenv                    ; APPLY THE AMPLITUDE ENVELOPE
atimL     rspline   10, 100, 0.01, 0.1            ; LEFT CHANNEL DELAY TIME
atimR     rspline   10, 100, 0.01, 0.1            ; RIGHT CHANNEL DELAY TIME
aL        vdelay    asig, atimL, 1000             ; CREATE LEFT CHANNEL DELAY
aR        vdelay    asig, atimR, 1000             ; CREATE RIGHT CHANNEL DELAY
kRvTim    rspline   0.5, 0.9, 0.05, 0.2           ; REVERB TIME
kRvMix    rspline   0, 1, 0.03, 0.09              ; REVERB MIX
aRvL, aRvR reverbsc  aL, aR, 0.5, 8000            ; STEREO REVERB SIGNAL CREATED
          outs      aL+aRvL*kRvMix, aR+aRvR*kRvMix ; SEND AUDIO TO OUPUT
          endif
          endin
</CsInstruments>
<CsScore>
i 1 0 14
</CsScore>
</CsoundSynthesizer>
