<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cbg-hsboscil-synth.csd: Octave Stacks: The Hsboscil Synth
; Iain McCurdy. From The Csound Catalog: Cabbage Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; sr set by host
          seed      0

; Author: Iain McCurdy (2012)

gisine    ftgen     0, 0, 131072, 10, 1         ; A SINE WAVE
gioctfn   ftgen     0, 0, 1024, -19, 1, 0.5, 270, 0.5 ; A HANNING-TYPE WINDOW
gasendL, gasendR init      0

          opcode    FreqShifter, a, aki
ain, kfshift, ifn xin                           ; READ IN INPUT ARGUMENTS
areal, aimag hilbert   ain                      ; HILBERT OPCODE OUTPUTS TWO PHASE SHIFTED SIGNALS, EACH 90 OUT OF PHASE WITH EACH OTHER
asin      oscili    1, kfshift, ifn, 0
acos      oscili    1, kfshift, ifn, 0.25
; RING MODULATE EACH SIGNAL USING THE QUADRATURE OSCILLATORS AS MODULATORS
amod1     =         areal * acos
amod2     =         aimag * asin
; UPSHIFTING OUTPUT
aFS       =         (amod1 - amod2)
          xout      aFS                         ; SEND AUDIO BACK TO CALLER INSTRUMENT
          endop

          instr     1                           ; read in widgets
gkamplfo  init      2                           ; Amplitude: Modulation shape, 1 to 4: sine | splines | S+H | square
gkbritelfo init      2                          ; Brightness: Modulation shape, 1 to 4: sine | splines | S+H | square
gkChoMix  init      1                           ; Chorus: Mix, 0 to 1
gkChoDep  init      0.01                        ; Chorus: Depth, 0 to 0.1
gkChoRte  init      4                           ; Chorus: Rate, 0 to 20
gkRvbMix  init      0.3                         ; Reverb: Mix, 0 to 1
gkRvbSize init      0.82                        ; Reverb: Size, 0 to 1
gkFShift  init      -1000                       ; Frequency shift, -1000 to 1000
gkNRte    init      1000                        ; Noise: Rate, 16 to 10000
gkNDep    init      0.05                        ; Noise: Depth, 0 to 1
gkpitchlfo init      1                          ; Pitch modulation: Modulation shape, 1 to 4: sine | splines | S+H | square
gkPDel    init      0                           ; Pitch modulation: Delay, 0 to 2
gkPRis    init      0.1                         ; Pitch modulation: Rise, 0 to 2
gkPRte    init      0                           ; Pitch modulation: Rate, 0 to 16
gkPDep    init      0                           ; Pitch modulation: Depth, 0 to 1
          endin

          instr     2                           ; hsboscil instrument. MIDI notes are directed here.
kporttime linseg    0, 0.001, 0.01              ; PORTAMENTO TIME VALUE RISES QUICKLY FROM ZERO TO A HELD VALUE
kamp      init      0.3                         ; Amplitude: Amplitude, 0 to 1
iAAtt     =         0.3                         ; Amplitude: Attack, 0 to 8
iADec     =         0.01                        ; Amplitude: Decay, 0 to 8
iASus     =         0.5                         ; Amplitude: Sustain, 0 to 1
iARel     =         0.3                         ; Amplitude: Release, 0.01 to 8
aenv      linsegr   0.001, iAAtt+0.001, 1, iADec+0.001, iASus, iARel+0.001, 0.001 ; AMPLITUDE ENVELOPE
iADel     =         0                           ; Amplitude: Delay, 0 to 2
iARis     =         0.1                         ; Amplitude: Rise, 0 to 2
kADep     init      1                           ; Amplitude: Depth, 0 to 1
kARte     init      4                           ; Amplitude: Rate, 0 to 16
kbrite    =         -2                          ; Brightness: Brightness, -6 to 6
kbrite    portk     kbrite, kporttime
koctcnt   init      3                           ; Brightness: Octave cents, 2 to 20
iBVelDep  =         3                           ; Brightness: Velocity, 0 to 6

