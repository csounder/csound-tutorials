<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cbg-gbuzz-synth.csd: Gbuzz Synth
; Iain McCurdy. From The Csound Catalog: Cabbage Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; sr set by host
          seed      0

; Author: Iain McCurdy (2012)

gicos     ftgen     0, 0, 131072, 9, 1, 1, 90 ; FUNCTION TABLE THAT STORES A SINGLE CYCLE OF A COSINE WAVE
gisine    ftgen     0, 0, 131072, 10, 1     ; A SINE WAVE. USED BY THE LFOs.
giwave    ftgen     999, 0, 131073, 10, 1, 0, 1 ; USER WAVEFORM

gasendL, gasendR init      0

; FUNCTION TABLE USED TO RE-MAP THE RELATIONSHIP BETWEEN VELOCITY AND ATTACK TIME
giattscl  ftgen     0, 0, 128, -16, 2, 128, -10, 0.005
giNAttScl ftgen     0, 0, 128, -16, 8, 128, -4, 0.25

gkactive  init      0                       ; Will contain number of active instances of instr 3 when legato mode is chosen. NB. notes in release stage will not be regarded as active.

          opcode    FreqShifter, a, aki
ain, kfshift, ifn xin                       ; READ IN INPUT ARGUMENTS
areal, aimag hilbert   ain                  ; HILBERT OPCODE OUTPUTS TWO PHASE SHIFTED SIGNALS, EACH 90 OUT OF PHASE WITH EACH OTHER
asin      oscili    1, kfshift, ifn, 0
acos      oscili    1, kfshift, ifn, 0.25
; RING MODULATE EACH SIGNAL USING THE QUADRATURE OSCILLATORS AS MODULATORS
amod1     =         areal * acos
amod2     =         aimag * asin
; UPSHIFTING OUTPUT
aFS       =         (amod1 - amod2)
          xout      aFS                     ; SEND AUDIO BACK TO CALLER INSTRUMENT
          endop

          opcode    SsplinePort, k, KkkO    ; DEFINE OPCODE
knum, kporttime, kcurve, iopt xin           ; READ IN INPUT ARGUMENTS
kout      init      i(knum)                 ; INITIALISE TO OUTPUT VALUE (PORTAMENTO APPLIED VALUE)
ktrig     changed   knum                    ; ...GENERATE A TRIGGER IS A NEW NOTE NUMBER IS GENERATED (FROM INSTR. 1)
          if ktrig=1 then                   ; IF A NEW (LEGATO) NOTE HAS BEEN PRESSED
          reinit    S_CURVE                 ; BEGIN A REINITIALISATION PASS FROM LABEL
          endif                             ; END OF CONDITIONAL BRANCH
S_CURVE:                                    ; A LABEL. REINITIALISATION BEGINS FROM HERE.
          if iopt!=0 then                   ; IF ABSOLUTE/PROPORTIONAL SWITCH IS ON... (I.E. PROPORTIONAL)
idiff     =         1+abs(i(knum)-i(kout))  ; ABSOLUTE DIFFERENCE BETWEEN OLD NOTE AND NEW NOTE IN STEPS (+ 1)
kporttime =         kporttime*idiff         ; SCALE PORTAMENTO TIME ACCORDING TO THE NOTE GAP
          endif                             ; END OF CONDITIONAL BRANCH
imid      =         i(kout)+((i(knum)-i(kout))/2) ; SPLINE MID POINT VALUE
isspline  ftgentmp  0, 0, 4096, -16, i(kout), 4096*0.5, i(kcurve), imid, (4096/2)-1, -i(kcurve), i(knum) ; GENERATE 'S' SPLINE
kspd      =         i(kporttime)/kporttime  ; POINTER SPEED AS A RATIO (WITH REFERENCE TO THE ORIGINAL DURATION)
kptr      =         0                       ; POINTER INITIAL VALUE
kout      tablei    kptr, isspline          ; READ VALUE FROM TABLE
kptr      limit     kptr+((ftlen(isspline)/(i(kporttime)*kr))*kspd), 0, ftlen(isspline)-1 ; INCREMENT THE POINTER BY THE REQUIRED NUMBER OF TABLE POINTS IN ONE CONTROL CYCLE AND LIMIT IT BETWEEN FIRST AND LAST TABLE POINT - FINAL VALUE WILL BE HELD IF POINTER ATTEMPTS TO EXCEED TABLE DURATION
          rireturn                          ; RETURN FROM REINITIALISATION PASS
          xout      kout                    ; SEND PORTAMENTOED VALUES BACK TO CALLER INSTRUMENT
          endop

          instr     1                       ; read in widgets
