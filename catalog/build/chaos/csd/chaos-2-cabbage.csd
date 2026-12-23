<Cabbage>
form caption("Build a chaotic synthesizer 2") size(742, 292), colour(20, 22, 42), pluginId("A5jp")
label bounds(14, 12, 460, 20) text("The map as a wave") align("left") fontColour(255, 210, 31)
combobox bounds(552, 10, 176, 24) channel("learn") value(1) text("MIDI learn off", "Output Volume", "Logistic map Rule", "Logistic map Smooth", "Oscillator Kind", "Lorenz Energy", "Stochastic Wildness", "Melody Speed", "Melody Range", "Filter Cutoff", "Filter Resonance", "Filter Chaos", "Filter Chaos speed", "Envelope Attack", "Envelope Decay", "Envelope Sustain", "Envelope Release", "Space Chorus", "Space Delay", "Space Delay time", "Space Reverb")
rslider bounds(14, 46, 88, 88) channel("volume") range(0, 1, 0.7, 1, 0.001) text("Volume") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(36, 134, 44, 22) channel("cc_volume") range(0, 127, 1, 1, 1) fontColour(255, 210, 31)
rslider bounds(118, 46, 88, 88) channel("rule") range(0, 1, 0.75, 1, 0.001) text("Rule") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(140, 134, 44, 22) channel("cc_rule") range(0, 127, 21, 1, 1) fontColour(255, 210, 31)
rslider bounds(222, 46, 88, 88) channel("smooth") range(0, 1, 1, 1, 0.001) text("Smooth") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(244, 134, 44, 22) channel("cc_smooth") range(0, 127, 22, 1, 1) fontColour(255, 210, 31)
keyboard bounds(14, 184, 714, 96)
</Cabbage>
<CsoundSynthesizer>
<CsOptions>
-n -d -+rtmidi=NULL -M0
</CsOptions>
<CsInstruments>
; chaos-2.csd: The map as a wave
; Step 2 of 5: Build a chaotic synthesizer. Classic style.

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
irule     chnget    "rule"
gkrule    init      2.8+irule*1.2
ismooth   chnget    "smooth"
gksmooth  init      ismooth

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

; THE LOGISTIC MAP: X = R * X * (1 - X)
          opcode    Logistic, k, kk
kclock, krule xin
kx        init      .37
          if        kclock > 0 then
kx        =         krule*kx*(1-kx)
          endif
kx        limit     kx, .0001, .9999
          xout      kx
          endop

; THE SAME RULE AS AN OSCILLATOR: ONE NEW NUMBER FOR EACH HALF PERIOD
          opcode    LogOsc, a, kk
kcps, krule xin
          setksmps  1
kx        init      .37
kold      init      .37
kph       init      0
kph       =         kph+2*kcps/sr
          if        kph >= 1 then
kph       =         kph-1
kold      =         kx
kx        =         krule*kx*(1-kx)
kx        limit     kx, .0001, .9999
          endif
kstep     =         kx
kline     =         kold+(kx-kold)*kph
aout      =         a((kstep+(kline-kstep)*gksmooth)*2-1)
aout      dcblock2  aout
          xout      aout
          endop

          instr     1                 ; ONE NOTE OF THE KEYBOARD
icps      cpsmidi
iamp      ampmidi   .35
kbend     pchbend                     ; FROM -1 TO 1
kcps      =         icps*semitone(kbend*2) ; TWO SEMITONES UP OR DOWN
asig      LogOsc    kcps, gkrule
kenv      madsr     .01, .2, .8, .3
gaL       =         gaL+asig*kenv*iamp*1.3
gaR       =         gaR+asig*kenv*iamp*1.3
          endin

          instr     90                ; READS THE MIDI CONTROLLERS
kstatus, kchan, kdata1, kdata2 midiin
gknewcc   =         (kstatus == 176 ? 1 : 0)
gkcc      =         kdata1
gkccval   =         kdata2
kvolume   Control   "volume", 2
gkvolume  =         kvolume
krule     Control   "rule", 3
gkrule    =         2.8+krule*1.2
ksmooth   Control   "smooth", 4
gksmooth  =         ksmooth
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
