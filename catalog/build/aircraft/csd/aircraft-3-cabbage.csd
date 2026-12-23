<Cabbage>
form caption("Build a helicopter and a jet engine 3") size(742, 410), colour(20, 22, 42), pluginId("L6yy")
label bounds(14, 12, 460, 20) text("Over your head") align("left") fontColour(255, 210, 31)
combobox bounds(552, 10, 176, 24) channel("learn") value(1) text("MIDI learn off", "Output Volume", "Aircraft Machine", "Aircraft Power", "Rotor Blades", "Rotor Slap", "Turbine Whine", "Turbine Roar", "Aircraft Starts up", "Sky Flies past", "Sky Time to pass", "Sky How close", "Place Distance", "Place Reverb")
rslider bounds(14, 46, 88, 88) channel("volume") range(0, 1, 0.7, 1, 0.001) text("Volume") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(36, 134, 44, 22) channel("cc_volume") range(0, 127, 1, 1, 1) fontColour(255, 210, 31)
rslider bounds(118, 46, 88, 88) channel("kind") range(0, 1, 0, 1, 0.001) text("Machine") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(140, 134, 44, 22) channel("cc_kind") range(0, 127, 21, 1, 1) fontColour(255, 210, 31)
rslider bounds(222, 46, 88, 88) channel("power") range(0, 1, 0.6, 1, 0.001) text("Power") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(244, 134, 44, 22) channel("cc_power") range(0, 127, 22, 1, 1) fontColour(255, 210, 31)
rslider bounds(326, 46, 88, 88) channel("blades") range(0, 1, 0.333, 1, 0.001) text("Blades") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(348, 134, 44, 22) channel("cc_blades") range(0, 127, 23, 1, 1) fontColour(255, 210, 31)
rslider bounds(430, 46, 88, 88) channel("slap") range(0, 1, 0.6, 1, 0.001) text("Slap") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(452, 134, 44, 22) channel("cc_slap") range(0, 127, 24, 1, 1) fontColour(255, 210, 31)
rslider bounds(534, 46, 88, 88) channel("whine") range(0, 1, 0.4, 1, 0.001) text("Whine") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(556, 134, 44, 22) channel("cc_whine") range(0, 127, 25, 1, 1) fontColour(255, 210, 31)
rslider bounds(638, 46, 88, 88) channel("roar") range(0, 1, 0.6, 1, 0.001) text("Roar") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(660, 134, 44, 22) channel("cc_roar") range(0, 127, 26, 1, 1) fontColour(255, 210, 31)
rslider bounds(14, 164, 88, 88) channel("start") range(0, 1, 0.481, 1, 0.001) text("Starts up") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(36, 252, 44, 22) channel("cc_start") range(0, 127, 27, 1, 1) fontColour(255, 210, 31)
rslider bounds(118, 164, 88, 88) channel("pass") range(0, 1, 0, 1, 0.001) text("Flies past") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(140, 252, 44, 22) channel("cc_pass") range(0, 127, 28, 1, 1) fontColour(255, 210, 31)
rslider bounds(222, 164, 88, 88) channel("time") range(0, 1, 0.602, 1, 0.001) text("Time to pass") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(244, 252, 44, 22) channel("cc_time") range(0, 127, 14, 1, 1) fontColour(255, 210, 31)
rslider bounds(326, 164, 88, 88) channel("fast") range(0, 1, 0.243, 1, 0.001) text("How close") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(348, 252, 44, 22) channel("cc_fast") range(0, 127, 15, 1, 1) fontColour(255, 210, 31)
rslider bounds(430, 164, 88, 88) channel("dist") range(0, 1, 0.15, 1, 0.001) text("Distance") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(452, 252, 44, 22) channel("cc_dist") range(0, 127, 16, 1, 1) fontColour(255, 210, 31)
rslider bounds(534, 164, 88, 88) channel("room") range(0, 1, 0.2, 1, 0.001) text("Reverb") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(556, 252, 44, 22) channel("cc_room") range(0, 127, 17, 1, 1) fontColour(255, 210, 31)
keyboard bounds(14, 302, 714, 96)
</Cabbage>
<CsoundSynthesizer>
<CsOptions>
-n -d -+rtmidi=NULL -M0
</CsOptions>
<CsInstruments>
; aircraft-3.csd: Over your head
; Step 3 of 3: Build a helicopter and a jet engine. Classic style.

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
gkkind    init      int(ikind*2+.5)
ipower    chnget    "power"
gkpower   init      ipower
iblades   chnget    "blades"
gkblades  init      int(iblades*3+.5)
islap     chnget    "slap"
gkslap    init      islap
iwhine    chnget    "whine"
gkwhine   init      iwhine
iroar     chnget    "roar"
gkroar    init      iroar
istart    chnget    "start"
gkstart   init      0.1*120^istart
ipass     chnget    "pass"
gkpass    init      int(ipass*1+.5)
itime     chnget    "time"
gktime    init      2*10^itime
ifast     chnget    "fast"
gkfast    init      1.5+ifast*18.5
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

; ROTOR, TAIL AND TURBINE
          opcode    Heli, a, kk
