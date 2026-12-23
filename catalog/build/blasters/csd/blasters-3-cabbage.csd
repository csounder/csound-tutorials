<Cabbage>
form caption("Build lasers, laser cannons and light sabers 3") size(742, 410), colour(20, 22, 42), pluginId("Olt5")
label bounds(14, 12, 460, 20) text("The battle") align("left") fontColour(255, 210, 31)
combobox bounds(552, 10, 176, 24) channel("learn") value(1) text("MIDI learn off", "Output Volume", "Weapon Weapon", "Weapon Size", "Laser Falls", "Laser Length", "Saber Hum", "Saber Swings", "Saber Clashes", "Battle Shots", "Place Distance", "Place Reverb")
rslider bounds(14, 46, 88, 88) channel("volume") range(0, 1, 0.7, 1, 0.001) text("Volume") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(36, 134, 44, 22) channel("cc_volume") range(0, 127, 1, 1, 1) fontColour(255, 210, 31)
rslider bounds(118, 46, 88, 88) channel("act") range(0, 1, 0.667, 1, 0.001) text("Weapon") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(140, 134, 44, 22) channel("cc_act") range(0, 127, 21, 1, 1) fontColour(255, 210, 31)
rslider bounds(222, 46, 88, 88) channel("size") range(0, 1, 0.398, 1, 0.001) text("Size") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(244, 134, 44, 22) channel("cc_size") range(0, 127, 22, 1, 1) fontColour(255, 210, 31)
rslider bounds(326, 46, 88, 88) channel("zap") range(0, 1, 0.5, 1, 0.001) text("Falls") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(348, 134, 44, 22) channel("cc_zap") range(0, 127, 23, 1, 1) fontColour(255, 210, 31)
rslider bounds(430, 46, 88, 88) channel("time") range(0, 1, 0.507, 1, 0.001) text("Length") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(452, 134, 44, 22) channel("cc_time") range(0, 127, 24, 1, 1) fontColour(255, 210, 31)
rslider bounds(534, 46, 88, 88) channel("hum") range(0, 1, 0.6, 1, 0.001) text("Hum") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(556, 134, 44, 22) channel("cc_hum") range(0, 127, 25, 1, 1) fontColour(255, 210, 31)
rslider bounds(638, 46, 88, 88) channel("swing") range(0, 1, 0.5, 1, 0.001) text("Swings") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(660, 134, 44, 22) channel("cc_swing") range(0, 127, 26, 1, 1) fontColour(255, 210, 31)
rslider bounds(14, 164, 88, 88) channel("clash") range(0, 1, 0.3, 1, 0.001) text("Clashes") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(36, 252, 44, 22) channel("cc_clash") range(0, 127, 27, 1, 1) fontColour(255, 210, 31)
rslider bounds(118, 164, 88, 88) channel("pace") range(0, 1, 0.598, 1, 0.001) text("Shots") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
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
; blasters-3.csd: The battle
; Step 3 of 3: Build lasers, laser cannons and light sabers. Classic style.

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
gkact     init      int(iact*3+.5)
isize     chnget    "size"
gksize    init      0.4*10^isize
izap      chnget    "zap"
gkzap     init      1+izap*6
itime     chnget    "time"
gktime    init      0.05*30^itime
ihum      chnget    "hum"
gkhum     init      ihum
iswing    chnget    "swing"
gkswing   init      iswing
iclash    chnget    "clash"
gkclash   init      iclash
ipace     chnget    "pace"
gkpace    init      0.5*20^ipace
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

; A LASER. P4 LEVEL, P5 SIZE, P6 PLACE, P7 PITCH
          instr     10
iln       =         p3-.25
kx        linseg    0, iln, 1, 1, 1
itp       =         5200*p7/p5^.5
kf        =         itp*powoftwo(-gkzap*kx^.45) ; HIGH TONES RUN FASTER ALONG A WIRE, SO THEY ARRIVE FIRST
kf        limit     kf, 25, 15000
a1        poscil    1, kf
a2        vco2      .35, kf*1.5
a3        poscil    .4, kf*.5
aen       expon     1, iln, .01
acl       linseg    0, .0004, 1, .003, 0, 1, 0
anoi      rand      1, 2
ast       linseg    0, .001, .4, .02, 0, 1, 0
abd       expon     1, iln*1.4, .001
kbf       expon     180/p5, iln, 38/p5
asb       poscil    abd, kbf
ans       butterlp  anoi*abd, 2600/p5
ihv       =         (p5 > 1.6 ? 1 : (p5-.4)*.5)
aout      =         tanh(((a1+a2+a3)*aen*.6+ast*anoi+(asb*1.3+ans*.9)*ihv)*1.7)
aeo       linseg    1, p3-.02, 1, .02, 0
aout      =         aout*aeo*p4*.8
gaL       =         gaL+aout*sqrt(1-p6)
gaR       =         gaR+aout*sqrt(p6)
          endin

; A LIGHT SABER: IT HUMS, AND THE MOVEMENT IS A DOPPLER EFFECT
          opcode    Saber, aa, kk
