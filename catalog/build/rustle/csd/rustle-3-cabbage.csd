<Cabbage>
form caption("Build rustling and crackling 3") size(742, 410), colour(20, 22, 42), pluginId("Gyui")
label bounds(14, 12, 460, 20) text("Close to your ear") align("left") fontColour(255, 210, 31)
combobox bounds(552, 10, 176, 24) channel("learn") value(1) text("MIDI learn off", "Output Volume", "Material Material", "Hand Movement", "Hand Speed", "Material Crisp", "Material Stiff", "Hand Hand", "Hand Ends", "Place Distance", "Place Reverb")
rslider bounds(14, 46, 88, 88) channel("volume") range(0, 1, 0.7, 1, 0.001) text("Volume") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(36, 134, 44, 22) channel("cc_volume") range(0, 127, 1, 1, 1) fontColour(255, 210, 31)
rslider bounds(118, 46, 88, 88) channel("mat") range(0, 1, 0.25, 1, 0.001) text("Material") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(140, 134, 44, 22) channel("cc_mat") range(0, 127, 21, 1, 1) fontColour(255, 210, 31)
rslider bounds(222, 46, 88, 88) channel("move") range(0, 1, 0.6, 1, 0.001) text("Movement") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(244, 134, 44, 22) channel("cc_move") range(0, 127, 22, 1, 1) fontColour(255, 210, 31)
rslider bounds(326, 46, 88, 88) channel("speed") range(0, 1, 0.578, 1, 0.001) text("Speed") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(348, 134, 44, 22) channel("cc_speed") range(0, 127, 23, 1, 1) fontColour(255, 210, 31)
rslider bounds(430, 46, 88, 88) channel("crisp") range(0, 1, 0.6, 1, 0.001) text("Crisp") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(452, 134, 44, 22) channel("cc_crisp") range(0, 127, 24, 1, 1) fontColour(255, 210, 31)
rslider bounds(534, 46, 88, 88) channel("stiff") range(0, 1, 0.5, 1, 0.001) text("Stiff") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(556, 134, 44, 22) channel("cc_stiff") range(0, 127, 25, 1, 1) fontColour(255, 210, 31)
rslider bounds(638, 46, 88, 88) channel("kind") range(0, 1, 0, 1, 0.001) text("Hand") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(660, 134, 44, 22) channel("cc_kind") range(0, 127, 26, 1, 1) fontColour(255, 210, 31)
rslider bounds(14, 164, 88, 88) channel("rel") range(0, 1, 0.438, 1, 0.001) text("Ends") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(36, 252, 44, 22) channel("cc_rel") range(0, 127, 27, 1, 1) fontColour(255, 210, 31)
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
; rustle-3.csd: Close to your ear
; Step 3 of 3: Build rustling and crackling. Classic style.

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
imat      chnget    "mat"
gkmat     init      int(imat*4+.5)
imove     chnget    "move"
gkmove    init      imove
ispeed    chnget    "speed"
gkspeed   init      0.3*26.6667^ispeed
icrisp    chnget    "crisp"
gkcrisp   init      icrisp
istiff    chnget    "stiff"
gkstiff   init      istiff
ikind     chnget    "kind"
gkkind    init      int(ikind*2+.5)
irel      chnget    "rel"
gkrel     init      0.02*100^irel
idist     chnget    "dist"
gkdist    init      idist
iroom     chnget    "room"
gkroom    init      iroom

; THE FUNCTION TABLES
; FIVE MATERIALS: FRICTION, CRACKLES IN A SECOND, THEIR PITCH, AND THEIR WIDTH
gimat     ftgen     20, 0, 64, -2, \
          1, 8, 1200, 1500, 0, 0, 0, 0, .35, 90, 2600, 3000, 0, 0, 0, 0, \
          .12, 170, 5200, 5000, 0, 0, 0, 0, .25, 60, 4300, 3800, 0, 0, 0, 0, \
          .4, 14, 420, 380, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, \
          0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0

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

; THE HAND: HOW FAST DOES IT MOVE NOW?
          opcode    Hand, k, 0
          if        gkkind == 0 then  ; NERVOUS: SHORT MOVEMENTS WITH STOPS
k1        randomi   -1, 1, gkspeed*2, 3
k2        randomi   0, 1, gkspeed*.7, 3
kv        =         abs(k1)*(k2 > .35 ? 1 : .05)
          elseif    gkkind == 1 then  ; A SLOW RUB, FORWARD AND BACK
kv        poscil    1, gkspeed*.5
kv        =         abs(kv)
          else                        ; CRUMPLE: MANY SHORT ATTACKS
kv        randomh   0, 1, gkspeed*4, 3
kv        =         kv*kv
          endif
kout      portk     kv*gkmove*1.4, .02
          xout      kout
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
iamp      ampmidi   .6
kbend     pchbend                     ; FROM -1 TO 1
kcps      =         icps*semitone(kbend*2) ; TWO SEMITONES UP OR DOWN
kv        Hand
kfr       table     gkmat*8, 20
kcr       table     gkmat*8+1, 20
kcf       table     gkmat*8+2, 20
kwd       table     gkmat*8+3, 20
kcf       =         kcf*kcps/261.626
anoi      rand      1, 2
arub      butterbp  anoi, 900+3500*kv, 2500
asnp      dust2     1, kcr*kv*(.2+gkcrisp*1.6)+.001
abig      dust2     1, kcr*.06*kv*gkstiff+.001 ; NOW AND THEN A LARGE FOLD SNAPS
a1        butterbp  asnp, kcf, kwd
a2        reson     abig, kcf*.35, kcf*.12, 1
aout      =         arub*kv*kfr*.9+a1*2.2*(.3+gkcrisp)+a2*4*gkstiff
kv2       Hand
asn2      dust2     1, kcr*kv2*(.2+gkcrisp*1.6)+.001
ano2      rand      1, 2
aru2      butterbp  ano2, 900+3500*kv2, 2500
a3        butterbp  asn2, kcf*.92, kwd
aou2      =         aru2*kv2*kfr*.9+a3*2.2*(.3+gkcrisp)
kenv      madsr     .02, .1, 1, i(gkrel)
gaL       =         gaL+(aout+aou2*.25)*kenv*iamp
gaR       =         gaR+(aou2+aout*.25)*kenv*iamp
          endin

          instr     90                ; READS THE MIDI CONTROLLERS
kstatus, kchan, kdata1, kdata2 midiin
gknewcc   =         (kstatus == 176 ? 1 : 0)
gkcc      =         kdata1
gkccval   =         kdata2
kvolume   Control   "volume", 2
gkvolume  =         kvolume
kmat      Control   "mat", 3
gkmat     =         int(kmat*4+.5)
kmove     Control   "move", 4
gkmove    =         kmove
kspeed    Control   "speed", 5
gkspeed   =         0.3*26.6667^kspeed
kcrisp    Control   "crisp", 6
gkcrisp   =         kcrisp
kstiff    Control   "stiff", 7
gkstiff   =         kstiff
kkind     Control   "kind", 8
gkkind    =         int(kkind*2+.5)
krel      Control   "rel", 9
gkrel     =         0.02*100^krel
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
