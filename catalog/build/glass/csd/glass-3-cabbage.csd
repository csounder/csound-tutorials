<Cabbage>
form caption("Build breaking glass 3") size(742, 410), colour(20, 22, 42), pluginId("Lrp2")
label bounds(14, 12, 460, 20) text("It falls") align("left") fontColour(255, 210, 31)
combobox bounds(552, 10, 176, 24) channel("learn") value(1) text("MIDI learn off", "Output Volume", "Glass Object", "Glass Size", "Glass Pieces", "Glass Thick", "After Falls for", "Hit Force", "Hit Only a touch", "Place Distance", "Place Reverb")
rslider bounds(14, 46, 88, 88) channel("volume") range(0, 1, 0.7, 1, 0.001) text("Volume") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(36, 134, 44, 22) channel("cc_volume") range(0, 127, 1, 1, 1) fontColour(255, 210, 31)
rslider bounds(118, 46, 88, 88) channel("kind") range(0, 1, 0, 1, 0.001) text("Object") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(140, 134, 44, 22) channel("cc_kind") range(0, 127, 21, 1, 1) fontColour(255, 210, 31)
rslider bounds(222, 46, 88, 88) channel("size") range(0, 1, 0.455, 1, 0.001) text("Size") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(244, 134, 44, 22) channel("cc_size") range(0, 127, 22, 1, 1) fontColour(255, 210, 31)
rslider bounds(326, 46, 88, 88) channel("pieces") range(0, 1, 0.412, 1, 0.001) text("Pieces") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(348, 134, 44, 22) channel("cc_pieces") range(0, 127, 23, 1, 1) fontColour(255, 210, 31)
rslider bounds(430, 46, 88, 88) channel("thick") range(0, 1, 0.3, 1, 0.001) text("Thick") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(452, 134, 44, 22) channel("cc_thick") range(0, 127, 24, 1, 1) fontColour(255, 210, 31)
rslider bounds(534, 46, 88, 88) channel("fall") range(0, 1, 0.512, 1, 0.001) text("Falls for") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(556, 134, 44, 22) channel("cc_fall") range(0, 127, 25, 1, 1) fontColour(255, 210, 31)
rslider bounds(638, 46, 88, 88) channel("force") range(0, 1, 0.7, 1, 0.001) text("Force") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(660, 134, 44, 22) channel("cc_force") range(0, 127, 26, 1, 1) fontColour(255, 210, 31)
rslider bounds(14, 164, 88, 88) channel("clink") range(0, 1, 0, 1, 0.001) text("Only a touch") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(36, 252, 44, 22) channel("cc_clink") range(0, 127, 27, 1, 1) fontColour(255, 210, 31)
rslider bounds(118, 164, 88, 88) channel("dist") range(0, 1, 0.15, 1, 0.001) text("Distance") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(140, 252, 44, 22) channel("cc_dist") range(0, 127, 28, 1, 1) fontColour(255, 210, 31)
rslider bounds(222, 164, 88, 88) channel("room") range(0, 1, 0.2, 1, 0.001) text("Reverb") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(244, 252, 44, 22) channel("cc_room") range(0, 127, 14, 1, 1) fontColour(255, 210, 31)
keyboard bounds(14, 302, 714, 96)
</Cabbage>
<CsoundSynthesizer>
<CsOptions>
-n -d -+rtmidi=NULL -M0
</CsOptions>
<CsInstruments>
; glass-3.csd: It falls
; Step 3 of 3: Build breaking glass. Classic style.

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
ikind     chnget    "kind"
gkkind    init      int(ikind*3+.5)
isize     chnget    "size"
gksize    init      0.4*7.5^isize
ipieces   chnget    "pieces"
gkpieces  init      5+ipieces*85
ithick    chnget    "thick"
gkthick   init      ithick
ifall     chnget    "fall"
gkfall    init      0.1*15^ifall
iforce    chnget    "force"
gkforce   init      iforce
iclink    chnget    "clink"
gkclink   init      int(iclink*1+.5)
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

; A WINE GLASS THAT IS STILL WHOLE. P4 LEVEL, P5 PITCH, P6 PLACE
          instr     11
