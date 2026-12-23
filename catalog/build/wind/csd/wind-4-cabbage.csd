<Cabbage>
form caption("Build the wind 4") size(742, 410), colour(20, 22, 42), pluginId("Ntuu")
label bounds(14, 12, 460, 20) text("Around you") align("left") fontColour(255, 210, 31)
combobox bounds(552, 10, 176, 24) channel("learn") value(1) text("MIDI learn off", "Output Volume", "Wind Force", "Wind Gusts", "Wind Speed of the gusts", "Obstacles Around the house", "Obstacles Wires", "Obstacles Leaves", "Obstacles Gap under the door", "Time Rises", "Time Falls", "Place Distance", "Place Reverb")
rslider bounds(14, 46, 88, 88) channel("volume") range(0, 1, 0.7, 1, 0.001) text("Volume") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(36, 134, 44, 22) channel("cc_volume") range(0, 127, 1, 1, 1) fontColour(255, 210, 31)
rslider bounds(118, 46, 88, 88) channel("force") range(0, 1, 0.5, 1, 0.001) text("Force") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(140, 134, 44, 22) channel("cc_force") range(0, 127, 21, 1, 1) fontColour(255, 210, 31)
rslider bounds(222, 46, 88, 88) channel("gust") range(0, 1, 0.6, 1, 0.001) text("Gusts") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(244, 134, 44, 22) channel("cc_gust") range(0, 127, 22, 1, 1) fontColour(255, 210, 31)
rslider bounds(326, 46, 88, 88) channel("grate") range(0, 1, 0.436, 1, 0.001) text("Speed of the gusts") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(348, 134, 44, 22) channel("cc_grate") range(0, 127, 23, 1, 1) fontColour(255, 210, 31)
rslider bounds(430, 46, 88, 88) channel("house") range(0, 1, 0.6, 1, 0.001) text("Around the house") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(452, 134, 44, 22) channel("cc_house") range(0, 127, 24, 1, 1) fontColour(255, 210, 31)
rslider bounds(534, 46, 88, 88) channel("wire") range(0, 1, 0.2, 1, 0.001) text("Wires") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(556, 134, 44, 22) channel("cc_wire") range(0, 127, 25, 1, 1) fontColour(255, 210, 31)
rslider bounds(638, 46, 88, 88) channel("leaf") range(0, 1, 0.3, 1, 0.001) text("Leaves") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(660, 134, 44, 22) channel("cc_leaf") range(0, 127, 26, 1, 1) fontColour(255, 210, 31)
rslider bounds(14, 164, 88, 88) channel("door") range(0, 1, 0, 1, 0.001) text("Gap under the door") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(36, 252, 44, 22) channel("cc_door") range(0, 127, 27, 1, 1) fontColour(255, 210, 31)
rslider bounds(118, 164, 88, 88) channel("att") range(0, 1, 0.664, 1, 0.001) text("Rises") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(140, 252, 44, 22) channel("cc_att") range(0, 127, 28, 1, 1) fontColour(255, 210, 31)
rslider bounds(222, 164, 88, 88) channel("rel") range(0, 1, 0.735, 1, 0.001) text("Falls") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(244, 252, 44, 22) channel("cc_rel") range(0, 127, 14, 1, 1) fontColour(255, 210, 31)
rslider bounds(326, 164, 88, 88) channel("dist") range(0, 1, 0.15, 1, 0.001) text("Distance") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(348, 252, 44, 22) channel("cc_dist") range(0, 127, 15, 1, 1) fontColour(255, 210, 31)
rslider bounds(430, 164, 88, 88) channel("room") range(0, 1, 0.2, 1, 0.001) text("Reverb") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(452, 252, 44, 22) channel("cc_room") range(0, 127, 16, 1, 1) fontColour(255, 210, 31)
keyboard bounds(14, 302, 714, 96)
</Cabbage>
<CsoundSynthesizer>
<CsOptions>
-n -d -+rtmidi=NULL -M0
</CsOptions>
<CsInstruments>
; wind-4.csd: Around you
; Step 4 of 4: Build the wind. Classic style.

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
iforce    chnget    "force"
gkforce   init      iforce
igust     chnget    "gust"
gkgust    init      igust
igrate    chnget    "grate"
gkgrate   init      0.05*40^igrate
ihouse    chnget    "house"
gkhouse   init      ihouse
iwire     chnget    "wire"
gkwire    init      iwire
ileaf     chnget    "leaf"
gkleaf    init      ileaf
idoor     chnget    "door"
gkdoor    init      idoor
iatt      chnget    "att"
gkatt     init      0.05*120^iatt
irel      chnget    "rel"
gkrel     init      0.1*80^irel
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

