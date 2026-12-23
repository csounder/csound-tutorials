<Cabbage>
form caption("Build screeching tires and a car crash 3") size(742, 410), colour(20, 22, 42), pluginId("Afxj")
label bounds(14, 12, 460, 20) text("Everything") align("left") fontColour(255, 210, 31)
combobox bounds(552, 10, 176, 24) channel("learn") value(1) text("MIDI learn off", "Output Volume", "Scene Scene", "Tires Skid time", "Tires Squeal", "Tires Pitch", "Metal Weight", "Metal Crunch", "Glass Glass", "Glass Wheel cover", "Place Distance", "Place Reverb")
rslider bounds(14, 46, 88, 88) channel("volume") range(0, 1, 0.7, 1, 0.001) text("Volume") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(36, 134, 44, 22) channel("cc_volume") range(0, 127, 1, 1, 1) fontColour(255, 210, 31)
rslider bounds(118, 46, 88, 88) channel("act") range(0, 1, 0, 1, 0.001) text("Scene") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(140, 134, 44, 22) channel("cc_act") range(0, 127, 21, 1, 1) fontColour(255, 210, 31)
rslider bounds(222, 46, 88, 88) channel("skid") range(0, 1, 0.595, 1, 0.001) text("Skid time") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(244, 134, 44, 22) channel("cc_skid") range(0, 127, 22, 1, 1) fontColour(255, 210, 31)
rslider bounds(326, 46, 88, 88) channel("squeal") range(0, 1, 0.7, 1, 0.001) text("Squeal") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(348, 134, 44, 22) channel("cc_squeal") range(0, 127, 23, 1, 1) fontColour(255, 210, 31)
rslider bounds(430, 46, 88, 88) channel("grip") range(0, 1, 0.459, 1, 0.001) text("Pitch") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(452, 134, 44, 22) channel("cc_grip") range(0, 127, 24, 1, 1) fontColour(255, 210, 31)
rslider bounds(534, 46, 88, 88) channel("mass") range(0, 1, 0.35, 1, 0.001) text("Weight") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(556, 134, 44, 22) channel("cc_mass") range(0, 127, 25, 1, 1) fontColour(255, 210, 31)
rslider bounds(638, 46, 88, 88) channel("crunch") range(0, 1, 0.7, 1, 0.001) text("Crunch") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(660, 134, 44, 22) channel("cc_crunch") range(0, 127, 26, 1, 1) fontColour(255, 210, 31)
rslider bounds(14, 164, 88, 88) channel("glass") range(0, 1, 0.6, 1, 0.001) text("Glass") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(36, 252, 44, 22) channel("cc_glass") range(0, 127, 27, 1, 1) fontColour(255, 210, 31)
rslider bounds(118, 164, 88, 88) channel("hub") range(0, 1, 0.6, 1, 0.001) text("Wheel cover") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(140, 252, 44, 22) channel("cc_hub") range(0, 127, 28, 1, 1) fontColour(255, 210, 31)
rslider bounds(222, 164, 88, 88) channel("dist") range(0, 1, 0.15, 1, 0.001) text("Distance") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(244, 252, 44, 22) channel("cc_dist") range(0, 127, 14, 1, 1) fontColour(255, 210, 31)
rslider bounds(326, 164, 88, 88) channel("room") range(0, 1, 0.2, 1, 0.001) text("Reverb") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(348, 252, 44, 22) channel("cc_room") range(0, 127, 15, 1, 1) fontColour(255, 210, 31)
keyboard bounds(14, 302, 714, 96)
</Cabbage>
<CsoundSynthesizer>
<CsOptions>
-n -d -+rtmidi=NULL -M0
</CsOptions>
<CsInstruments>
; crash-3.csd: Everything
; Step 3 of 3: Build screeching tires and a car crash. Classic style.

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
iact      chnget    "act"
gkact     init      int(iact*2+.5)
iskid     chnget    "skid"
gkskid    init      0.3*16.6667^iskid
isqueal   chnget    "squeal"
gksqueal  init      isqueal
igrip     chnget    "grip"
gkgrip    init      500*3.6^igrip
imass     chnget    "mass"
gkmass    init      0.5+imass*2
icrunch   chnget    "crunch"
gkcrunch  init      icrunch
iglass    chnget    "glass"
gkglass   init      iglass
ihub      chnget    "hub"
gkhub     init      ihub
idist     chnget    "dist"
gkdist    init      idist
iroom     chnget    "room"
gkroom    init      iroom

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

; METAL. P4 LEVEL, P5 WEIGHT
          instr     11
