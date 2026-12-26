<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-pd-half.csd: Phase Distortion with pdhalf
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; FLTK INTERFACE CODE
; LABEL    | WIDTH | HEIGHT | X | Y

; BORDERS    ITYPE, IFONT, ISIZE, IWIDTH, IHEIGHT, IX, IY

; ON | OFF | TYPE | WIDTH | HEIGHT | X | Y | OPCODE | INS | STARTTIM | IDUR
gkOnOff   init      1                                           ; On / Off-MIDI

; VALUE DISPLAY BOXES    WIDTH | HEIGHT | X |  Y

; SLIDERS                     MIN  |   MAX | EXP | TYPE |  DISP        | WIDTH | HEIGHT | X | Y
gkamp     init      0.15                                        ; Amplitude, 0 to 1
gkfreq    init      400                                         ; Frequency (FLTK mode), 1 to 2000
gkShapeAmount init      0.6                                     ; Phase Distortion Amount (FLTK mode), -1 to 1
; KNOBS       MIN  | MAX | EXP | TYPE |   DISP   | WIDTH | X | Y
gkstrlevS init      0                                           ; Level, -1 to 1
gkatttimS init      .005                                        ; Envelope: Attack, .001 to 8
gkattlevS init      1                                           ; Level 2, -1 to 1
gkdectimS init      1                                           ; Envelope: Decay, .001 to 8
gksuslevS init      0                                           ; Envelope: Sustain, -1 to 1
gkreltimS init      .5                                          ; Envelope: Release, 0 to 8
gkrellevS init      0                                           ; Level 3, -1 to 1
gkvel     init      1                                           ; Velocity, 0 to 1
gkstrlevA init      0                                           ; Amplitude envelope: Level, 0 to 1
gkatttimA init      .005                                        ; Amplitude envelope: Attack, .001 to 8
gkattlevA init      1                                           ; Amplitude envelope: Level 2, 0 to 1
gkdectimA init      1                                           ; Amplitude envelope: Decay, .001 to 8
gksuslevA init      1                                           ; Amplitude envelope: Sustain, 0 to 1
gkreltimA init      .5                                          ; Amplitude envelope: Release, 0 to 8
gkrellevA init      0                                           ; Amplitude envelope: Level 3, 0 to 1
gkLFOdepS init      0                                           ; Shape amount LFO: Depth, 0 to 1
gkLFOratS init      1                                           ; Shape amount LFO: Rate, 0 to 16
gkLFOdelS init      0                                           ; Shape amount LFO: Delay, 0 to 5
gkLFOrisS init      0                                           ; Shape amount LFO: Rise, 0 to 5
; GENERAL_TEXT_SETTINGS   SIZE | FONT |  ALIGN | RED | GREEN | BLUE

; BUTTON BANKS    TYPE | NUMX | NUMY | WIDTH | HEIGHT | X |  Y | OPCODE
gkfn      init      0
gktype    init      0
; GENERAL_TEXT_SETTINGS   SIZE | FONT |  ALIGN | RED | GREEN | BLUE

; TEXT BOXES        TYPE | FONT | SIZE | WIDTH | HEIGHT | X |  Y

; SET INITIAL VALUES FOR SLIDERS  |VALUE | HANDLE

; INSTRUCTIONS AND INFO PANEL
; TEXT BOXES            TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

; END OF FLTK INTERFACE CODE

giwave1   ftgen     1, 0, 131072, 11, 1                         ; COSINE
giwave2   ftgen     2, 0, 131072, 10, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0 ; ODD PARTIALS
giwave3   ftgen     3, 0, 131072, 9, 1, 1, 270, 2, 1, 270, 4, 1, 270, 8, 1, 270, 16, 1, 270, 32, 1, 270 ; OCTAVES PARTIALS
gisqu     ftgen     0, 0, 131072, 7, 1, 65536, 1, 0, -1, 65537, -1 ; SQUARE WAVE
giwave4   ftgen     4, 0, 131072, 30, gisqu, 1, 20, sr, 0       ; BANDLIMITED SQUARE WAVE
giwave5   ftgen     5, 0, 131072, 11, 40, 1, 1.1                ; BUZZ WAVEFORM
giwave6   ftgen     6, 0, 131072, 19, 3, 1, 0, 0, 7, 0.5, 0, 0, 13, 0.1, 0, 0 ; SELECTED HARMONICS WAVEFORM
          instr     1                                           ; MIDI ACTIVATED INSTRUMENT
ktrig     changed   gkfn                                        ; TEST WHETHER INPUT ARGUMENTS HAVE CHANGED. IF ANY OF THEM HAVE, OUTPUT A '1' OTHERWISE OUTPUT ZERO.
          if ktrig=1 then                                       ; IF 'ktrig' IS '1'...
          reinit    UPDATE                                      ; BEGIN A REINITIALIZATION PASS AT LABEL 'UPDATE'
          endif                                                 ; END OF CONDITIONALIZATION PASS