kporttime linseg    0, 0.001, 0.05

gkmul     init      0.1                     ; Main: Power, 0 to 0.97
gklh      init      3                       ; Main: Lowest, 1 to 40
gknh      init      10                      ; Main: Number, 1 to 200
gkjitter  init      0.4                     ; Main: Jitter, 0 to 1
gkwaveform init      3                      ; Main: Waveform, 1 to 3: cosine | sine | user
gkoctave  init      0                       ; Main: Octave, -8 to 8
gkpart1   init      1                       ; Main: Partial 1
gkpart2   init      0                       ; Main: Partial 2
gkpart3   init      1                       ; Main: Partial 3
gkpart4   init      0                       ; Main: Partial 4
gkpart5   init      0                       ; Main: Partial 5
gkpart6   init      0                       ; Main: Partial 6
gkpart7   init      1                       ; Main: Partial 7
gkpart8   init      0                       ; Main: Partial 8
gkpart9   init      0                       ; Main: Partial 9
gkpart10  init      1                       ; Main: Partial 10
gkpart11  init      1                       ; Main: Partial 11
gkpart12  init      0                       ; Main: Partial 12
ktrig     changed   gkpart1, gkpart2, gkpart3, gkpart4, gkpart5, gkpart6, gkpart7, gkpart8, gkpart9, gkpart10, gkpart11, gkpart12
          if ktrig==1 then
          reinit    USER_WAVEFORM
          endif
USER_WAVEFORM:
giwave    ftgen     999, 0, 131073, 10, i(gkpart1), i(gkpart2), i(gkpart3), i(gkpart4), i(gkpart5), i(gkpart6), \
                      i(gkpart7), i(gkpart8), i(gkpart9), i(gkpart10), i(gkpart11), i(gkpart12) ; USER WAVEFORM
          rireturn

gkmonopoly init      1                      ; Polyphony: On
gkLegTim  init      0.05                    ; Polyphony: Legato time, 0.01 to 15
gkPortMode init      1                      ; Polyphony: Mode, 1 to 2: Fixed | Proportional

gkpan     init      0.5                     ; Main: Pan, 0 to 1
gklevel   init      10                      ; Main: Level, 0 to 20
gkRvbMix  init      0.3                     ; Reverb: Mix, 0 to 1
gkRvbSize init      0.7                     ; Reverb: Size, 0.3 to 1

gkMAtt    init      0.01                    ; Multiplier envelope: Attack, 0 to 8
gkMLev    init      0.6                     ; Multiplier envelope: Level, 0 to 1
gkMDec    init      3                       ; Multiplier envelope: Decay, 0 to 8
gkMSus    init      0                       ; Multiplier envelope: Sustain, 0 to 1
gkMRel    init      0.1                     ; Multiplier envelope: Release, 0 to 8

gkAAtt    init      0                       ; Amplitude envelope: Attack, 0 to 8
gkALev    init      1                       ; Amplitude envelope: Level, 0 to 1
gkADec    init      3                       ; Amplitude envelope: Decay, 0 to 8
gkASus    init      0                       ; Amplitude envelope: Sustain, 0 to 1
gkARel    init      0.05                    ; Amplitude envelope: Release, 0 to 8

gkLowCutOnOff init      0                   ; Low cut: On
gkLowCut  init      0                       ; Low cut: Cut, 0 to 30
gkLowPoles init      2                      ; Low cut: Poles, 2 to 30
gkHighCutOnOff init      1                  ; High cut: On
gkHighCut init      7                       ; High cut: Cut, 1 to 100
gkHighPoles init      8                     ; High cut: Poles, 2 to 30

gkmod     init      0.7                     ; Modulation: Depth, 0 to 1
gkVDel    init      0                       ; Modulation: Delay, 0 to 4
gkVRis    init      1.5                     ; Modulation: Rise, 0 to 5
gkVRate   init      2.7                     ; Modulation: Rate, 0 to 30
gkVRatRnd init      0.5                     ; Modulation: Rate random, 0 to 2
gkVibDep  init      0.2                     ; Modulation: Vibrato depth, 0 to 1
gkTremDep init      0.3                     ; Modulation: Tremolo depth, 0 to 0.5
gkToneDep init      0                       ; Modulation: Tone depth, 0 to 4

