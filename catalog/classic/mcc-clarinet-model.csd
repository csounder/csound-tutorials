<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-clarinet-model.csd: A Clarinet
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; FLTK INTERFACE CODE
; LABEL   | WIDTH | HEIGHT | X | Y

; BUTTONS                                 ON | OFF | TYPE | WIDTH | HEIGHT | X | Y | OPCODE | INS | STARTTIM | DUR
gkOnOff   init      1              ; Blow / Off (MIDI)

; VALUE DISPLAY BOXES LABEL  | WIDTH | HEIGHT | X |  Y

; SLIDERS                      MIN |   MAX  | EXP | TYPE |  DISP    | WIDTH | HEIGHT | X  | Y
gkamp     init      0.3            ; Amplitude, 0 to 1
gkfreq    init      750            ; Frequency, 20 to 20000
gkstiff   init      .3             ; Reed Stiffness, -.44 to -.18
gkngain   init      .1             ; Noise Gain, 0 to 5
gkatt     init      .03            ; Attack Time (i-rate in seconds), 0 to 1
gkdetk    init      .03            ; Decay Time (i-rate in seconds), 0 to 1
gkvibf    init      5              ; Vibrato Frequency, 0 to 30
gkvibamp  init      .1             ; Vibrato Amplitude, 0 to .3
gkminfreq init      20             ; Minimum Frequency (i-rate), 20 to 20000
; SET INITIAL VALUES FOR SLIDERS |VALUE |HANDLE

; INSTRUCTIONS AND INFO PANEL
; TEXT BOXES            TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

; END OF FLTK INTERFACE CODE
          instr     1              ; MIDI ACTIVATED INSTRUMENT
          if p4 == 0 then          ; SENSE FLTK ON/OFF SWITCH
          turnoff                  ; TURNOFF THIS INSTRUMENT IMMEDIATELY
          endif
ioct      =         octmidinn(p4)  ; READ NOTE VALUES FROM MIDI INPUT IN THE 'OCT' FORMAT
iamp      =         p5/127         ; AMPLITUDE IS READ FROM INCOMING MIDI NOTE
; kpres aftouch 1, 5  ;AFTERTOUCH CONTROL OF BOW PRESSURE
; kpres ctrl7 1, 1, 1, 5 ;MOD. WHEEL CONTROL OF BOW PRESSURE
; kpres = gkpres
; PITCH BEND INFORMATION IS READ
iSemitoneBendRange =         2     ; PITCH BEND RANGE IN SEMITONES (WILL BE DEFINED FURTHER LATER) - SUGGESTION - THIS COULD BE CONTROLLED BY AN FLTK COUNTER
imin      =         0              ; EQUILIBRIUM POSITION
imax      =         iSemitoneBendRange * .0833333 ; MAX PITCH DISPLACEMENT (IN oct FORMAT)
kbend     init      0              ; PITCH BEND VARIABLE (IN oct FORMAT)
kfreq     =         cpsoct(ioct+ kbend)
aenv      linsegr   1, 3600, 1, i(gkdetk), 0 ; THIS ENVELOPE, ALTHOUGH NOT USED AS A CONTROL SIGNAL FOR ANYTHING, SERVES TO KEEP THE INSTRUMENT RUNNING AFTER A NOTE OF HAS BEEN RECEIVED TO FACILITATE THE DECCAY TIME FOR wgclar
ifn       =         1              ; WAVEFORM FUNCTION TABLE FOR THE SHAPE OF THE VIBRATO - SHOULD NORMALLY JUST BE A SINE WAVE OR SOMETHING SIMILAR
kSwitch   changed   gkminfreq, gkatt, gkdetk
          if kSwitch=1 then        ; IF I-RATE VARIABLE CHANGE TRIGGER IS '1'...
          reinit    UPDATE         ; BEGIN A REINITIALISATION PASS FROM LABEL 'UPDATE'
          endif
UPDATE:
; AN AUDIO SIGNAL IS CREATED USING THE wgclar OPCODE. NOTE THAT I-RATE VARIABLES MUST BE CONVERTED FROM K-RATE TO I-RATE SLIDERS
aclarinet wgclar    gkamp*iamp, kfreq, gkstiff, i(gkatt), i(gkdetk), gkngain, gkvibf, gkvibamp, ifn, i(gkminfreq)
          rireturn                 ; RETURN FROM REINITIALISATION PASS TO PERFORMANCE TIME PASSES
          outs      (aclarinet * aenv)*5.1, (aclarinet * aenv)*5.1
          endin

          instr     2              ; FLTK TRIGGERED INSTRUMENT
          if gkOnOff=0 then        ; IF On/Off SWITCH IS SET TO 'OFF'...
          turnoff                  ; TURN THIS INSTRUMENT OFF
          endif                    ; END OF CONDITIONAL BRANCHING
kSwitch   changed   gkminfreq, gkatt, gkdetk
          if kSwitch=1 then        ; IF I-RATE VARIABLE CHANGE TRIGGER IS '1'...
          reinit    UPDATE         ; BEGIN A REINITIALISATION PASS FROM LABEL 'UPDATE'
          endif
UPDATE:
aenv      linsegr   1, 3600, 1, i(gkdetk), 0 ; THIS ENVELOPE, ALTHOUGH NOT USED AS A CONTROL SIGNAL FOR ANYTHING, SERVES TO KEEP THE INSTRUMENT RUNNING AFTER A NOTE OF HAS BEEN RECEIVED TO FACILITATE THE DECCAY TIME FOR wgclar
ifn       =         1              ; WAVEFORM FUNCTION TABLE FOR THE SHAPE OF THE VIBRATO - SHOULD NORMALLY JUST BE A SINE WAVE OR SOMETHING SIMILAR
; AN AUDIO SIGNAL IS CREATED USING THE wgclar OPCODE. NOTE THAT I-RATE VARIABLES MUST BE CONVERTED FROM K-RATE TO I-RATE SLIDERS
aclarinet wgclar    gkamp, gkfreq, gkstiff, i(gkatt), i(gkdetk), gkngain, gkvibf, gkvibamp, ifn, i(gkminfreq)
          rireturn                 ; RETURN FROM REINITIALISATION PASS TO PERFORMANCE TIME PASSES
          outs      (aclarinet * aenv)*5.1, (aclarinet * aenv)*5.1
          endin
</CsInstruments>
<CsScore>
f 1 0 131072 10 1  ; SINE WAVE (USED FOR VIBRATO)

; a MIDI keyboard can play instrument 1: p4 = MIDI key, p5 = velocity
i 2 0 14 0 0
</CsScore>
</CsoundSynthesizer>