iBAtt     =         0.1                         ; Brightness: Attack, 0 to 8
iBAttLev  =         1                           ; Brightness: Attack level, -6 to 6
iBDec     =         0.1                         ; Brightness: Decay, 0 to 8
iBSus     =         0                           ; Brightness: Sustain, -6 to 6
iBRel     =         0.01                        ; Brightness: Release, 0 to 8
iBRelLev  =         0                           ; Brightness: Release level, -4 to 4
kBEnv     linsegr   0, iBAtt+0.001, iBAttLev, iBDec+0.001, iBSus, iBRel+0.001, iBRelLev ; 'BRIGHTNESS' ENVELOPE
iBDel     =         0.5                         ; Brightness: Delay, 0 to 2
iBRis     =         1.5                         ; Brightness: Rise, 0 to 4
kBDep     init      2                           ; Brightness: Depth, 0 to 6
kBRte     init      4                           ; Brightness: Rate, 0 to 30

kTRate    init      0                           ; Pitch modulation: Risset, -3 to 3

ibasfreq  =         cpsmidinn(p4)               ; READ MIDI NOTE PITCH

ktrig     changed   koctcnt                     ; IF 'NUMBER OF OCTAVES' AS DEFINED BY WIDGET CHANGES GENERATE A TRIGGER
          if ktrig==1 then                      ; IF 'NUMBER OF OCTAVES' CHANGE TRIGGER HAS BEEN GENERATED...
          reinit    UPDATE                      ; BEGIN A REINITIALISATION PASS FROM LABEL 'UPDATE'
          endif                                 ; END OF CONDITIONAL
UPDATE:                                         ; LABEL 'UPDATE'. REINITIALISATION PASS BEGINS FROM HERE

; AMPLITUDE LFO
kdepth    linseg    0, iADel+0.001, 0, iARis+0.001, 1 ; DEPTH OF MODULATION ENVELOPE
          if gkamplfo==1 then
kALFO     lfo       (kdepth*kADep)/2, kARte, 0  ; LFO (sine)
          elseif gkamplfo==2 then
kALFO     jspline   (kdepth*kADep)/2, kARte, kARte
          elseif gkamplfo==3 then
kALFO     randomh   -(kdepth*kADep)/2, (kdepth*kADep)/2, kARte
kALFO     port      kALFO, 0.001                ; smooth out the clicks
          else
kALFO     lfo       (kdepth*kADep)/2, kARte, 2  ; LFO (bi-square)
kALFO     port      kALFO, 0.001                ; smooth out the clicks
          endif

kALFO     =         (kALFO+0.5) + (1 - kADep)   ; OFFSET AND RESCALE LFO FUNCTION

; VELOCITY TO AMPLITUDE
iVelAmp   =         0.2+p5*(1-(0.2))/127        ; READ IN MIDI NOTE VELOCITY AS A VALUE WITHIN THE RANGE 0.2 TO 1

; BRIGHTNESS LFO
kdepth    linseg    0, iBDel+0.001, 0, iBRis+0.001, 1 ; DEPTH OF MODULATION ENVELOPE
          if gkbritelfo==1 then
kBLFO     lfo       kdepth*kBDep, kBRte, 0      ; LFO (sine)
          elseif gkbritelfo==2 then
kBLFO     jspline   kdepth*kBDep, kBRte, kBRte
          elseif gkbritelfo==3 then
kBLFO     randomh   -kdepth*kBDep, kdepth*kBDep, kBRte
kBLFO     port      kBLFO, 0.004                ; smooth out the clicks
          else
kBLFO     lfo       kdepth*kBDep, kBRte, 2      ; LFO (bi-square)
kBLFO     port      kBLFO, 0.004                ; smooth out the clicks
          endif

; VELOCITY TO BRIGHTNESS
iBVel     =         iBVelDep*p5/127             ; MIDI NOTE VELOCITY USED TO DERIVE A VALUE THAT WILL INFLUENCE 'BRIGHTNESS'

; NOISE
knoise    gaussi    1, gkNDep, gkNRte

; RISSET
kRisset   lfo       1, kTRate, 4                ; 'RISSET GLISSANDO' FUNCTION