gkNoiseAmp init      0                      ; Noise: Depth, 0 to 300
gkNoiseDamp init      1000                  ; Noise: Damp, 15 to 10000

gkPBend   init      0                       ; PBend, -1 to 1
kMOUSE_DOWN_LEFT chnget    "MOUSE_DOWN_LEFT"
kOff      init      0
          if trigger(kMOUSE_DOWN_LEFT,0.5,1)==1 then
          chnset    kOff, "PBend"
          endif
gkBendRange init      12                    ; Bend range, 1 to 24
gkPchBend portk     (gkPBend)*gkBendRange, kporttime
          endin

          instr     2                       ; triggered via MIDI
gkNoteTrig init      1                      ; at the beginning of a new note set note trigger flag to '1'
inum      =         p4                      ; read in midi note number
givel     veloc     0, 1                    ; read in midi note velocity
gknum     =         inum                    ; update a global krate variable for note pitch

          if i(gkmonopoly)==0 then          ; if we are *not* in legato mode...

; METHOD 1: calling sub-instruments using event_1, fractional p1s and turnoff2s. (problematic on windows)
; event_i    "i",p1+1+(inum*0.001),0,-1,inum        ; call sound producing instr
; krel    release                        ; release flag (1 when note is released, 0 otherwise)
; if krel==1 then                    ; when note is released...
; turnoff2    p1+1+(inum*0.001),4,1            ; turn off the called instrument
; endif                            ; end of conditional

; METHOD 2: using subinstr (problematic on windows and mac)
; a1,a2    subinstr    3,inum
; outs        a1,a2

; METHOD 3: all instr code within the same instrument (the safest option on windows and mac, if rather inelegant)
kporttime linseg    0, 0.001, 1             ; portamento time function rises quickly from zero to a held value
kglisstime =         kporttime*gkLegTim     ; scale portamento time function with value from GUI knob widget

; MODULATION
krate     randomi   gkVRate-gkVRatRnd, gkVRate+gkVRatRnd, 1, 1
kModRise  linseg    0, i(gkVDel)+0.0001, 0, i(gkVRis)+0.0001, 1
kmod      lfo       gkmod*kModRise, krate, 0

kporttime linseg    0, 0.001, 1             ; CREATE A FUNCTION THAT RISES RAPIDLY FROM ZERO TO A FIXED VALUE THAT WILL BE USED FOR PORTAMENTO TIME

; PITCH JITTER (THIS WILL BE USED TO ADD HUMAN-PLAYER REALISM)
; AMP             | MIN_FREQ. | MAX_FREQ
kPitchJit jitter    0.05*gkjitter*4, 1, 20

; AMPLITUDE JITTER (THIS WILL BE USED TO ADD HUMAN-PLAYER REALISM)
; AMP            | MIN_FREQ. | MAX_FREQ
kAmpJit   jitter    0.1*gkjitter*4, 0.2, 1
kAmpJit   =         kAmpJit+1               ; OFFSET SO IT MODULATES ABOUT '1' INSTEAD OF ABOUT ZERO

knum      =         inum+kPitchJit          ; DERIVE K-RATE NOTE NUMBER VALUE INCORPORATING PITCH BEND, VIBRATO, AND PITCH JITTER

; OSCILLATOR
kmul      portk     gkmul, kporttime*0.1
; kMulEnv    linsegr  0, i(gkMAtt)+0.0001, i(gkMLev), i(gkMDec)+0.0001, i(gkMSus), i(gkMRel)+0.0001, 0
kMulEnv   expsegr   0.001, i(gkMAtt)+0.0001, i(gkMLev)+0.001, i(gkMDec)+0.0001, i(gkMSus)+0.001, i(gkMRel)+0.0001, 0.001
kMulEnv   =         kMulEnv + 0.001         ; offset
kmul      =         kmul+kMulEnv+(kmod*gkToneDep)
kmul      limit     kmul, 0, 0.9
knum      =         knum + gkPchBend + (kmod*gkVibDep)
ifn       =         ( i(gkwaveform) < 3 ? (gicos+i(gkwaveform)-1) : giwave)
knum      =         knum+(gkoctave*12)
asig      gbuzz     (kAmpJit*0.1)*(1+(kmod*gkTremDep*0.9)), cpsmidinn(limit(knum, 0, 127)), gknh, gklh, kmul, ifn ; gicos+i(gkwaveform)-1

