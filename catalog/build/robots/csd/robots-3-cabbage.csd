<Cabbage>
form caption("Build a robot 3") size(742, 410), colour(20, 22, 42), pluginId("Fhkt")
label bounds(14, 12, 460, 20) text("It walks") align("left") fontColour(255, 210, 31)
combobox bounds(552, 10, 176, 24) channel("learn") value(1) text("MIDI learn off", "Output Volume", "Robot Does", "Robot Size", "Motor Gears", "Motor Speed", "Motor Stops hard", "Talk Mood", "Talk Talkative", "Walk Steps", "Place Distance", "Place Reverb")
rslider bounds(14, 46, 88, 88) channel("volume") range(0, 1, 0.7, 1, 0.001) text("Volume") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(36, 134, 44, 22) channel("cc_volume") range(0, 127, 1, 1, 1) fontColour(255, 210, 31)
rslider bounds(118, 46, 88, 88) channel("act") range(0, 1, 0, 1, 0.001) text("Does") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(140, 134, 44, 22) channel("cc_act") range(0, 127, 21, 1, 1) fontColour(255, 210, 31)
rslider bounds(222, 46, 88, 88) channel("size") range(0, 1, 0.465, 1, 0.001) text("Size") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(244, 134, 44, 22) channel("cc_size") range(0, 127, 22, 1, 1) fontColour(255, 210, 31)
rslider bounds(326, 46, 88, 88) channel("gear") range(0, 1, 0.5, 1, 0.001) text("Gears") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(348, 134, 44, 22) channel("cc_gear") range(0, 127, 23, 1, 1) fontColour(255, 210, 31)
rslider bounds(430, 46, 88, 88) channel("speed") range(0, 1, 0.465, 1, 0.001) text("Speed") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(452, 134, 44, 22) channel("cc_speed") range(0, 127, 24, 1, 1) fontColour(255, 210, 31)
rslider bounds(534, 46, 88, 88) channel("stop") range(0, 1, 0.6, 1, 0.001) text("Stops hard") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(556, 134, 44, 22) channel("cc_stop") range(0, 127, 25, 1, 1) fontColour(255, 210, 31)
rslider bounds(638, 46, 88, 88) channel("mood") range(0, 1, 0.7, 1, 0.001) text("Mood") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(660, 134, 44, 22) channel("cc_mood") range(0, 127, 26, 1, 1) fontColour(255, 210, 31)
rslider bounds(14, 164, 88, 88) channel("chat") range(0, 1, 0.455, 1, 0.001) text("Talkative") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(36, 252, 44, 22) channel("cc_chat") range(0, 127, 27, 1, 1) fontColour(255, 210, 31)
rslider bounds(118, 164, 88, 88) channel("pace") range(0, 1, 0.471, 1, 0.001) text("Steps") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(140, 252, 44, 22) channel("cc_pace") range(0, 127, 28, 1, 1) fontColour(255, 210, 31)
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
; robots-3.csd: It walks
; Step 3 of 3: Build a robot. Classic style.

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
isize     chnget    "size"
gksize    init      0.3*13.3333^isize
igear     chnget    "gear"
gkgear    init      igear
ispeed    chnget    "speed"
gkspeed   init      0.3*13.3333^ispeed
istop     chnget    "stop"
gkstop    init      istop
imood     chnget    "mood"
gkmood    init      -1+imood*2
ichat     chnget    "chat"
gkchat    init      1+ichat*11
ipace     chnget    "pace"
gkpace    init      30*5.33333^ipace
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

; ONE MOVEMENT OF A MOTOR. P4 LEVEL, P5 SIZE, P6 HOW FAR
          instr     10
kv        transeg   0, .08, -2, 1, p3-.14, 0, .95+p6*.2, .06, 3, 0
kf        =         (140+430*kv*p6)/p5^.6
a1        vco2      .35, kf*2, 2, .3
a2        vco2      .3, kf*7.13*(1+.01*kv), 12
atk       mpulse    1, 1/(kf*.5)
agr       butterbp  atk*8, 1900/p5^.3, 1500 ; THE TEETH OF THE GEARS
aout      =         (a1*.5+a2*.6)*kv+agr*gkgear*kv
aout      butterhp  aout, 180
acl       linseg    0, p3-.05, 0, .001, 1, .01, 0, 1, 0
am1       mode      acl, 340/p5^.5, 18
am2       mode      acl, 1270/p5^.5, 30
anoi      rand      1, 2
aout      =         aout+(am1*.02+am2*.02+acl*anoi*.4)*gkstop*1.6
aout      =         aout*p4*.8
gaL       =         gaL+aout*.8
gaR       =         gaR+aout
          endin

