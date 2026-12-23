<Cabbage>
form caption("Build a heartbeat 3") size(742, 410), colour(20, 22, 42), pluginId("Puwu")
label bounds(14, 12, 460, 20) text("Where are you?") align("left") fontColour(255, 210, 31)
combobox bounds(552, 10, 176, 24) channel("learn") value(1) text("MIDI learn off", "Output Volume", "Heart Pulse", "Heart Strong", "Heart Second sound", "Heart Uneven", "Body Breath", "Body Blood", "Body Heard from", "Body Fear", "Place Distance", "Place Reverb")
rslider bounds(14, 46, 88, 88) channel("volume") range(0, 1, 0.7, 1, 0.001) text("Volume") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(36, 134, 44, 22) channel("cc_volume") range(0, 127, 1, 1, 1) fontColour(255, 210, 31)
rslider bounds(118, 46, 88, 88) channel("bpm") range(0, 1, 0.393, 1, 0.001) text("Pulse") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(140, 134, 44, 22) channel("cc_bpm") range(0, 127, 21, 1, 1) fontColour(255, 210, 31)
rslider bounds(222, 46, 88, 88) channel("strong") range(0, 1, 0.6, 1, 0.001) text("Strong") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(244, 134, 44, 22) channel("cc_strong") range(0, 127, 22, 1, 1) fontColour(255, 210, 31)
rslider bounds(326, 46, 88, 88) channel("second") range(0, 1, 0.7, 1, 0.001) text("Second sound") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(348, 134, 44, 22) channel("cc_second") range(0, 127, 23, 1, 1) fontColour(255, 210, 31)
rslider bounds(430, 46, 88, 88) channel("uneven") range(0, 1, 0.15, 1, 0.001) text("Uneven") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(452, 134, 44, 22) channel("cc_uneven") range(0, 127, 24, 1, 1) fontColour(255, 210, 31)
rslider bounds(534, 46, 88, 88) channel("breath") range(0, 1, 0, 1, 0.001) text("Breath") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(556, 134, 44, 22) channel("cc_breath") range(0, 127, 25, 1, 1) fontColour(255, 210, 31)
rslider bounds(638, 46, 88, 88) channel("blood") range(0, 1, 0.2, 1, 0.001) text("Blood") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(660, 134, 44, 22) channel("cc_blood") range(0, 127, 26, 1, 1) fontColour(255, 210, 31)
rslider bounds(14, 164, 88, 88) channel("where") range(0, 1, 1, 1, 0.001) text("Heard from") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(36, 252, 44, 22) channel("cc_where") range(0, 127, 27, 1, 1) fontColour(255, 210, 31)
rslider bounds(118, 164, 88, 88) channel("fear") range(0, 1, 0, 1, 0.001) text("Fear") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(140, 252, 44, 22) channel("cc_fear") range(0, 127, 28, 1, 1) fontColour(255, 210, 31)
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
; heart-3.csd: Where are you?
; Step 3 of 3: Build a heartbeat. Classic style.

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
ibpm      chnget    "bpm"
gkbpm     init      35*5.42857^ibpm
istrong   chnget    "strong"
gkstrong  init      istrong
isecond   chnget    "second"
gksecond  init      isecond
iuneven   chnget    "uneven"
gkuneven  init      iuneven
ibreath   chnget    "breath"
gkbreath  init      ibreath
iblood    chnget    "blood"
gkblood   init      iblood
iwhere    chnget    "where"
gkwhere   init      int(iwhere*2+.5)
ifear     chnget    "fear"
gkfear    init      ifear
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

; ONE VALVE CLOSES. P4 LEVEL, P5 PITCH
          instr     10
kf        expon     p5*1.5, .06, p5
aen       linseg    0, .008, 1, .05, .35, p3-.058, 0
a1        poscil    aen, kf
anoi      rand      1, 2
at        butterlp  anoi*aen, 160
acl       expon     1, .012, .001
at2       butterbp  anoi*acl, 420, 300
aout      =         (tanh(a1*(1.3+gkstrong*3))*.8+at*1.4+at2*(gkwhere == 1 ? 1.2 : .15))*p4
gaL       =         gaL+aout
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
kwt       init      0
kwt       =         kwt-ksmps/sr
kbp       =         gkbpm*(1+gkfear*.9)
          if        kwt <= 0 then
kv        random    .85, 1
          event     "i", 10, 0, .2, iamp*(.5+gkstrong*.5)*kv, 46*kcps/261.626
kgp       =         .3*(60/kbp)^.45   ; THE FIRST PAUSE HARDLY CHANGES. THE SECOND ONE DOES
          event     "i", 10, kgp, .15, iamp*gksecond*.75*kv, 62*kcps/261.626
kr1       random    -1, 1
kwt       =         60/kbp*(1+kr1*gkuneven*.25)
          endif
anoi      rand      1, 2
apk       pinker
kpl       portk     (kwt > 60/kbp*.65 ? 1 : 0), .07
abl       butterbp  apk, 180+140*kpl, 160
abl       =         abl*(.25+kpl)*gkblood*2.4 ; THE BLOOD RUSHES
kbr       =         .24*(1+gkfear*1.8)
kph       phasor    kbr
kin       =         (kph < .4 ? sin(kph/.4*3.14159) : 0)
kou       =         (kph > .46 ? sin((kph-.46)/.54*3.14159)^1.4 : 0)
ab1       butterbp  anoi, 1500, 1100  ; IN
ab2       butterbp  anoi, 750, 800    ; AND OUT
abr       =         (ab1*kin*.7+ab2*kou)*gkbreath*.6
ksh       randomi   .5, 1.2, 9, 3
abr       =         abr*(1-gkfear*.5+gkfear*.5*ksh)
kenv      linsegr   0, .1, 1, 1, 1, .2, 0
gaL       =         gaL+(abl+abr)*kenv*iamp
gaR       =         gaR+(abl+abr)*kenv*iamp
          endin

          instr     90                ; READS THE MIDI CONTROLLERS
kstatus, kchan, kdata1, kdata2 midiin
gknewcc   =         (kstatus == 176 ? 1 : 0)
gkcc      =         kdata1
gkccval   =         kdata2
kvolume   Control   "volume", 2
gkvolume  =         kvolume
kbpm      Control   "bpm", 3
gkbpm     =         35*5.42857^kbpm
kstrong   Control   "strong", 4
gkstrong  =         kstrong
ksecond   Control   "second", 5
gksecond  =         ksecond
kuneven   Control   "uneven", 6
gkuneven  =         kuneven
kbreath   Control   "breath", 7
gkbreath  =         kbreath
kblood    Control   "blood", 8
gkblood   =         kblood
kwhere    Control   "where", 9
gkwhere   =         int(kwhere*2+.5)
kfear     Control   "fear", 10
gkfear    =         kfear
kdist     Control   "dist", 11
gkdist    =         kdist
kroom     Control   "room", 12
gkroom    =         kroom
          endin

          instr     95                ; THE OUTPUT FOR ALL NOTES TOGETHER
aL        =         gaL*gkvolume*gkvolume*2
aR        =         gaR*gkvolume*gkvolume*2
kcf       =         (gkwhere == 0 ? 190 : (gkwhere == 1 ? 900 : 9000))
aL        butterlp  aL, kcf
aR        butterlp  aR, kcf
kgn       =         (gkwhere == 0 ? 1.7 : (gkwhere == 1 ? 1.2 : 1))
aL, aR    Place     aL*kgn, aR*kgn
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