krel, kmove xin
kf        =         92*krel/gksize^.5
kj        jspline   .006, 2, 7
kdp       =         1+kmove*.32       ; IT COMES CLOSER, AND THE PITCH GOES UP
a1        vco2      .4, kf*(1+kj)*kdp
a2        vco2      .4, kf*1.012*(1-kj)*kdp
a3        vco2      .25, kf*2.02*kdp, 2, .2
abz       poscil    .5, 60*1.5
asm       =         (a1+a2+a3)*(1+abz*.35)
kcf       =         420+2600*abs(kmove)
alo       moogladder asm, kcf, .45
anoi      rand      1, 2
aai       butterbp  anoi, 900+2200*abs(kmove), 900
aout      =         alo*(.55+abs(kmove)*1.1)*(.3+gkhum)+aai*abs(kmove)*.4
kpn       =         .5+.45*kmove
aoL       =         aout*sqrt(1-kpn)
aoR       =         aout*sqrt(kpn)
          xout      aoL, aoR
          endop

; IT IS SWITCHED ON, OR OFF. P4 LEVEL, P5 1 = ON
          instr     11
kf        expseg    (p5 == 1 ? 90 : 1900), p3, (p5 == 1 ? 1900 : 80)
a1        vco2      .4, kf
a2        vco2      .3, kf*1.34
anoi      rand      1, 2
an        butterbp  anoi, kf*2.5, kf*2
aen       linseg    0, .01, 1, p3*.4, .7, p3*.6-.01, 0
aout      =         tanh((a1+a2+an*1.4)*1.6)*aen*p4*.5
gaL       =         gaL+aout
gaR       =         gaR+aout
          endin

; TWO OF THEM MEET. P4 LEVEL, P5 SIZE, P6 PLACE
          instr     12
anoi      rand      1, 2
aen       expon     1, p3, .003
kg        randomh   .15, 1, 70, 3
acr       dust2     1, 900
a1        vco2      .5, 118
aout      =         tanh((anoi*kg+acr*2+a1*kg)*aen*2.2)
aou       butterbp  aout, 2300, 3200
aout      =         (aou*1.3+aout*.35)*p4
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
          if        i(gkact) < 2 then
          event_i   "i", 10, 0, i(gktime)*i(gksize)^.6*(i(gkact) == 1 ? 2.2 : 1)+.25, iamp, i(gksize)*(i(gkact) == 1 ? 2.6 : 1), .5, icps/261.626
          elseif    i(gkact) == 2 then
          event_i   "i", 11, 0, .45, iamp, 1
          endif
ksw       init      0
kdr       init      1
kwt       init      .7
kwt       =         kwt-ksmps/sr
          if        gkact == 2 && kwt <= 0 then
kdr       =         -kdr
ksw       =         1
kr1       random    .35, 1.3
kwt       =         kr1*(1.7-gkswing*1.2)
kcl       random    0, 1
          if        kcl < gkclash then
          event     "i", 12, .12, .45, iamp*.9, 1, .5+kdr*.2
          endif
          endif
ksw       =         ksw*(.02^(ksmps/sr*3.2))
kto       portk     kdr*gkswing, .13
kmv       =         limit(kto*.35+kdr*ksw*gkswing*1.1, -1, 1)
kmv       portk     kmv, .05
asL, asR  Saber     kcps/261.626, kmv
kis       =         (gkact == 2 ? 1 : 0)
kenv      linsegr   0, .3, 1, 1, 1, .3, 0
kwait     init      .05
kwait     =         kwait-ksmps/sr
          if        gkact == 3 && kwait <= 0 then
kp        random    0, 1
kz        random    0, 1
kv        random    .25, 1
kt        random    .75, 1.4
          event     "i", 10, 0, gktime*(kz > .85 ? 2.4 : 1)+.25, iamp*kv*.8, (kz > .85 ? 3 : .7+kz*.6), kp, kt*kcps/261.626*(kp < .5 ? 1 : .72)
ku        random    .02, 1
kwait     =         -log(ku)/gkpace
          endif
gaL       =         gaL+asL*kis*kenv*iamp
gaR       =         gaR+asR*kis*kenv*iamp
          endin

          instr     90                ; READS THE MIDI CONTROLLERS
kstatus, kchan, kdata1, kdata2 midiin
gknewcc   =         (kstatus == 176 ? 1 : 0)
gkcc      =         kdata1
gkccval   =         kdata2
kvolume   Control   "volume", 2
gkvolume  =         kvolume
kact      Control   "act", 3
gkact     =         int(kact*3+.5)
ksize     Control   "size", 4
gksize    =         0.4*10^ksize
kzap      Control   "zap", 5
gkzap     =         1+kzap*6
ktime     Control   "time", 6
gktime    =         0.05*30^ktime
khum      Control   "hum", 7
gkhum     =         khum
kswing    Control   "swing", 8
gkswing   =         kswing
kclash    Control   "clash", 9
gkclash   =         kclash
kpace     Control   "pace", 10
gkpace    =         0.5*20^kpace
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