; A ROBOT TALKS. P4 LEVEL, P5 SIZE, P6 MOOD
          instr     11
isl       random    -1, 1
iwh       random    0, 1
ifr       random    .7, 1.5
ibs       =         (850+p6*350)*ifr/p5^.5
ien       =         ibs*powoftwo(isl*.5+p6*.6)
kf        expon     ibs, p3, ien
aenv      linseg    0, .008, 1, p3-.02, .8, .012, 0
          if        iwh < .45 then    ; A WHISTLE
kvb       poscil    .03, 18
aout      poscil    1, kf*(1+kvb)
          elseif    iwh < .75 then    ; A WARBLE
kwb       lfo       .35, 22, 2
aout      vco2      .6, kf*(1+kwb), 12
          else                        ; A GRUMBLE
am        poscil    kf*2, kf*.51
aout      poscil    .8, kf*.5+am
          endif
aout      =         aout*aenv*p4*.6
gaL       =         gaL+aout
gaR       =         gaR+aout*.8
          endin

; A STEP. P4 LEVEL, P5 SIZE, P6 PLACE
          instr     12
acl       linseg    0, .001, 1, .004, 0, 1, 0
anoi      rand      1, 2
aen       expon     1, p3, .001
ath       poscil    aen, 62/p5^.4
am1       mode      acl, 210/p5^.5, 14
am2       mode      acl, 480/p5^.5, 25
am3       mode      acl, 1130/p5^.5, 35
ahs       linseg    0, .12, 0, .02, 1, p3-.14, 0 ; COMPRESSED AIR
ahs       =         ahs*anoi
ahs       butterhp  ahs, 2500
aout      =         (ath*.7+(am1*.03+am2*.025+am3*.02)+acl*anoi*.3+ahs*.16*gkgear)*p4
gaL       =         gaL+aout*sqrt(1-p6)
gaR       =         gaR+aout*sqrt(p6)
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
iamp      ampmidi   .6
kbend     pchbend                     ; FROM -1 TO 1
kcps      =         icps*semitone(kbend*2) ; TWO SEMITONES UP OR DOWN
          if        i(gkact) == 1 then
inum      =         int(i(gkchat)+.5)
ik        =         0
iwn       =         0
          while     ik < inum do
iln       random    .05, .22
iln       =         iln/i(gkspeed)
          event_i   "i", 11, iwn, iln, iamp, i(gksize), i(gkmood)
igp       random    .005, .07
iwn       =         iwn+iln+igp
ik        =         ik+1
          od
          elseif    i(gkact) == 0 then
          event_i   "i", 10, 0, .5/i(gkspeed), iamp, i(gksize), (icps/261.626)^.6
          event_i   "i", 10, .62/i(gkspeed), .28/i(gkspeed), iamp*.8, i(gksize), .7*(icps/261.626)^.6
          endif
kwt       init      0
kft       init      1
kwt       =         kwt-ksmps/sr
          if        gkact == 2 && kwt <= 0 then
kft       =         -kft
kbt       =         60/gkpace
          event     "i", 10, 0, kbt*.62, iamp*.6, gksize, (kft > 0 ? 1 : .85)*kcps/261.626
          event     "i", 12, kbt*.66, .7, iamp*1.1, gksize, .5+.2*kft
kwt       =         kwt+kbt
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
ksize     Control   "size", 4
gksize    =         0.3*13.3333^ksize
kgear     Control   "gear", 5
gkgear    =         kgear
kspeed    Control   "speed", 6
gkspeed   =         0.3*13.3333^kspeed
kstop     Control   "stop", 7
gkstop    =         kstop
kmood     Control   "mood", 8
gkmood    =         -1+kmood*2
kchat     Control   "chat", 9
gkchat    =         1+kchat*11
kpace     Control   "pace", 10
gkpace    =         30*5.33333^kpace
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