; A CORNER, A WIRE OR A KEYHOLE: THE WIND WHISTLES AROUND IT
          opcode    Whistle, a, akkk
anoi, kwind, kfrq, kq xin
kf        =         kfrq*(.75+.45*kwind) ; FASTER AIR, HIGHER TONE
a1        reson     anoi, kf, kf/kq, 2
aout      =         a1*kwind*kwind    ; IT NEEDS SPEED TO SPEAK
          xout      aout
          endop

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
iamp      ampmidi   .5
kbend     pchbend                     ; FROM -1 TO 1
kcps      =         icps*semitone(kbend*2) ; TWO SEMITONES UP OR DOWN
kslow     jspline   1, gkgrate*.5, gkgrate*1.5
kfast     jspline   .35, gkgrate*3, gkgrate*7
kwind     limit     gkforce*(1+(kslow+kfast)*gkgust), 0, 1.6 ; HOW HARD IT BLOWS NOW
krel      =         kcps/261.626      ; MIDDLE C IS THE NORMAL SIZE
anoi      pinker
anoi      =         anoi*1.7
abody     butterbp  anoi, 250+900*kwind, 300+500*kwind
ah1       Whistle   anoi, kwind, 410*krel, 14
ah2       Whistle   anoi, kwind*.93, 640*krel, 18
aw1       Whistle   anoi, kwind, 1700*krel, 55
aw2       Whistle   anoi, kwind*.97, 2230*krel, 60
aup       rand      1, 2
acr       dust2     1, 60+900*kwind
aleaf     butterhp  aup*.35*kwind+acr, 2500
aleaf     butterlp  aleaf, 9000
kshiv     jspline   .4, 4, 14
adoor     Whistle   anoi, kwind+.2, 180*krel, 9
adoor     =         adoor*(1+kshiv)
aout      =         abody*kwind*2.2+(ah1+ah2*.7)*gkhouse*1.3+(aw1+aw2*.7)*gkwire*1.3+aleaf*kwind*(1+kshiv)*gkleaf*.8+adoor*gkdoor*2
aenv      linsegr   0, i(gkatt), 1, 1, 1, i(gkrel), 0
aL        =         aout*aenv
aR        vdelay3   aL, a(60+40*kslow), 200
aR        =         aR*(1-gkdist*.2)
gaL       =         gaL+aL*iamp
gaR       =         gaR+aR*iamp
          endin

          instr     90                ; READS THE MIDI CONTROLLERS
kstatus, kchan, kdata1, kdata2 midiin
gknewcc   =         (kstatus == 176 ? 1 : 0)
gkcc      =         kdata1
gkccval   =         kdata2
kvolume   Control   "volume", 2
gkvolume  =         kvolume
kforce    Control   "force", 3
gkforce   =         kforce
kgust     Control   "gust", 4
gkgust    =         kgust
kgrate    Control   "grate", 5
gkgrate   =         0.05*40^kgrate
khouse    Control   "house", 6
gkhouse   =         khouse
kwire     Control   "wire", 7
gkwire    =         kwire
kleaf     Control   "leaf", 8
gkleaf    =         kleaf
kdoor     Control   "door", 9
gkdoor    =         kdoor
katt      Control   "att", 10
gkatt     =         0.05*120^katt
krel      Control   "rel", 11
gkrel     =         0.1*80^krel
kdist     Control   "dist", 12
gkdist    =         kdist
kroom     Control   "room", 13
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
