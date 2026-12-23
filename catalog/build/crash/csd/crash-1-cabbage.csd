<Cabbage>
form caption("Build screeching tires and a car crash 1") size(742, 292), colour(20, 22, 42), pluginId("F5ve")
label bounds(14, 12, 460, 20) text("Stick and slip") align("left") fontColour(255, 210, 31)
combobox bounds(552, 10, 176, 24) channel("learn") value(1) text("MIDI learn off", "Output Volume", "Scene Scene", "Tires Skid time", "Tires Squeal", "Tires Pitch", "Metal Weight", "Metal Crunch", "Glass Glass", "Glass Wheel cover", "Place Distance", "Place Reverb")
rslider bounds(14, 46, 88, 88) channel("volume") range(0, 1, 0.7, 1, 0.001) text("Volume") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(36, 134, 44, 22) channel("cc_volume") range(0, 127, 1, 1, 1) fontColour(255, 210, 31)
rslider bounds(118, 46, 88, 88) channel("skid") range(0, 1, 0.595, 1, 0.001) text("Skid time") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(140, 134, 44, 22) channel("cc_skid") range(0, 127, 22, 1, 1) fontColour(255, 210, 31)
rslider bounds(222, 46, 88, 88) channel("squeal") range(0, 1, 0.7, 1, 0.001) text("Squeal") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(244, 134, 44, 22) channel("cc_squeal") range(0, 127, 23, 1, 1) fontColour(255, 210, 31)
rslider bounds(326, 46, 88, 88) channel("grip") range(0, 1, 0.459, 1, 0.001) text("Pitch") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(348, 134, 44, 22) channel("cc_grip") range(0, 127, 24, 1, 1) fontColour(255, 210, 31)
keyboard bounds(14, 184, 714, 96)
</Cabbage>
<CsoundSynthesizer>
<CsOptions>
-n -d -+rtmidi=NULL -M0
</CsOptions>
<CsInstruments>
; crash-1.csd: Stick and slip
; Step 1 of 3: Build screeching tires and a car crash. Classic style.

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
iskid     chnget    "skid"
gkskid    init      0.3*16.6667^iskid
isqueal   chnget    "squeal"
gksqueal  init      isqueal
igrip     chnget    "grip"
gkgrip    init      500*3.6^igrip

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

; TIRES. P4 LEVEL, P5 PITCH
          instr     10
kx        line      0, p3, 1
kslow     =         1-.45*kx*kx       ; THE CAR GETS SLOWER
k1        jspline   .035, 4, 14
k2        jspline   .05, 3, 11
kf        =         p5*kslow*(1+k1)
a1        vco2      .5, kf, 4, .3
a2        vco2      .45, kf*1.127*(1+k2), 4, .35 ; FOUR TIRES, FOUR PITCHES
a3        vco2      .35, kf*.914*(1-k2), 4, .3
anoi      rand      1, 2
asq       =         (a1+a2+a3)*(1+anoi*.35)
asq       butterbp  asq, kf*1.6, kf*2.2
arub      butterbp  anoi, 1400*kslow, 1600
aenv      linseg    0, .05, 1, p3-.13, .8, .08, 0
aout      =         (asq*gksqueal*.9+arub*(1.1-gksqueal)*.7)*aenv*p4
gaL       =         gaL+aout*.8
gaR       =         gaR+aout
          endin

          instr     1                 ; ONE NOTE OF THE KEYBOARD
icps      cpsmidi
iamp      ampmidi   .7
kbend     pchbend                     ; FROM -1 TO 1
kcps      =         icps*semitone(kbend*2) ; TWO SEMITONES UP OR DOWN
          event_i   "i", 10, 0, i(gkskid), iamp, i(gkgrip)*icps/261.626
          endin

          instr     90                ; READS THE MIDI CONTROLLERS
kstatus, kchan, kdata1, kdata2 midiin
gknewcc   =         (kstatus == 176 ? 1 : 0)
gkcc      =         kdata1
gkccval   =         kdata2
kvolume   Control   "volume", 2
gkvolume  =         kvolume
kskid     Control   "skid", 4
gkskid    =         0.3*16.6667^kskid
ksqueal   Control   "squeal", 5
gksqueal  =         ksqueal
kgrip     Control   "grip", 6
gkgrip    =         500*3.6^kgrip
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
