<Cabbage>
form caption("Build swimming and a dive into the pool 3") size(742, 410), colour(20, 22, 42), pluginId("Wuf1")
label bounds(14, 12, 460, 20) text("Swimming") align("left") fontColour(255, 210, 31)
combobox bounds(552, 10, 176, 24) channel("learn") value(1) text("MIDI learn off", "Output Volume", "Water Does", "Water Size", "Water Clean dive", "Water Under water", "Swim Strokes", "Swim Legs", "Swim Breath", "Water Bubbles", "Place Distance", "Place Reverb")
rslider bounds(14, 46, 88, 88) channel("volume") range(0, 1, 0.7, 1, 0.001) text("Volume") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(36, 134, 44, 22) channel("cc_volume") range(0, 127, 1, 1, 1) fontColour(255, 210, 31)
rslider bounds(118, 46, 88, 88) channel("act") range(0, 1, 0.5, 1, 0.001) text("Does") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(140, 134, 44, 22) channel("cc_act") range(0, 127, 21, 1, 1) fontColour(255, 210, 31)
rslider bounds(222, 46, 88, 88) channel("size") range(0, 1, 0.537, 1, 0.001) text("Size") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(244, 134, 44, 22) channel("cc_size") range(0, 127, 22, 1, 1) fontColour(255, 210, 31)
rslider bounds(326, 46, 88, 88) channel("clean") range(0, 1, 0.3, 1, 0.001) text("Clean dive") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(348, 134, 44, 22) channel("cc_clean") range(0, 127, 23, 1, 1) fontColour(255, 210, 31)
rslider bounds(430, 46, 88, 88) channel("under") range(0, 1, 0.6, 1, 0.001) text("Under water") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(452, 134, 44, 22) channel("cc_under") range(0, 127, 24, 1, 1) fontColour(255, 210, 31)
rslider bounds(534, 46, 88, 88) channel("stroke") range(0, 1, 0.518, 1, 0.001) text("Strokes") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(556, 134, 44, 22) channel("cc_stroke") range(0, 127, 25, 1, 1) fontColour(255, 210, 31)
rslider bounds(638, 46, 88, 88) channel("kick") range(0, 1, 0.5, 1, 0.001) text("Legs") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(660, 134, 44, 22) channel("cc_kick") range(0, 127, 26, 1, 1) fontColour(255, 210, 31)
rslider bounds(14, 164, 88, 88) channel("breath") range(0, 1, 0.4, 1, 0.001) text("Breath") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(36, 252, 44, 22) channel("cc_breath") range(0, 127, 27, 1, 1) fontColour(255, 210, 31)
rslider bounds(118, 164, 88, 88) channel("bub") range(0, 1, 0.5, 1, 0.001) text("Bubbles") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(140, 252, 44, 22) channel("cc_bub") range(0, 127, 28, 1, 1) fontColour(255, 210, 31)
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
; swim-3.csd: Swimming
; Step 3 of 3: Build swimming and a dive into the pool. Classic style.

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
gksize    init      0.2*20^isize
iclean    chnget    "clean"
gkclean   init      iclean
iunder    chnget    "under"
gkunder   init      iunder
istroke   chnget    "stroke"
gkstroke  init      0.3*8.33333^istroke
ikick     chnget    "kick"
gkkick    init      ikick
ibreath   chnget    "breath"
gkbreath  init      ibreath
ibub      chnget    "bub"
gkbub     init      ibub
idist     chnget    "dist"
gkdist    init      idist
iroom     chnget    "room"
gkroom    init      iroom

; THE FUNCTION TABLES
gkhead    init      0
gaU       init      0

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

; WATER FLIES. P4 LEVEL, P5 SIZE, P6 PLACE
          instr     10
anoi      rand      1, 2
aen       linseg    0, .006, 1, p3*.12, .5, p3*.88-.006, 0
aen       =         aen*aen
kcf       expseg    5200/p5^.4, p3, 1400/p5^.3
a1        butterlp  anoi, kcf
a1        butterhp  a1, 250/p5^.4
adr       dust2     1, 300
adr       =         adr*aen
adr       reson     adr, 2600, 1100, 1
aout      =         (a1*aen*1.3+adr*2.5)*p4
gaL       =         gaL+aout*sqrt(1-p6)
gaR       =         gaR+aout*sqrt(p6)
          endin

; ONE BUBBLE. P4 LEVEL, P5 FREQUENCY, P6 PLACE
          instr     11
aen       expon     1, p3, .001
aat       linseg    0, .002, 1, 1, 1
kf        linseg    p5, p3, p5*1.45
aout      poscil    aen*aat*p4, kf
gaL       =         gaL+aout*sqrt(1-p6)
gaR       =         gaR+aout*sqrt(p6)
          endin

; THE HOLE CLOSES. P4 LEVEL, P5 SIZE
          instr     12
kf        expseg    170/p5^.5, .05, 75/p5^.5, p3, 130/p5^.5
aen       linseg    0, .015, 1, p3*.3, .4, p3*.7-.015, 0
a1        poscil    aen, kf
a2        poscil    aen*aen*.4, kf*2.1
aout      =         tanh((a1+a2)*1.6)*p4
gaL       =         gaL+aout*.9
gaR       =         gaR+aout
gaU       =         gaU+aout*.3
          endin

