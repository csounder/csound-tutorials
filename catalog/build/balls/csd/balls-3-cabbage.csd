<Cabbage>
form caption("Build bouncing balls 3") size(742, 410), colour(20, 22, 42), pluginId("Ajju")
label bounds(14, 12, 460, 20) text("A game") align("left") fontColour(255, 210, 31)
combobox bounds(552, 10, 176, 24) channel("learn") value(1) text("MIDI learn off", "Output Volume", "Ball Ball", "Throw Height", "Ball Bounces back", "Ball Floor", "Game Game", "Game Speed", "Game Shoes", "Place Distance", "Place Reverb")
rslider bounds(14, 46, 88, 88) channel("volume") range(0, 1, 0.7, 1, 0.001) text("Volume") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(36, 134, 44, 22) channel("cc_volume") range(0, 127, 1, 1, 1) fontColour(255, 210, 31)
rslider bounds(118, 46, 88, 88) channel("kind") range(0, 1, 0, 1, 0.001) text("Ball") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(140, 134, 44, 22) channel("cc_kind") range(0, 127, 21, 1, 1) fontColour(255, 210, 31)
rslider bounds(222, 46, 88, 88) channel("drop") range(0, 1, 0.674, 1, 0.001) text("Height") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(244, 134, 44, 22) channel("cc_drop") range(0, 127, 22, 1, 1) fontColour(255, 210, 31)
rslider bounds(326, 46, 88, 88) channel("jump") range(0, 1, 0.708, 1, 0.001) text("Bounces back") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(348, 134, 44, 22) channel("cc_jump") range(0, 127, 23, 1, 1) fontColour(255, 210, 31)
rslider bounds(430, 46, 88, 88) channel("hard") range(0, 1, 0.6, 1, 0.001) text("Floor") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(452, 134, 44, 22) channel("cc_hard") range(0, 127, 24, 1, 1) fontColour(255, 210, 31)
rslider bounds(534, 46, 88, 88) channel("game") range(0, 1, 0, 1, 0.001) text("Game") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(556, 134, 44, 22) channel("cc_game") range(0, 127, 25, 1, 1) fontColour(255, 210, 31)
rslider bounds(638, 46, 88, 88) channel("pace") range(0, 1, 0.559, 1, 0.001) text("Speed") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(660, 134, 44, 22) channel("cc_pace") range(0, 127, 26, 1, 1) fontColour(255, 210, 31)
rslider bounds(14, 164, 88, 88) channel("hall") range(0, 1, 0.2, 1, 0.001) text("Shoes") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(36, 252, 44, 22) channel("cc_hall") range(0, 127, 27, 1, 1) fontColour(255, 210, 31)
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
; balls-3.csd: A game
; Step 3 of 3: Build bouncing balls. Classic style.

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
gkkind    init      int(ikind*5+.5)
idrop     chnget    "drop"
gkdrop    init      0.1*40^idrop
ijump     chnget    "jump"
gkjump    init      0.3+ijump*0.65
ihard     chnget    "hard"
gkhard    init      ihard
igame     chnget    "game"
gkgame    init      int(igame*2+.5)
ipace     chnget    "pace"
gkpace    init      0.5*8^ipace
ihall     chnget    "hall"
gkhall    init      ihall
idist     chnget    "dist"
gkdist    init      idist
iroom     chnget    "room"
gkroom    init      iroom

; THE FUNCTION TABLES
; EACH BALL: BODY IN HZ, ITS LENGTH, CLICK IN HZ, HOW MUCH CLICK
giball    ftgen     20, 0, 32, -2, 92, .13, 620, .35, 1080, .02, 3900, 1, 210, .05, 1300, .6, 3400, .03, 6900, 1.2, 900, .018, 4300, 1, 48, .25, 380, .5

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

; ONE BOUNCE. P4 LEVEL, P5 KIND, P6 PLACE, P7 SIZE
          instr     10