; PITCH MODULATION
kPDepth   linseg    0, i(gkPDel)+0.001, 0, i(gkPRis)+0.001, 1 ; DEPTH OF MODULATION ENVELOPE
          if gkpitchlfo==1 then
kPLFO     lfo       gkPDep*kPDepth, gkPRte, 0   ; LFO
          elseif gkpitchlfo==2 then
kPLFO     jspline   gkPDep*kPDepth, gkPRte, gkPRte
          elseif gkpitchlfo==3 then
kPLFO     randomh   -gkPDep*kPDepth, gkPDep*kPDepth, gkPRte
kPLFO     port      kPLFO, 0.002                ; smooth out the clicks
          else
kPLFO     lfo       gkPDep*kPDepth, gkPRte, 2   ; LFO (bi-square)
kPLFO     port      kPLFO, 0.002                ; smooth out the clicks
          endif

aL        hsboscil  kamp*kALFO*iVelAmp, kPLFO+kRisset+knoise, kbrite+kBEnv+kBLFO+iBVel, ibasfreq, gisine, gioctfn, i(koctcnt), rnd(1) ; CREATE AN hsboscil TONE FOR THE LEFT CHANNEL. RANDOM INITIAL PHASE CREATE STEREO EFFECT.
aR        hsboscil  kamp*kALFO*iVelAmp, kPLFO+kRisset+knoise, kbrite+kBEnv+kBLFO+iBVel, ibasfreq, gisine, gioctfn, i(koctcnt), rnd(1) ; CREATE AN hsboscil TONE FOR THE RIGHT CHANNEL. RANDOM INITIAL PHASE CREATE STEREO EFFECT.
aL        =         aL*aenv                     ; APPLY AMPLITUDE ENVELOPE TO AUDIO OUTPUT OF hsboscil
aR        =         aR*aenv                     ; APPLY AMPLITUDE ENVELOPE TO AUDIO OUTPUT OF hsboscil
          rireturn

; FREQUENCY SHIFTER
          if gkFShift==0 kgoto SKIP_FSHIFT      ; IF F.SHIFT VALUE = 0, BYPASS THE EFFECT
kFShift   portk     gkFShift, kporttime
aL        FreqShifter aL, kFShift, gisine
aR        FreqShifter aR, kFShift, gisine
SKIP_FSHIFT:

          outs      aL*2.2, aR*2.2              ; SEND AUDIO TO OUTPUTS
gasendL   =         gasendL+aL
gasendR   =         gasendR+aR
          endin

          instr     3                           ; Chorus effect
          if gkChoMix==0 goto SKIP_CHORUS
kporttime linseg    0, 0.001, 1
kporttime =         kporttime/gkChoRte
kdlt1     randomi   ksmps/sr, gkChoDep, gkChoRte, 1
kdlt1     portk     kdlt1, kporttime
adlt1     interp    kdlt1
acho1     vdelay    gasendL, adlt1*1000, 1*1000

kdlt2     randomi   ksmps/sr, gkChoDep, gkChoRte, 1
kdlt2     portk     kdlt2, kporttime
adlt2     interp    kdlt2
acho2     vdelay    gasendR, adlt2*1000, 1*1000

kpan1     randomi   0, 1, gkChoRte, 1
kpan2     randomi   0, 1, gkChoRte, 1
a1L, a1R  pan2      acho1, kpan1
a2L, a2R  pan2      acho2, kpan2
achoL     =         a1L+a2L
achoR     =         a1R+a2R
          outs      (achoL*gkChoMix)*2.2, (achoR*gkChoMix)*2.2

gasendL   =         (gasendL+achoL)*gkRvbMix
gasendR   =         (gasendR+achoR)*gkRvbMix
SKIP_CHORUS:
gasendL   =         gasendL*gkRvbMix
gasendR   =         gasendR*gkRvbMix
          endin

          instr     4                           ; reverb
          if gkRvbMix==0 goto SKIP_REVERB
aL, aR    reverbsc  gasendL, gasendR, gkRvbSize, 12000
          outs      aL*2.2, aR*2.2
SKIP_REVERB:
          clear     gasendL, gasendR
          endin
</CsInstruments>
<CsScore>
i 1 0 40
i 3 0 40
i 4 0 40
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