; NOISE
kNoiseAmp expcurve  kmul, 40
kNoiseAmp scale     kNoiseAmp, 2, 0.1
anoise    gauss     kNoiseAmp*gkNoiseAmp
anoise    butlp     anoise, gkNoiseDamp
asig      =         asig * (1+anoise)

; LOW CUT / HIGH CUT FILTERS
; FILTER
          if gkLowCutOnOff=1 then
kLowCut   portk     gkLowCut, kporttime*0.1
kLowCut   limit     cpsmidinn(limit(knum, 0, 127))*kLowCut, 20, sr/2
ktrig     changed   gkLowPoles
          if ktrig=1 then
          reinit    RESTART_LOWCUT
          endif
RESTART_LOWCUT:
asig      clfilt    asig, kLowCut, 1, i(gkLowPoles)
          rireturn
          endif
          if gkHighCutOnOff==1 then
kHighCut  portk     gkHighCut, kporttime*0.1
kHighCut  limit     cpsmidinn(limit(knum, 0, 127))*kHighCut, 20, sr/2
ktrig     changed   gkHighPoles
          if ktrig=1 then
          reinit    RESTART_HIGHCUT
          endif
RESTART_HIGHCUT:
asig      clfilt    asig, kHighCut, 0, i(gkHighPoles)
          rireturn
          endif

aenv      linsegr   0, i(gkAAtt)+0.0001, i(gkALev), i(gkADec), i(gkASus), i(gkARel), 0 ; AMPLITUDE ENVELOPE
asig      =         asig * aenv
klevel    portk     gklevel, kporttime*0.1
kpan      portk     gkpan, kporttime*0.1
kRvbMix   portk     gkRvbMix, kporttime*0.1
aL, aR    pan2      asig*klevel, kpan       ; scale amplitude level and create stereo panned signal
          outs      (aL*(1-gkRvbSize))*2.8, (aR*(1-gkRvbSize))*2.8 ; SEND AUDIO TO THE OUTPUTS
gasendL   =         gasendL+aL*kRvbMix
gasendR   =         gasendR+aR*kRvbMix

          else                              ; otherwise... (i.e. legato mode)
; iactive    active p1+1                ;check to see if there is already a note active...
iactive   =         i(gkactive)             ; number of active notes of instr 3 (note in release are disregarded)
          if iactive==0 then                ; ...if no notes are active
          event_i   "i", p1+1, 0, -1        ; ...start a new held note
          endif
          endif
          endin

          instr     3                       ; gbuzz instrument. MIDI notes are directed here.
kporttime linseg    0, 0.001, 1             ; portamento time function rises quickly from zero to a held value
kglisstime =         kporttime*gkLegTim     ; scale portamento time function with value from GUI knob widget

; MODULATION
krate     randomi   gkVRate-gkVRatRnd, gkVRate+gkVRatRnd, 1, 1
          if gkNoteTrig==1 then
          reinit    RESTART_MOD_ENV
          endif
RESTART_MOD_ENV:
kModRise  linseg    0, i(gkVDel)+0.0001, 0, i(gkVRis)+0.0001, 1
kmod      lfo       gkmod*kModRise, krate, 0
          rireturn
gkNoteTrig =         0                      ; reset new-note trigger (in case it was '1')

          if i(gkmonopoly)==1 then          ; if we are in legato mode...
krel      release                           ; sense when note has been released
gkactive  =         1-krel                  ; if note is in release, gkactive=0, otherwise =1
knum      SsplinePort gknum, kglisstime, 1, i(gkPortMode)-1
kactive   active    p1-1                    ; ...check number of active midi notes (previous instrument)
          if kactive==0 then                ; if no midi notes are active...
          turnoff                           ; ... turn this instrument off
          endif
          else                              ; otherwise... (polyphonic / non-legato mode)
knum      =         p4                      ; pitch equal to the original note pitch
          endif
ivel      init      givel

; PITCH JITTER (THIS WILL BE USED TO ADD HUMAN-PLAYER-LIKE INSTABILITY)
; AMP             | MIN_FREQ. | MAX_FREQ
kPitchJit jitter    0.05*gkjitter*4, 1, 20

