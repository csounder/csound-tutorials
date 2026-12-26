<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-flute-model.csd: A Flute
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          seed      0
; FLTK INTERFACE CODE

; LABEL   | WIDTH | HEIGHT | X | Y

; BUTTONS                                    ON | OFF | TYPE | WIDTH | HEIGHT | X | Y | OPCODE | INS | STARTTIM | DUR
gkOnOff   init      1                         ; On (FLTK) / Off (MIDI)
gkMonoStereo init      1                      ; Mono / Stereo

; VALUE DISPLAY BOXES LABEL  | WIDTH | HEIGHT | X |  Y

; SLIDERS                      MIN |   MAX  | EXP | TYPE |  DISP    | WIDTH | HEIGHT | X  | Y
gkamp     init      0.2                       ; Amplitude: Amplitude, 0 to 1
gkfreq    init      750                       ; Frequency, 20 to 20000
gkjet     init      .34                       ; Air jet, 0 to 10
gkatt     init      .1                        ; Attack time, 0 to 1
gkdek     init      .1                        ; Decay time, 0 to 1
gkngain   init      .1                        ; Amplitude: Amplitude of Breath Noise, 0 to 1
gkvibf    init      5                         ; Vibrato: Frequency, -30 to 30
gkvibamp  init      .1                        ; Vibrato: Amplitude, 0 to 3
gkminfreq init      20                        ; Minimum frequency, 20 to 20000
gkjetrf   init      .08                       ; Amount of Reflection of Breath Jet (i-rate), 0 to 1
gkendrf   init      1                         ; Breath Jet Reflection Coefficient (i-rate), 0 to 1

; BORDERS    TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

; TEXT BOXES      TYPE | FONT | SIZE | WIDTH | HEIGHT | X |  Y

; BUTTONS                              ON | OFF | TYPE | WIDTH | HEIGHT | X | Y | OPCODE | INS | STARTTIM | DUR
gkJetEnv  init      0                         ; On / Off
gkNseEnv  init      0                         ; On / Off

; VALUE DISPLAY BOXES LABEL  | WIDTH | HEIGHT | X |  Y

; KNOBS       MIN    |   MAX | EXP|  TYPE |  DISP    | WIDTH | X |  Y
gkJlev1   init      1                         ; Jet envelope: Level 1, 0.005 to 10
gkJtim1   init      0.1                       ; Jet envelope: Time 1, 0.001 to 5
gkJlev2   init      10                        ; Jet envelope: Level 2, 0.005 to 10
gkJtim2   init      0.1                       ; Jet envelope: Time 2, 0.001 to 5
gkJSusLev init      1                         ; Jet envelope: Sustain level, 0.005 to 10
gkJRelTim init      0.1                       ; Jet envelope: Release time, 0.001 to 5
gkJRelLev init      1                         ; Jet envelope: Release level, 0.005 to 10
gkNAttLev init      1                         ; Noise envelope: Attack level, -1 to 1
gkNAttTim init      0.15                      ; Noise envelope: Attack time, 0.001 to 5
gkNSusLev init      0                         ; Noise envelope: Sustain level, -1 to 1
gkNRelTim init      0.05                      ; Noise envelope: Release time, 0.001 to 5
gkNRelLev init      0.5                       ; Noise envelope: Release level, -1 to 1
gkHPF     init      100                       ; Filter: Highpass, 20 to 20000
gkLPF     init      4000                      ; Filter: Lowpass, 20 to 20000
gkAAttTim init      0.1                       ; Amplitude envelope: Attack time, 0.001 to 5
gkASusLev init      0.141                     ; Amplitude envelope: Sustain level, 0 to 1
gkARelTim init      0.1                       ; Amplitude envelope: Release time, 0.001 to 5
gkRvbSend init      0.2                       ; Reverb: Send, 0 to 1
gkRvbSize init      0.8                       ; Reverb: Size, 0.5 to 0.99

; SET INITIAL VALUES FOR VALUATORS

; INSTRUCTIONS AND INFO PANEL
; TEXT BOXES            TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

; END OF FLTK INTERFACE CODE
gisine    ftgen     0, 0, 131072, 10, 1       ; SINE WAVE (USED FOR VIBRATO)
gasendL, gasendR init      0
          instr     1                         ; MIDI ACTIVATED INSTRUMENT
          if p4 == 0 then                     ; SENSE FLTK ON/OFF SWITCH
          turnoff                             ; TURNOFF THIS INSTRUMENT IMMEDIATELY
          endif
