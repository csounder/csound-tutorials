<Cabbage>
form caption("Build a fist fight 3") size(742, 410), colour(20, 22, 42), pluginId("Vcy5")
label bounds(14, 12, 460, 20) text("The brawl") align("left") fontColour(255, 210, 31)
combobox bounds(552, 10, 176, 24) channel("learn") value(1) text("MIDI learn off", "Output Volume", "Hit Hit", "Hit Hard", "Hit Swing", "Hit Bones", "Voice Who", "Voice Pain", "Voice Says", "Brawl Speed", "Place Distance", "Place Reverb")
rslider bounds(14, 46, 88, 88) channel("volume") range(0, 1, 0.7, 1, 0.001) text("Volume") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(36, 134, 44, 22) channel("cc_volume") range(0, 127, 1, 1, 1) fontColour(255, 210, 31)
rslider bounds(118, 46, 88, 88) channel("act") range(0, 1, 0, 1, 0.001) text("Hit") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(140, 134, 44, 22) channel("cc_act") range(0, 127, 21, 1, 1) fontColour(255, 210, 31)
rslider bounds(222, 46, 88, 88) channel("hard") range(0, 1, 0.6, 1, 0.001) text("Hard") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(244, 134, 44, 22) channel("cc_hard") range(0, 127, 22, 1, 1) fontColour(255, 210, 31)
rslider bounds(326, 46, 88, 88) channel("swing") range(0, 1, 0.5, 1, 0.001) text("Swing") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(348, 134, 44, 22) channel("cc_swing") range(0, 127, 23, 1, 1) fontColour(255, 210, 31)
rslider bounds(430, 46, 88, 88) channel("bone") range(0, 1, 0.3, 1, 0.001) text("Bones") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(452, 134, 44, 22) channel("cc_bone") range(0, 127, 24, 1, 1) fontColour(255, 210, 31)
rslider bounds(534, 46, 88, 88) channel("who") range(0, 1, 0.333, 1, 0.001) text("Who") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(556, 134, 44, 22) channel("cc_who") range(0, 127, 25, 1, 1) fontColour(255, 210, 31)
rslider bounds(638, 46, 88, 88) channel("pain") range(0, 1, 0.5, 1, 0.001) text("Pain") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(660, 134, 44, 22) channel("cc_pain") range(0, 127, 26, 1, 1) fontColour(255, 210, 31)
rslider bounds(14, 164, 88, 88) channel("kind") range(0, 1, 0, 1, 0.001) text("Says") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(36, 252, 44, 22) channel("cc_kind") range(0, 127, 27, 1, 1) fontColour(255, 210, 31)
rslider bounds(118, 164, 88, 88) channel("pace") range(0, 1, 0.574, 1, 0.001) text("Speed") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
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
; fight-3.csd: The brawl
; Step 3 of 3: Build a fist fight. Classic style.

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
gkact     init      int(iact*4+.5)
ihard     chnget    "hard"
gkhard    init      ihard
iswing    chnget    "swing"
gkswing   init      iswing
ibone     chnget    "bone"
gkbone    init      ibone
iwho      chnget    "who"
gkwho     init      int(iwho*3+.5)
ipain     chnget    "pain"
gkpain    init      ipain
ikind     chnget    "kind"
gkkind    init      int(ikind*2+.5)
ipace     chnget    "pace"
gkpace    init      0.4*10^ipace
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

; THE HIT. P4 LEVEL, P5 WEIGHT, P6 PLACE, P7 KIND
          instr     10
anoi      rand      1, 2
acl       linseg    0, .0005, 1, .003, 0, 1, 0
kf        expon     (p7 == 2 ? 260 : 150)/p5, .07, (p7 == 2 ? 170 : 52)/p5
aen       expon     1, (p7 == 1 ? .2 : .11)*p5, .001
abd       poscil    aen, kf           ; THE BODY
asm       expon     1, .045*p5, .001
ame       butterbp  anoi*asm, (p7 == 2 ? 1700 : 650)/p5, 900 ; THE LEATHER
adu       expon     1, .07, .001
abn       dust2     1, 260          ; THE CABBAGE
abn       =         abn*adu
abn       butterbp  abn, 1500, 1600
aout      =         (abd*(p7 == 2 ? .3 : 1)+ame*1.8+acl*anoi*(.3+gkhard)+abn*gkbone*3)*p4
aout      =         tanh(aout*(1.2+gkhard*2))
gaL       =         gaL+aout*sqrt(1-p6)
gaR       =         gaR+aout*sqrt(p6)
          endin

; THE SWING BEFORE IT. P4 LEVEL, P5 WEIGHT, P6 PLACE
          instr     11