krel, kpow xin
kbl       =         gkblades+2
krot      =         (2.4+3.4*kpow)*krel ; TURNS IN A SECOND
kbp       =         krot*kbl
aph       phasor    kbp
anoi      rand      1, 2
awsh      =         (1-aph)^4         ; EACH BLADE PUSHES THE AIR DOWN
aair      butterlp  anoi, 350+1200*kpow
apls      mpulse    1, 1/kbp
asl       reson     apls, 95, 45, 1
as2       butterbp  apls*20, 420, 500
amn       =         aair*awsh*1.4+(asl*26+as2*1.2)*gkslap
atl       vco2      .12, krot*5.1*2, 2, .3 ; THE SMALL ROTOR AT THE TAIL
ktu       =         (1900+1400*kpow)*krel
atu       poscil    .05, ktu
at2       poscil    .03, ktu*1.51
aro       butterbp  anoi, 900, 900
aout      =         amn+atl*.6+(atu+at2)*gkwhine*1.6+aro*gkroar*.16
          xout      aout
          endop

; A JET: THE COMPRESSOR SINGS, THE EXHAUST ROARS
          opcode    Jet, a, kk
krel, kpow xin
kn        =         kpow^.7
kfr       =         (260+1500*kn)*krel
kj1       jspline   .004, 1, 5
aw1       poscil    .3, kfr*(1+kj1)
aw2       poscil    .2, kfr*2.31*(1+kj1)
aw3       vco2      .12, kfr*4.67
aw4       poscil    .12, kfr*6.9*(1-kj1)
anoi      rand      1, 2
ano2      pinker
kcf       =         180+1500*kn*kn
aro       butterlp  anoi, kcf
aro       =         aro*(1+kcf/600)^-.3*3
ksh       randomi   .6, 1.2, 9, 3
adp       tone      ano2, 90
aro       =         (aro*ksh+adp*5)*kn*kn
ahs       butterbp  anoi, 3500+3000*kn, 4500
aout      =         (aw1+aw2+aw3+aw4)*gkwhine*(.25+kn*.6)+aro*gkroar*.9+ahs*.2*kn*gkroar
          xout      aout
          endop

; A PROPELLER: AN ENGINE AND BLADES AT THE SAME SPEED
          opcode    Prop, a, kk
krel, kpow xin
kf        =         (38+75*kpow)*krel
kj        jspline   .01, 1, 5
a1        vco2      .5, kf*(1+kj)
a2        vco2      .35, kf*1.008
anoi      rand      1, 2
aph       phasor    kf
aa        =         anoi*(1-aph)^2*.5
aout      =         tanh((a1+a2+aa)*1.6)
aout      butterlp  aout, 700+2600*kpow
          xout      aout
          endop

; SOMETHING PASSES BY. THE PHASE GOES FROM 0 TO 1, AND AT .5 IT IS IN FRONT OF YOU
          opcode    Pass, aa, akk
ain, kph, kfast xin
kx        =         (kph*2-1)*kfast
kdis      =         sqrt(kx*kx+1)
adel      interp    kdis*18+1
aout      vdelay3   ain, adel, 900    ; THE WAY OF THE SOUND GETS SHORTER, THEN LONGER
aout      butterlp  aout, 16000/(1+kdis*.35)
kpan      =         .5+.5*kx/kdis
aoL       =         aout*sqrt(1-kpan)/(.5+kdis*.5)
aoR       =         aout*sqrt(kpan)/(.5+kdis*.5)
          xout      aoL, aoR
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
iamp      ampmidi   .7
kbend     pchbend                     ; FROM -1 TO 1
kcps      =         icps*semitone(kbend*2) ; TWO SEMITONES UP OR DOWN
kup       linseg    .05, i(gkstart), 1, 1, 1
          if        gkkind == 0 then
aeng      Heli      kcps/261.626, gkpower*kup
          elseif    gkkind == 1 then
aeng      Jet       kcps/261.626, gkpower*kup
          else
aeng      Prop      kcps/261.626, gkpower*kup
          endif
kenv      madsr     .1, .1, 1, .6
kph       linseg    0, i(gktime), 1, 1, 1
aL, aR    Pass      aeng, kph, gkfast
gaL       =         gaL+(aL*gkpass*1.5+aeng*(1-gkpass)*.8)*kenv*iamp
gaR       =         gaR+(aR*gkpass*1.5+aeng*(1-gkpass)*.8)*kenv*iamp
          endin

          instr     90                ; READS THE MIDI CONTROLLERS
kstatus, kchan, kdata1, kdata2 midiin
gknewcc   =         (kstatus == 176 ? 1 : 0)
gkcc      =         kdata1
gkccval   =         kdata2
kvolume   Control   "volume", 2
gkvolume  =         kvolume
kkind     Control   "kind", 3
gkkind    =         int(kkind*2+.5)
kpower    Control   "power", 4
gkpower   =         kpower
kblades   Control   "blades", 5
gkblades  =         int(kblades*3+.5)
kslap     Control   "slap", 6
gkslap    =         kslap
kwhine    Control   "whine", 7
gkwhine   =         kwhine
kroar     Control   "roar", 8
gkroar    =         kroar
kstart    Control   "start", 9
gkstart   =         0.1*120^kstart
kpass     Control   "pass", 10
gkpass    =         int(kpass*1+.5)
ktime     Control   "time", 11
gktime    =         2*10^ktime
kfast     Control   "fast", 12
gkfast    =         1.5+kfast*18.5
kdist     Control   "dist", 13
gkdist    =         kdist
kroom     Control   "room", 14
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
