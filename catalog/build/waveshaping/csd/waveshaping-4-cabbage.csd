<Cabbage>
form caption("Build a waveshaping synthesizer 4") size(742, 410), colour(20, 22, 42), pluginId("Ju1l")
label bounds(14, 12, 460, 20) text("Order your harmonics: Chebyshev") align("left") fontColour(255, 210, 31)
combobox bounds(552, 10, 176, 24) channel("learn") value(1) text("MIDI learn off", "Output Volume", "Shaper Curve", "Shaper Drive", "Shaper Bias", "Drive envelope Attack", "Drive envelope Decay", "Drive envelope Sustain", "Drive envelope Touch", "Chebyshev Harmonic 2", "Chebyshev Harmonic 3", "Chebyshev Harmonic 4", "Chebyshev Harmonic 5", "Chebyshev Amount", "Envelope Release", "Life Detune", "Life Tone", "Space Chorus", "Space Delay", "Space Delay time", "Space Reverb")
rslider bounds(14, 46, 88, 88) channel("volume") range(0, 1, 0.7, 1, 0.001) text("Volume") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(36, 134, 44, 22) channel("cc_volume") range(0, 127, 1, 1, 1) fontColour(255, 210, 31)
rslider bounds(118, 46, 88, 88) channel("curve") range(0, 1, 0, 1, 0.001) text("Curve") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(140, 134, 44, 22) channel("cc_curve") range(0, 127, 21, 1, 1) fontColour(255, 210, 31)
rslider bounds(222, 46, 88, 88) channel("drive") range(0, 1, 0.304, 1, 0.001) text("Drive") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(244, 134, 44, 22) channel("cc_drive") range(0, 127, 22, 1, 1) fontColour(255, 210, 31)
rslider bounds(326, 46, 88, 88) channel("bias") range(0, 1, 0.1, 1, 0.001) text("Bias") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(348, 134, 44, 22) channel("cc_bias") range(0, 127, 23, 1, 1) fontColour(255, 210, 31)
rslider bounds(430, 46, 88, 88) channel("att") range(0, 1, 0.233, 1, 0.001) text("Attack") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(452, 134, 44, 22) channel("cc_att") range(0, 127, 24, 1, 1) fontColour(255, 210, 31)
rslider bounds(534, 46, 88, 88) channel("dec") range(0, 1, 0.546, 1, 0.001) text("Decay") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(556, 134, 44, 22) channel("cc_dec") range(0, 127, 25, 1, 1) fontColour(255, 210, 31)
rslider bounds(638, 46, 88, 88) channel("sus") range(0, 1, 0.35, 1, 0.001) text("Sustain") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(660, 134, 44, 22) channel("cc_sus") range(0, 127, 26, 1, 1) fontColour(255, 210, 31)
rslider bounds(14, 164, 88, 88) channel("touch") range(0, 1, 0.6, 1, 0.001) text("Touch") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(36, 252, 44, 22) channel("cc_touch") range(0, 127, 27, 1, 1) fontColour(255, 210, 31)
rslider bounds(118, 164, 88, 88) channel("h2") range(0, 1, 0.5, 1, 0.001) text("Harmonic 2") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(140, 252, 44, 22) channel("cc_h2") range(0, 127, 28, 1, 1) fontColour(255, 210, 31)
rslider bounds(222, 164, 88, 88) channel("h3") range(0, 1, 0.35, 1, 0.001) text("Harmonic 3") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(244, 252, 44, 22) channel("cc_h3") range(0, 127, 14, 1, 1) fontColour(255, 210, 31)
rslider bounds(326, 164, 88, 88) channel("h4") range(0, 1, 0.2, 1, 0.001) text("Harmonic 4") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(348, 252, 44, 22) channel("cc_h4") range(0, 127, 15, 1, 1) fontColour(255, 210, 31)
rslider bounds(430, 164, 88, 88) channel("h5") range(0, 1, 0.3, 1, 0.001) text("Harmonic 5") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(452, 252, 44, 22) channel("cc_h5") range(0, 127, 16, 1, 1) fontColour(255, 210, 31)
rslider bounds(534, 164, 88, 88) channel("cheb") range(0, 1, 0.4, 1, 0.001) text("Amount") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(556, 252, 44, 22) channel("cc_cheb") range(0, 127, 17, 1, 1) fontColour(255, 210, 31)
rslider bounds(638, 164, 88, 88) channel("rel") range(0, 1, 0.511, 1, 0.001) text("Release") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(660, 252, 44, 22) channel("cc_rel") range(0, 127, 18, 1, 1) fontColour(255, 210, 31)
keyboard bounds(14, 302, 714, 96)
</Cabbage>
<CsoundSynthesizer>
<CsOptions>
-n -d -+rtmidi=NULL -M0
</CsOptions>
<CsInstruments>
; waveshaping-4.csd: Order your harmonics: Chebyshev
; Step 4 of 5: Build a waveshaping synthesizer. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1


gaL       init      0                 ; EVERY NOTE ADDS ITS SOUND TO THESE TWO
gaR       init      0
gkcc      init      0                 ; THE LAST CONTROLLER THAT CAME IN
gkccval   init      0
gknewcc   init      0
          massign   0, 1              ; ALL MIDI CHANNELS PLAY INSTR 1