kx        line      0, p3, 1
ks        =         kx*kx*(1-kx)*6.7
anoi      rand      1, 2
aout      butterbp  anoi, (300+1100*ks)/p5, 450
aout      =         aout*ks*p4
gaL       =         gaL+aout*sqrt(1-p6)
gaR       =         gaR+aout*sqrt(p6)
          endin

; A VOICE. P4 LEVEL, P5 WHO, P6 PLACE, P7 GRUNT 0, GROAN 1, SHOUT 2
          instr     12
ifr       =         (p5 == 1 ? 118 : (p5 == 2 ? 215 : 68))
iln       =         (p5 == 1 ? 1 : (p5 == 2 ? .85 : 1.3))
ivr       random    .9, 1.12
ist       =         (p7 == 0 ? 1.35 : (p7 == 1 ? 1.1 : 1.5))
ien       =         (p7 == 0 ? .75 : (p7 == 1 ? .7 : 1.1))
kf        expon     ifr*ist*ivr, p3, ifr*ien
kj        jspline   .04+.1*gkpain, 8, 30
kf        =         kf*(1+kj)
abz       vco2      1, kf, 2, .28     ; THE CORDS SLAM TOGETHER
anoi      rand      1, 2
kbr       linseg    .9, p3*.25, .2, p3*.75, .8
asr       =         abz*(1-kbr*.5)+anoi*kbr*.5
ko        linseg    .2, p3*.25, 1, p3*.75, (p7 == 2 ? 1 : .1)
kf1       =         (420+330*ko)/iln
kf2       =         (950+300*ko)/iln
a1        reson     asr, kf1, 110, 1
a2        reson     asr, kf2, 140, 1
a3        reson     asr, 2500/iln, 260, 1
aen       linseg    0, .015, 1, p3*.35, .7, p3*.65-.015, 0
aou       =         (a1*1.2+a2+a3*.45)*aen
aout      =         tanh(aou*(1.5+gkpain*3))*p4*.6
gaL       =         gaL+aout*sqrt(1-p6)
gaR       =         gaR+aout*sqrt(p6)
          endin

; HE FALLS. P4 LEVEL, P5 WEIGHT
          instr     13
          event_i   "i", 10, 0, .6, p4, p5*1.7, .5, 1
          event_i   "i", 10, .11, .5, p4*.6, p5*1.3, .42, 0
          event_i   "i", 10, .2, .4, p4*.35, p5, .6, 0
          turnoff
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
isz       =         261.626/icps
iac       =         i(gkact)
          if        iac < 3 then
          event_i   "i", 11, 0, .17, iamp*i(gkswing), isz, .35
          event_i   "i", 10, .13, .5, iamp, isz, .5, iac
          elseif    iac == 3 then
          event_i   "i", 13, .05, .1, iamp, isz
          endif
          if        iac < 4 then
          if        i(gkwho) > 0 then
ivl       =         (i(gkkind) == 0 ? .18+.14*i(gkpain) : (i(gkkind) == 1 ? .7+i(gkpain)*.7 : .5))
          event_i   "i", 12, .17, ivl, iamp*(.35+i(gkpain)*.5), i(gkwho), .55, i(gkkind)
          endif
          endif
kwait     init      .05
kwait     =         kwait-ksmps/sr
          if        gkact == 4 && kwait <= 0 then
kd        random    0, 1
kw        random    .8, 1.25
kp        random    .2, .8
kv        random    .6, 1
          event     "i", 11, 0, .17, iamp*gkswing*kv, kw, kp
          if        kd > .2 then      ; IT LANDS
kt        random    0, 2.6
          event     "i", 10, .13, .5, iamp*kv, kw, kp, int(kt)
          if        kd > .45 && gkwho > 0 then
kl        random    .14, .35
          event     "i", 12, .18, kl*(kd > .85 ? 2.5 : 1), iamp*(.3+gkpain*.4)*kv, gkwho, kp, (kd > .85 ? 1 : 0)
          endif
          if        kd > .93 then
          event     "i", 13, .5, .1, iamp, kw
          endif
          endif
kr1       random    .4, 1.7
kwait     =         kr1/gkpace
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
gkact     =         int(kact*4+.5)
khard     Control   "hard", 4
gkhard    =         khard
kswing    Control   "swing", 5
gkswing   =         kswing
kbone     Control   "bone", 6
gkbone    =         kbone
kwho      Control   "who", 7
gkwho     =         int(kwho*3+.5)
kpain     Control   "pain", 8
gkpain    =         kpain
kkind     Control   "kind", 9
gkkind    =         int(kkind*2+.5)
kpace     Control   "pace", 10
gkpace    =         0.4*10^kpace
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