ifb       table     p5*4, 20
iln       table     p5*4+1, 20
ifc       table     p5*4+2, 20
icl       table     p5*4+3, 20
kf        expon     ifb*1.35*p7, iln*.5, ifb*p7
aen       expon     1, iln*2.2, .001
abd       poscil    aen, kf
acl       linseg    0, .0003, 1, .0012+.004*(1-i(gkhard)), 0, 1, 0
anoi      rand      1, 2
am1       mode      acl, ifc*p7, 9
am2       mode      acl, ifc*2.31*p7, 12
arg       poscil    aen*aen*(p5 == 0 ? .35 : .05), ifb*8.4*p7 ; THE AIR INSIDE A BASKETBALL RINGS
aout      =         (abd+arg+((am1+am2*.7)*ifc/sr*2+acl*anoi*.4)*icl*(.4+i(gkhard)*.9))*p4
gaL       =         gaL+aout*sqrt(1-p6)
gaR       =         gaR+aout*sqrt(p6)
          endin

; A SHOE ON THE FLOOR OF A GYM. P4 LEVEL, P5 PITCH, P6 PLACE
          instr     11
kf        linseg    p5, p3*.4, p5*1.18, p3*.6, p5*.93
kj        jspline   .05, 20, 60
a1        vco2      .5, kf*(1+kj), 4, .3
a1        butterbp  a1, p5*1.5, p5
aen       linseg    0, .008, 1, p3-.02, .7, .012, 0
aout      =         a1*aen*p4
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
iamp      ampmidi   .7
kbend     pchbend                     ; FROM -1 TO 1
kcps      =         icps*semitone(kbend*2) ; TWO SEMITONES UP OR DOWN
          if        i(gkgame) == 0 then
iv        =         sqrt(2*9.81*i(gkdrop)) ; THE SPEED WHEN IT HITS THE FLOOR
iw        =         0
ilv       =         1
ik        =         0
          while     ik < 40 && ilv > .015 do
          event_i   "i", 10, iw, .6, iamp*ilv, i(gkkind), .5+ik*.008, icps/261.626
iv        =         iv*i(gkjump)      ; IT LOSES THE SAME PART EVERY TIME
iw        =         iw+2*iv/9.81      ; SO LONG IS IT IN THE AIR
ilv       =         ilv*i(gkjump)^1.4
ik        =         ik+1
          od
          endif
kwait     init      .05
kwait     =         kwait-ksmps/sr
          if        gkgame > 0 && kwait <= 0 then
ks        random    .75, 1
kp        init      .3
          if        gkgame == 2 then  ; THERE AND BACK, AND THE TABLE IN BETWEEN
kp        =         1-kp
          event     "i", 10, 0, .5, iamp*ks, gkkind, kp, 1.12*kcps/261.626
          event     "i", 10, .24/gkpace*1.6, .5, iamp*.7*ks, gkkind, .5+(.5-kp)*.6, kcps/261.626
          else
          event     "i", 10, 0, .6, iamp*ks, gkkind, .5, kcps/261.626
          endif
kq        random    0, 1
          if        kq < gkhall*.6 then
kqf       random    1500, 2600
kql       random    .06, .22
kqp       random    .1, .9
          event     "i", 11, .1, kql, iamp*.35, kqf, kqp
          endif
km        random    .9, 1.1
kwait     =         km/gkpace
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
gkkind    =         int(kkind*5+.5)
kdrop     Control   "drop", 4
gkdrop    =         0.1*40^kdrop
kjump     Control   "jump", 5
gkjump    =         0.3+kjump*0.65
khard     Control   "hard", 6
gkhard    =         khard
kgame     Control   "game", 7
gkgame    =         int(kgame*2+.5)
kpace     Control   "pace", 8
gkpace    =         0.5*8^kpace
khall     Control   "hall", 9
gkhall    =         khall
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