; THE HEAD IS UNDER WATER FOR A WHILE
          instr     13
khd       linseg    0, .05, 1, p3-.35, 1, .3, 0
gkhead    =         khd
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

; A STROKE OF THE ARM. P4 LEVEL, P5 SIZE, P6 PLACE
          instr     14
anoi      rand      1, 2
kx        line      0, p3, 1
ken       =         sin(kx*3.14159)
kcf       =         500+1500*ken^2
a1        butterbp  anoi, kcf/p5^.3, 900
aout      =         a1*ken*ken*p4*.9
gaL       =         gaL+aout*sqrt(1-p6)
gaR       =         gaR+aout*sqrt(p6)
          endin

; A BREATH. P4 LEVEL
          instr     15
anoi      rand      1, 2
aen       linseg    0, p3*.6, 1, p3*.4, 0
a1        butterbp  anoi, 1500, 1400
aout      =         a1*aen*p4*.6
gaL       =         gaL+aout
gaR       =         gaR+aout
          endin

          instr     1                 ; ONE NOTE OF THE KEYBOARD
icps      cpsmidi
iamp      ampmidi   .7
kbend     pchbend                     ; FROM -1 TO 1
kcps      =         icps*semitone(kbend*2) ; TWO SEMITONES UP OR DOWN
isz       =         261.626/icps
isz       =         isz*i(gksize)
          if        i(gkact) == 0 then
          event_i   "i", 10, 0, .7*isz^.4, iamp, isz, .5
inb       =         int(i(gkbub)*40)
ik        =         0
          while     ik < inb do       ; DROPS AND BUBBLES
i1        random    0, 1
ifb       random    300, 2200
ilv       random    .05, .3
ipl       random    .15, .85
          event_i   "i", 11, 0+.05+i1*i1*1.3, 22/ifb+.02, iamp*ilv, ifb/isz^.3, ipl
ik        =         ik+1
          od
          elseif    i(gkact) == 1 then
          event_i   "i", 10, 0, .6*isz^.4, iamp*(1.1-i(gkclean)), isz, .5
          event_i   "i", 12, .07, .55*isz^.3, iamp*(1.2-i(gkclean)*.8), isz
          event_i   "i", 13, .1, 2.2, 1
inb       =         int(i(gkbub)*40)
ik        =         0
          while     ik < inb do       ; DROPS AND BUBBLES
i1        random    0, 1
ifb       random    300, 2200
ilv       random    .05, .3
ipl       random    .15, .85
          event_i   "i", 11, .2+.05+i1*i1*1.3, 22/ifb+.02, iamp*ilv, ifb/isz^.3, ipl
ik        =         ik+1
          od
          endif
kwait     init      .05
kwait     =         kwait-ksmps/sr
          if        gkact == 2 && kwait <= 0 then
karm      init      1
kcn       init      0
karm      =         -karm
kcn       =         kcn+1
          event     "i", 10, 0, .28, iamp*.45, gksize*.4, .5+.25*karm
          event     "i", 14, .06, .5/gkstroke, iamp*.8, gksize, .5+.2*karm
kj        =         0
          while     kj < 3 do
          event     "i", 10, (kj+.4)/3/gkstroke, .14, iamp*.28*gkkick, gksize*.6, .5+.08*karm
          event     "i", 11, (kj+.5)/3/gkstroke, .06, iamp*.25*gkbub, 420+130*kj, .5
kj        =         kj+1
          od
          if        kcn%3 == 0 then
          event     "i", 15, .1, .4, iamp*gkbreath
          endif
kwait     =         1/gkstroke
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
gksize    =         0.2*20^ksize
kclean    Control   "clean", 5
gkclean   =         kclean
kunder    Control   "under", 6
gkunder   =         kunder
kstroke   Control   "stroke", 7
gkstroke  =         0.3*8.33333^kstroke
kkick     Control   "kick", 8
gkkick    =         kkick
kbreath   Control   "breath", 9
gkbreath  =         kbreath
kbub      Control   "bub", 10
gkbub     =         kbub
kdist     Control   "dist", 11
gkdist    =         kdist
kroom     Control   "room", 12
gkroom    =         kroom
          endin

          instr     95                ; THE OUTPUT FOR ALL NOTES TOGETHER
aL        =         gaL*gkvolume*gkvolume*2
aR        =         gaR*gkvolume*gkvolume*2
kun       portk     gkhead*gkunder, .07 ; YOUR HEAD IS UNDER WATER
aL        butterlp  aL, 18000*(.025^kun)
aR        butterlp  aR, 18000*(.025^kun)
aL, aR    Place     aL, aR
          outs      tanh(aL*(1+kun)), tanh(aR*(1+kun))
gaL       =         0
gaR       =         0
gaU       =         0
          endin

</CsInstruments>
<CsScore>
; THE CONTROLS AND THE OUTPUT ARE ALWAYS ON
i 90 0 z
i 95 0 z
</CsScore>
</CsoundSynthesizer>