aclk      linseg    0, .001, 1, .006, 0, 1, 0
anoi      rand      1, 2
kden      expon     900, p3, 6
acr       dust2     1, kden           ; IT FOLDS: MANY SMALL HITS, THEN FEWER
aex       =         aclk*(1+anoi)+acr*gkcrunch*.8
a1        mode      aex, 71/p5, 9
a2        mode      aex, 187/p5, 16
a3        mode      aex, 311/p5, 25
a4        mode      aex, 548/p5, 35
a5        mode      aex, 893/p5, 45
a6        mode      aex, 1467/p5, 50
a7        mode      aex, 2310/p5, 60
amet      =         (a1*.5+a2*.8+a3+a4*1.3+a5*1.5+a6*2+a7*2.3)*.012
aenv      expon     1, p3, .003
kcf       expon     7000, p3*.4, 300
abng      butterlp  anoi*aenv, kcf
athud     poscil    aenv, 48/p5^.5
aout      =         tanh((amet*1.6+abng*1.1+athud*.9)*2)*p4
gaL       =         gaL+aout
gaR       =         gaR+aout*.85
          endin

; ONE PIECE OF GLASS. P4 LEVEL, P5 PITCH, P6 PLACE
          instr     12
aclk      mpulse    1, 0
a1        mode      aclk, p5, p5*p3*.6
a2        mode      aclk, p5*1.63, p5*p3*.6
a3        mode      aclk, p5*2.41, p5*p3*.5
aenv      expon     1, p3, .001
aout      =         (a1+a2*.8+a3*.6)*p5/sr*5*aenv*p4
gaL       =         gaL+aout*sqrt(1-p6)
gaR       =         gaR+aout*sqrt(p6)
          endin

; THE WHEEL COVER: IT ROLLS FASTER AND FASTER UNTIL IT LIES DOWN. P4 LEVEL
          instr     13
kx        line      0, p3, 1
krt       =         3.5+22*kx^4
apl       mpulse    1, 1/krt
aex       follow2   apl, .0005, .004
a1        mode      aex, 620, 55
a2        mode      aex, 1130, 70
a3        mode      aex, 1890, 80
aenv      linseg    .4, p3*.8, 1, p3*.2, 0
aout      =         (a1+a2*1.3+a3*1.5)*.02*aenv*p4
gaL       =         gaL+aout*.5
gaR       =         gaR+aout
          endin

; FAR AWAY MEANS SOFTER, DARKER, AND MORE ECHO THAN SOUND
          opcode    Place, aa, aa
aL, aR    xin
kcf       =         18000*(.06^gkdist)
adL       butterlp  aL, kcf
adR       butterlp  aR, kcf
klev      =         1-gkdist*.75
arL, arR  reverbsc  aL, aR, .7+gkroom*.24, 9000-gkdist*5000
aoL       =         adL*klev+arL*gkroom*(.4+gkdist*.6)
aoR       =         adR*klev+arR*gkroom*(.4+gkdist*.6)
          xout      aoL, aoR
          endop

          instr     1                 ; ONE NOTE OF THE KEYBOARD
icps      cpsmidi
iamp      ampmidi   .7
kbend     pchbend                     ; FROM -1 TO 1
kcps      =         icps*semitone(kbend*2) ; TWO SEMITONES UP OR DOWN
isz       =         i(gkmass)*261.626/icps
          if        i(gkact) == 0 || i(gkact) == 2 then
          event_i   "i", 10, 0, i(gkskid), iamp, i(gkgrip)
          endif
ihit      =         (i(gkact) == 2 ? i(gkskid)+.05 : 0)
          if        i(gkact) > 0 then
          event_i   "i", 11, ihit, 1.6, iamp, isz
inum      =         int(i(gkglass)*60)
ik        =         0
          while     ik < inum do
iw        random    0, 1
ifq       random    2200, 9500
ilv       random    .1, .6
ipn       random    0, 1
ild       random    .06, .4
          event_i   "i", 12, ihit+.02+iw*iw*1.6, ild, iamp*ilv*i(gkglass), ifq, ipn
ik        =         ik+1
          od
          if        i(gkhub) > .03 then
          event_i   "i", 13, ihit+.9, 3.4, i(gkhub)*iamp*.8
          endif
          endif
          endin

          instr     90                ; READS THE MIDI CONTROLLERS
kstatus, kchan, kdata1, kdata2 midiin
gknewcc   =         (kstatus == 176 ? 1 : 0)
gkcc      =         kdata1
gkccval   =         kdata2
kvolume   Control   "volume", 2
gkvolume  =         kvolume
kact      Control   "act", 3
gkact     =         int(kact*2+.5)
kskid     Control   "skid", 4
gkskid    =         0.3*16.6667^kskid
ksqueal   Control   "squeal", 5
gksqueal  =         ksqueal
kgrip     Control   "grip", 6
gkgrip    =         500*3.6^kgrip
kmass     Control   "mass", 7
gkmass    =         0.5+kmass*2
kcrunch   Control   "crunch", 8
gkcrunch  =         kcrunch
kglass    Control   "glass", 9
gkglass   =         kglass
khub      Control   "hub", 10
gkhub     =         khub
kdist     Control   "dist", 11
gkdist    =         kdist
kroom     Control   "room", 12
gkroom    =         kroom
          endin

          instr     95                ; THE OUTPUT FOR ALL NOTES TOGETHER
aL        =         gaL*gkvolume*gkvolume*2
aR        =         gaR*gkvolume*gkvolume*2
aL, aR    Place     aL, aR
          outs      tanh(aL), tanh(aR)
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