; AMPLITUDE JITTER (THIS WILL BE USED TO ADD HUMAN-PLAYER-LIKE INSTABILITY)
; AMP            | MIN_FREQ. | MAX_FREQ
kAmpJit   jitter    0.1*gkjitter*4, 0.2, 1
kAmpJit   =         kAmpJit+1               ; OFFSET SO IT MODULATES ABOUT '1' INSTEAD OF ABOUT ZERO

knum      =         knum+kPitchJit          ; DERIVE K-RATE NOTE NUMBER VALUE INCORPORATING PITCH BEND, VIBRATO, AND PITCH JITTER

; OSCILLATOR
kmul      portk     gkmul, kporttime*0.1
; kMulEnv     linsegr    0, i(gkMAtt)+0.0001, i(gkMLev), i(gkMDec)+0.0001, i(gkMSus), i(gkMRel)+0.0001, 0
kMulEnv   expsegr   0.001, i(gkMAtt)+0.0001, i(gkMLev)+0.001, i(gkMDec)+0.0001, i(gkMSus)+0.001, i(gkMRel)+0.0001, 0.001
kMulEnv   =         kMulEnv + 0.001         ; offset
kmul      =         kmul+kMulEnv+(kmod*gkToneDep)
kmul      limit     kmul, 0, 0.9
knum      =         knum + gkPchBend + (kmod*gkVibDep)
ifn       =         ( i(gkwaveform) < 3 ? (gicos+i(gkwaveform)-1) : giwave)
asig      gbuzz     (kAmpJit*0.1)*(1+(kmod*gkTremDep*0.9)), cpsmidinn(limit(knum+(gkoctave*12), 0, 127)), gknh, gklh, kmul, ifn ; gicos+i(gkwaveform)-1

; NOISE
kNoiseAmp expcurve  kmul, 40
kNoiseAmp scale     kNoiseAmp, 2, 0.1
anoise    gauss     kNoiseAmp*gkNoiseAmp
anoise    butlp     anoise, gkNoiseDamp
asig      =         asig * (1+anoise)

; LOW CUT / HIGH CUT FILTERS
; FILTER
          if gkLowCutOnOff=1 then
kLowCut   portk     gkLowCut, kporttime*0.1
kLowCut   limit     cpsmidinn(limit(knum, 0, 127))*kLowCut, 20, sr/2
ktrig     changed   gkLowPoles
          if ktrig=1 then
          reinit    RESTART_LOWCUT
          endif
RESTART_LOWCUT:
asig      clfilt    asig, kLowCut, 1, i(gkLowPoles)
          endif
          if gkHighCutOnOff==1 then
kHighCut  portk     gkHighCut, kporttime*0.1
kHighCut  limit     cpsmidinn(limit(knum, 0, 127))*kHighCut, 20, sr/2
ktrig     changed   gkHighPoles
          if ktrig=1 then
          reinit    RESTART_HIGHCUT
          endif
RESTART_HIGHCUT:
asig      clfilt    asig, kHighCut, 0, i(gkHighPoles)
          rireturn
          endif

aenv      linsegr   0, i(gkAAtt)+0.0001, i(gkALev), i(gkADec), i(gkASus), i(gkARel), 0 ; AMPLITUDE ENVELOPE
asig      =         asig * aenv
klevel    portk     gklevel, kporttime*0.1
kpan      portk     gkpan, kporttime*0.1
kRvbMix   portk     gkRvbMix, kporttime*0.1
aL, aR    pan2      asig*klevel, kpan       ; scale amplitude level and create stereo panned signal
          outs      (aL*(1-gkRvbSize))*2.8, (aR*(1-gkRvbSize))*2.8 ; SEND AUDIO TO THE OUTPUTS
gasendL   =         gasendL+aL*kRvbMix
gasendR   =         gasendR+aR*kRvbMix
          endin

          instr     5                       ; reverb
          if gkRvbMix==0 kgoto SKIP_REVERB
aL, aR    reverbsc  gasendL, gasendR, gkRvbSize, 12000
          outs      aL*2.8, aR*2.8
          clear     gasendL, gasendR
SKIP_REVERB:
          endin
</CsInstruments>
<CsScore>
i 1 0 14  ; read widgets
i 5 0 14  ; reverb

; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 2 0   0.57 48 100
i 2 0.6 0.57 55 80
i 2 1.2 0.57 60 90
i 2 1.8 0.57 63 85
i 2 2.4 0.57 67 95
i 2 3   0.57 72 110
i 2 3.6 0.57 70 90
i 2 4.2 1.14 67 80
</CsScore>
</CsoundSynthesizer>