ibipolar  =         0                                           ; UNIPOLAR/BIPOLAR SWITCH (0=UNIPOLAR 1=BIPOLAR)
ifullscale =         1                                          ; FULLSCALE VALUE
icps      =         cpsmidinn(p4)
; PITCH BEND INFORMATION IS READ
iSemitoneBendRange =         2                                  ; PITCH BEND RANGE IN SEMITONES (WILL BE DEFINED FURTHER LATER) - SUGGESTION - THIS COULD BE CONTROLLED BY AN FLTK COUNTER
kbend     pchbend   0, iSemitoneBendRange*2                     ; PITCH BEND VARIABLE (IN oct FORMAT)
kfreq     =         icps * semitone(kbend)
aosc      phasor    kfreq                                       ; DEFINE A PHASOR
kShapeEnv cossegr   i(gkstrlevS), i(gkatttimS), i(gkattlevS), i(gkdectimS), i(gksuslevS), 36000, i(gksuslevS), i(gkreltimS), i(gkrellevS) ; ENVELOPE USED TO MODULATE 'SHAPE AMOUNT'
ivel      =         p5/127
kShapeEnv =         kShapeEnv * (gkvel * ivel)
kLFOenv   linseg    0, i(gkLFOdelS)+0.00001, 0, i(gkLFOrisS)+0.00001, 1, 1, 1
kShapeLFO lfo       gkLFOdepS*kLFOenv, gkLFOratS, 1             ; TRIANGLE WAVEFORM
kShapeAmount limit     kShapeEnv+kShapeLFO, -1, 1
aAmpEnv   linsegr   i(gkstrlevA), i(gkatttimA), i(gkattlevA), i(gkdectimA), i(gksuslevA), i(gkreltimA), i(gkrellevA) ; ENVELOPE USED TO MODULATE AMPLITUDE
apd1      pdhalf    aosc, kShapeAmount, ibipolar, ifullscale    ; PHASE DISTORT THE PHASOR (aosc) CREATED 4 LINES ABOVE
apd2      pdhalfy   aosc, kShapeAmount, ibipolar, ifullscale    ; PHASE DISTORT THE PHASOR (aosc) CREATED 4 LINES ABOVE
          if gktype=0 then
apd       =         apd1
          elseif gktype=1 then
apd       =         apd2
          endif
UPDATE:                                                         ; LABEL FOR WHERE TO BEGIN REINITIALISATION PASS
aout      tablei    apd, i(gkfn)+1, 1                           ; READ WAVEFORM USING PHASE DISTORTED WAVEFORM
          rireturn                                              ; RETURN TO PERFORMANCE
          outs      (aout * gkamp * aAmpEnv)*5.7, (aout * gkamp * aAmpEnv)*5.7 ; SEND AUDIO TO OUTPUTS
          endin

          instr     2                                           ; FLTK TRIGGERED INSTRUMENT
kporttime linseg    0, 0.001, 0.05
kfreq     portk     gkfreq, kporttime
kShapeAmount portk     gkShapeAmount, kporttime
ktrig     changed   gkfn                                        ; TEST WHETHER INPUT ARGUMENTS HAVE CHANGED. IF ANY OF THEM HAVE, OUTPUT A '1' OTHERWISE OUTPUT ZERO.
          if ktrig=1 then                                       ; IF 'ktrig' IS '1'...
          reinit    UPDATE                                      ; BEGIN A REINITIALISATION PASS AT LABEL 'UPDATE'
          endif                                                 ; END OF CONDITIONAL PASS
          if gkOnOff!=0 kgoto CONTINUE                          ; SENSE IF FLTK INSTRUMENT ON/OFF SWITCH IS NOT OFF (IN WHICH CASE SKIP THE NEXT LINE)
          turnoff                                               ; TURN THIS INSTRUMENT OFF IMMEDIATELY
CONTINUE:                                                       ; A LABEL
ibipolar  =         0                                           ; UNIPOLAR/BIPOLAR SWITCH (0=UNIPOLAR 1=BIPOLAR)
ifullscale =         1                                          ; FULLSCALE VALUE
aosc      phasor    kfreq                                       ; DEFINE A PHASOR
kLFOenv   linseg    0, i(gkLFOdelS)+0.00001, 0, i(gkLFOrisS)+0.00001, 1, 1, 1
kShapeLFO lfo       gkLFOdepS*kLFOenv, gkLFOratS, 1             ; TRIANGLE WAVEFORM
kShapeAmount limit     kShapeAmount+kShapeLFO, -1, 1
apd1      pdhalf    aosc, kShapeAmount, ibipolar, ifullscale    ; PHASE DISTORT THE PHASOR (aosc) CREATED 4 LINES ABOVE
apd2      pdhalfy   aosc, kShapeAmount, ibipolar, ifullscale    ; PHASE DISTORT THE PHASOR (aosc) CREATED 4 LINES ABOVE
          if gktype=0 then
apd       =         apd1
          elseif gktype=1 then
apd       =         apd2
          endif
UPDATE:                                                         ; LABEL FOR WHERE TO BEGIN REINITIALISATION PASS
aout      tablei    apd, i(gkfn)+1, 1                           ; READ WAVEFORM USING PHASE DISTORTED WAVEFORM
          rireturn                                              ; RETURN TO PERFORMANCE
          outs      (aout * gkamp)*5.7, (aout * gkamp)*5.7      ; SEND AUDIO TO OUTPUTS
          endin
</CsInstruments>
<CsScore>
; a MIDI keyboard can play instrument 1: p4 = MIDI key, p5 = velocity
i 2 0 14 0 0
</CsScore>
</CsoundSynthesizer>