ioct      =         octmidinn(p4)             ; READ NOTE VALUES FROM MIDI INPUT IN THE 'OCT' FORMAT
iamp      =         p5/127                    ; AMPLITUDE IS READ FROM INCOMING MIDI NOTE
; kpres aftouch 1, 5  ;AFTERTOUCH CONTROL OF BOW PRESSURE
; kpres ctrl7 1, 1, 1, 5 ;MOD. WHEEL CONTROL OF BOW PRESSURE
; kpres = gkpres
; PITCH BEND INFORMATION IS READ
iSemitoneBendRange =         2                ; PITCH BEND RANGE IN SEMITONES (WILL BE DEFINED FURTHER LATER) - SUGGESTION - THIS COULD BE CONTROLLED BY AN FLTK COUNTER
imin      =         0                         ; EQUILIBRIUM POSITION
imax      =         iSemitoneBendRange * .0833333 ; MAX PITCH DISPLACEMENT (IN oct FORMAT)
kbend     init      0                         ; PITCH BEND VARIABLE (IN oct FORMAT)
kfreq     =         cpsoct(ioct+ kbend)
ifn       =         1                         ; WAVEFORM FUNCTION TABLE FOR THE SHAPE OF THE VIBRATO - SHOULD NORMALLY JUST BE A SINE WAVE OR SOMETHING SIMILAR
kSwitch   changed   gkminfreq, gkjetrf, gkendrf, gkatt, gkdek ; GENERATE A MOMENTARY '1' VALUE THROUGH VARIABLE kSwitch IF ANY OF ITS INPUT VARIABLE CHANGE
          if kSwitch=1 then                   ; IF I-RATE VARIABLE CHANGE TRIGGER IS '1'...
          reinit    UPDATE                    ; BEGIN A REINITIALISATION PASS FROM LABEL 'UPDATE'
          endif
kporttime linseg    0, 0.001, 0.05
          if i(gkJetEnv)==1 then              ; air jet envelope
; envelope
kjet      expsegr   i(gkJlev1), i(gkJtim1), i(gkJlev2), i(gkJtim2), i(gkJSusLev), i(gkJRelTim), i(gkJRelLev)
          else
kjet      portk     gkjet, kporttime
          endif
          if i(gkNseEnv)==1 then              ; noise gain envelope
; envelope
kngain    linsegr   i(gkNAttLev), i(gkNAttTim), i(gkNSusLev), i(gkNRelTim), i(gkNRelLev)
kngain    limit     gkngain+kngain, 0, 1
          else
kngain    portk     gkngain, kporttime
          endif
aenv      expsegr   1, i(gkAAttTim), i(gkASusLev)+0.001, i(gkdek)+i(gkARelTim), 0.001 ; amplitude envelope
aenv      =         aenv - 0.001
UPDATE:
; ; stereo / mono
          if i(gkMonoStereo)==1 then
; AN AUDIO SIGNAL IS CREATED USING THE wgflute OPCODE. NOTE THAT I-RATE VARIABLES MUST BE CONVERTED TO I-RATE FROM K-RATE SLIDERS
afluteL   wgflute   gkamp, kfreq, kjet, i(gkatt), i(gkdek), kngain, gkvibf, gkvibamp, gisine, i(gkminfreq), i(gkjetrf), i(gkendrf)
afluteR   wgflute   gkamp, kfreq, kjet, i(gkatt), i(gkdek), kngain, gkvibf, gkvibamp, gisine, i(gkminfreq), i(gkjetrf), i(gkendrf)
          rireturn                            ; RETURN FROM A REINITIALIZATION PASS TO PERFORMANCE TIME PASSES
afluteL   buthp     afluteL, gkHPF
afluteL   butlp     afluteL, gkLPF
afluteR   buthp     afluteR, gkHPF
afluteR   butlp     afluteR, gkLPF
afluteL   =         afluteL * aenv
afluteR   =         afluteR * aenv
          outs      afluteL*2.4, afluteR*2.4  ; SEND AUDIO OUTPUTS
gasendL   =         gasendL + (afluteL * gkRvbSend)
gasendR   =         gasendR + (afluteR * gkRvbSend)
          else
; AN AUDIO SIGNAL IS CREATED USING THE wgflute OPCODE. NOTE THAT I-RATE VARIABLES MUST BE CONVERTED TO I-RATE FROM K-RATE SLIDERS
aflute    wgflute   gkamp, kfreq, kjet, i(gkatt), i(gkdek), kngain, gkvibf, gkvibamp, gisine, i(gkminfreq), i(gkjetrf), i(gkendrf)
          rireturn                            ; RETURN FROM A REINITIALIZATION PASS TO PERFORMANCE TIME PASSES
aflute    buthp     aflute, gkHPF
aflute    butlp     aflute, gkLPF
aflute    =         aflute * aenv
          outs      aflute*2.4, aflute*2.4    ; SEND AUDIO OUTPUTS