ivolume   chnget    "volume"
gkvolume  init      ivolume
icurve    chnget    "curve"
gkcurve   init      int(icurve*4+.5)
idrive    chnget    "drive"
gkdrive   init      0.5+idrive*11.5
ibias     chnget    "bias"
gkbias    init      ibias
iatt      chnget    "att"
gkatt     init      0.002*1000^iatt
idec      chnget    "dec"
gkdec     init      0.05*160^idec
isus      chnget    "sus"
gksus     init      isus
itouch    chnget    "touch"
gktouch   init      itouch
ih2       chnget    "h2"
gkh2      init      ih2
ih3       chnget    "h3"
gkh3      init      ih3
ih4       chnget    "h4"
gkh4      init      ih4
ih5       chnget    "h5"
gkh5      init      ih5
icheb     chnget    "cheb"
gkcheb    init      icheb
irel      chnget    "rel"
gkrel     init      0.02*200^irel

; ONE CONTROLLER: A KNOB ON THE SCREEN AND A MIDI CC SHARE ONE CHANNEL
          opcode    Control, k, Si
Sname, inum xin
Scc       sprintf   "cc_%s", Sname
kcc       chnget    Scc               ; THE CC NUMBER OF THIS CONTROL
klearn    chnget    "learn"
          if        gknewcc == 1 then
          if        klearn == inum then ; MIDI LEARN: THIS CONTROL IS WAITING
kcc       =         gkcc
          chnset    kcc, Scc
          chnset    k(1), "learn"
          endif
          if        gkcc == kcc then
          chnset    gkccval/127, Sname
          endif
          endif
kval      chnget    Sname
isv       chnget    Sname
kval      portk     kval, .03, isv    ; NO STEPS WHEN YOU TURN IT
          xout      kval
          endop

; FIVE CURVES
          opcode    Shape, a, ai
ain, icurve xin
          if        icurve == 0 then
aout      =         tanh(ain)         ; SOFT
          elseif    icurve == 1 then
aout      =         sin(ain*1.5708)   ; FOLD: WHAT IS TOO LOUD COMES BACK DOWN
          elseif    icurve == 2 then
aout      limit     ain, -1, 1        ; HARD: CUT OFF AT THE EDGE
          elseif    icurve == 3 then
aout      =         tanh(abs(ain))*2-1 ; RECTIFY: ONE OCTAVE HIGHER
          else
aout      =         tanh(int(ain*4)/4) ; STAIRCASE: ONLY A FEW LEVELS
          endif
          xout      aout
          endop

          instr     1                 ; ONE NOTE OF THE KEYBOARD
icps      cpsmidi
iamp      ampmidi   .3
kbend     pchbend                     ; FROM -1 TO 1
kcps      =         icps*semitone(kbend*2) ; TWO SEMITONES UP OR DOWN
ivel      =         iamp/.3
kdrv      madsr     i(gkatt), i(gkdec), i(gksus), i(gkrel)
kdrv      =         kdrv*gkdrive*(1-gktouch*(1-ivel))+.05
asin      poscil    a(kdrv), kcps
ashp      Shape     asin+gkbias*2*kdrv/gkdrive, i(gkcurve)
aone      poscil    1, kcps           ; CHEBYSHEV WANTS A SINE OF STRENGTH 1
achb      chebyshevpoly aone, 0, 1, gkh2, gkh3, gkh4, gkh5
achb      =         achb/(1+gkh2+gkh3+gkh4+gkh5)*limit(kdrv, 0, 1)
amix      =         ashp*(1-gkcheb)+achb*gkcheb*1.5
amix      dcblock2  amix
kenv      madsr     .005, .1, 1, i(gkrel)
gaL       =         gaL+amix*kenv*iamp
gaR       =         gaR+amix*kenv*iamp
          endin

          instr     90                ; READS THE MIDI CONTROLLERS
kstatus, kchan, kdata1, kdata2 midiin
gknewcc   =         (kstatus == 176 ? 1 : 0)
gkcc      =         kdata1
gkccval   =         kdata2
kvolume   Control   "volume", 2
gkvolume  =         kvolume
kcurve    Control   "curve", 3
gkcurve   =         int(kcurve*4+.5)
kdrive    Control   "drive", 4
gkdrive   =         0.5+kdrive*11.5
kbias     Control   "bias", 5
gkbias    =         kbias
katt      Control   "att", 6
gkatt     =         0.002*1000^katt
kdec      Control   "dec", 7
gkdec     =         0.05*160^kdec
ksus      Control   "sus", 8
gksus     =         ksus
ktouch    Control   "touch", 9
gktouch   =         ktouch
kh2       Control   "h2", 10
gkh2      =         kh2
kh3       Control   "h3", 11
gkh3      =         kh3
kh4       Control   "h4", 12
gkh4      =         kh4
kh5       Control   "h5", 13
gkh5      =         kh5
kcheb     Control   "cheb", 14
gkcheb    =         kcheb
krel      Control   "rel", 15
gkrel     =         0.02*200^krel
          endin

          instr     95                ; THE OUTPUT FOR ALL NOTES TOGETHER
          outs      tanh(gaL*gkvolume*gkvolume*2), tanh(gaR*gkvolume*gkvolume*2) ; TANH KEEPS A FULL CHORD FROM CLIPPING
gaL       =         0
gaR       =         0
          endin

</CsInstruments>
<CsScore>
; THE CONTROLS AND THE OUTPUT ARE ALWAYS ON
i 90 0 z
i 95 0 z
</CsScore>
</CsoundSynthesizer>