acl       linseg    0, .0002, 1, .0008, 0, 1, 0
a1        mode      acl, p5, 700
a2        mode      acl, p5*2.32, 800
a3        mode      acl, p5*4.25, 800
a4        mode      acl, p5*6.63, 700
aen       linseg    1, p3-.05, 1, .05, 0
aout      =         (a1*1.2+a2+a3*.7+a4*.5)*p5/sr*2.4*aen*p4
gaL       =         gaL+aout*sqrt(1-p6)
gaR       =         gaR+aout*sqrt(p6)
          endin

; ONE PIECE. P4 LEVEL, P5 PITCH, P6 PLACE
          instr     10
acl       mpulse    1, 0
a1        mode      acl, p5, p5*p3*.45
a2        mode      acl, p5*1.72, p5*p3*.4
a3        mode      acl, p5*2.55, p5*p3*.3
aen       expon     1, p3, .001
aout      =         (a1+a2*.8+a3*.5)*p5/sr*5*aen*p4
gaL       =         gaL+aout*sqrt(1-p6)
gaR       =         gaR+aout*sqrt(p6)
          endin

; THE CRACK. P4 LEVEL, P5 SIZE
          instr     12
anoi      rand      1, 2
acl       linseg    0, .0002, 1, .002, 0, 1, 0
aen       expon     1, .09*p5^.5, .001
kdn       expon     5000, p3, 50
adu       dust2     1, kdn
ahs       butterhp  anoi*aen+adu*aen*2, 2600
athd      poscil    aen, 190/p5^.7
aout      =         (acl*anoi*1.2+ahs*.9+athd*i(gkthick)*1.4)*p4
gaL       =         gaL+aout*.9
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
isz       =         i(gksize)*261.626/icps*(i(gkkind) == 0 ? .6 : (i(gkkind) == 1 ? .9 : (i(gkkind) == 2 ? 1.6 : 3)))
          if        i(gkclink) == 1 then
          event_i   "i", 11, 0, 3, iamp, 820/isz, .5
          else
          event_i   "i", 12, 0, .4, iamp*(.4+i(gkforce)*.6), isz
inm       =         int(i(gkpieces)*(i(gkkind) == 3 ? 1.6 : 1))
ik        =         0
          while     ik < inm do
i1        random    0, 1
i2        random    0, 1
ifr       =         (1500+i2*i2*8500)/isz^.45*(1-i(gkthick)*.4)
iln       random    .04, .4
ilv       random    .08, .5
ipl       random    .1, .9
          event_i   "i", 10, i1*i1*.12, iln*(1.2-i(gkthick)*.6), iamp*ilv, ifr, ipl ; IT BREAKS
i3        random    .6, 1.5
          event_i   "i", 10, i(gkfall)*i3+i1*i1*i(gkfall)*1.2, iln*.8, iamp*ilv*1.1, ifr*1.05, ipl ; AND IT LANDS
i4        random    0, 1
          if        i4 < .3 then      ; SOME OF THEM JUMP ONCE MORE
          event_i   "i", 10, i(gkfall)*i3+i1*i1*i(gkfall)*1.2+.06+.12*i4, iln*.6, iamp*ilv*.5, ifr*1.08, ipl
          endif
ik        =         ik+1
          od
          endif
          endin

          instr     90                ; READS THE MIDI CONTROLLERS
kstatus, kchan, kdata1, kdata2 midiin
gknewcc   =         (kstatus == 176 ? 1 : 0)
gkcc      =         kdata1
gkccval   =         kdata2
kvolume   Control   "volume", 2
gkvolume  =         kvolume
kkind     Control   "kind", 3
gkkind    =         int(kkind*3+.5)
ksize     Control   "size", 4
gksize    =         0.4*7.5^ksize
kpieces   Control   "pieces", 5
gkpieces  =         5+kpieces*85
kthick    Control   "thick", 6
gkthick   =         kthick
kfall     Control   "fall", 7
gkfall    =         0.1*15^kfall
kforce    Control   "force", 8
gkforce   =         kforce
kclink    Control   "clink", 9
gkclink   =         int(kclink*1+.5)
kdist     Control   "dist", 10
gkdist    =         kdist
kroom     Control   "room", 11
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