gasendL   =         gasendL + (aflute * gkRvbSend)
gasendR   =         gasendR + (aflute * gkRvbSend)
          endif
          endin

          instr     2                         ; FLTK ACTIVATED INSTRUMENT
          if gkOnOff=0 then                   ; IF ON/OFF SWITCH IS OFF AND NO MIDI NOTES ARE ACTIVE...
          turnoff                             ; ...TURN THIS INSTRUMENT OFF
          endif                               ; END OF CONDITIONAL BRANCHING
kSwitch   changed   gkminfreq, gkjetrf, gkendrf, gkatt, gkdek ; GENERATE A MOMENTARY '1' VALUE THROUGH VARIABLE kSwitch IF ANY OF ITS INPUT VARIABLE CHANGE
          if kSwitch=1 then                   ; IF kSwitch=1 THEN...
          reinit    UPDATE                    ; BEGIN A REINITIALISATION PASS FROM THE GIVEN LABEL
          endif                               ; LABEL
kporttime linseg    0, 0.001, 0.05
kfreq     portk     gkfreq, kporttime
          if i(gkJetEnv)==1 then              ; air jet envelope
; envelope
kjet      expsegr   i(gkJlev1), i(gkJtim1), i(gkJlev2), i(gkJtim2), i(gkJSusLev), i(gkJRelTim), i(gkJRelLev)
          else
kjet      portk     gkjet, kporttime
          endif
          if i(gkNseEnv)==1 then              ; noise gain envelope
; envelope
kngain    linsegr   i(gkNAttLev), i(gkNAttTim), i(gkNSusLev), i(gkNRelTim), i(gkNRelLev)
kngain    limit     gkngain+kngain, 0, 1
          else
kngain    portk     gkngain, kporttime
          endif
aenv      expsegr   1, i(gkAAttTim), i(gkASusLev)+0.001, i(gkdek)+i(gkARelTim), 0.001 ; amplitude envelope
aenv      =         aenv - 0.001
UPDATE:
; ; stereo / mono
          if i(gkMonoStereo)==1 then
; AN AUDIO SIGNAL IS CREATED USING THE wgflute OPCODE. NOTE THAT I-RATE VARIABLES MUST BE CONVERTED TO I-RATE FROM K-RATE SLIDERS
afluteL   wgflute   gkamp, kfreq, kjet, i(gkatt), i(gkdek), kngain, gkvibf, gkvibamp, gisine, i(gkminfreq), i(gkjetrf), i(gkendrf)
afluteR   wgflute   gkamp, kfreq, kjet, i(gkatt), i(gkdek), kngain, gkvibf, gkvibamp, gisine, i(gkminfreq), i(gkjetrf), i(gkendrf)
          rireturn                            ; RETURN FROM A REINITIALIZATION PASS TO PERFORMANCE TIME PASSES
afluteL   buthp     afluteL, gkHPF
afluteL   butlp     afluteL, gkLPF
afluteR   buthp     afluteR, gkHPF
afluteR   butlp     afluteR, gkLPF
afluteL   =         afluteL * aenv
afluteR   =         afluteR * aenv
          outs      afluteL*2.4, afluteR*2.4  ; SEND AUDIO OUTPUTS
gasendL   =         gasendL + (afluteL * gkRvbSend)
gasendR   =         gasendR + (afluteR * gkRvbSend)
          else
; AN AUDIO SIGNAL IS CREATED USING THE wgflute OPCODE. NOTE THAT I-RATE VARIABLES MUST BE CONVERTED TO I-RATE FROM K-RATE SLIDERS
aflute    wgflute   gkamp, kfreq, kjet, i(gkatt), i(gkdek), kngain, gkvibf, gkvibamp, gisine, i(gkminfreq), i(gkjetrf), i(gkendrf)
          rireturn                            ; RETURN FROM A REINITIALIZATION PASS TO PERFORMANCE TIME PASSES
aflute    buthp     aflute, gkHPF
aflute    buthp     aflute, gkHPF
aflute    =         aflute * aenv
          outs      aflute*2.4, aflute*2.4    ; SEND AUDIO OUTPUTS
gasendL   =         gasendL + (aflute * gkRvbSend)
gasendR   =         gasendR + (aflute * gkRvbSend)
          endif
          endin

          instr     999
aL, aR    reverbsc  gasendL, gasendR, gkRvbSize, 3000
          outs      aL*2.4, aR*2.4
          clear     gasendL, gasendR
          endin
</CsInstruments>
<CsScore>
i 999 0 36
; a MIDI keyboard can play instrument 1: p4 = MIDI key, p5 = velocity
i 2 0 14 0 0
</CsScore>
</CsoundSynthesizer>
