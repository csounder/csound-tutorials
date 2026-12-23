<Cabbage>
form caption("Build electricity: hum, sizzle and a Tesla coil 4") size(742, 410), colour(20, 22, 42), pluginId("Z94d")
label bounds(14, 12, 460, 20) text("The laboratory") align("left") fontColour(255, 210, 31)
combobox bounds(552, 10, 176, 24) channel("learn") value(1) text("MIDI learn off", "Output Volume", "Scene Scene", "Current Voltage", "Current Mains", "Current Buzz", "Air Sparks", "Air Sizzle", "Coil Long arcs", "Coil Unsteady", "Place Distance", "Place Reverb")
rslider bounds(14, 46, 88, 88) channel("volume") range(0, 1, 0.7, 1, 0.001) text("Volume") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(36, 134, 44, 22) channel("cc_volume") range(0, 127, 1, 1, 1) fontColour(255, 210, 31)
rslider bounds(118, 46, 88, 88) channel("act") range(0, 1, 0.667, 1, 0.001) text("Scene") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(140, 134, 44, 22) channel("cc_act") range(0, 127, 21, 1, 1) fontColour(255, 210, 31)
rslider bounds(222, 46, 88, 88) channel("volts") range(0, 1, 0.6, 1, 0.001) text("Voltage") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(244, 134, 44, 22) channel("cc_volts") range(0, 127, 22, 1, 1) fontColour(255, 210, 31)
rslider bounds(326, 46, 88, 88) channel("mains") range(0, 1, 1, 1, 0.001) text("Mains") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(348, 134, 44, 22) channel("cc_mains") range(0, 127, 23, 1, 1) fontColour(255, 210, 31)
rslider bounds(430, 46, 88, 88) channel("buzz") range(0, 1, 0.5, 1, 0.001) text("Buzz") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(452, 134, 44, 22) channel("cc_buzz") range(0, 127, 24, 1, 1) fontColour(255, 210, 31)
rslider bounds(534, 46, 88, 88) channel("spark") range(0, 1, 0.6, 1, 0.001) text("Sparks") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(556, 134, 44, 22) channel("cc_spark") range(0, 127, 25, 1, 1) fontColour(255, 210, 31)
rslider bounds(638, 46, 88, 88) channel("sizz") range(0, 1, 0.5, 1, 0.001) text("Sizzle") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(660, 134, 44, 22) channel("cc_sizz") range(0, 127, 26, 1, 1) fontColour(255, 210, 31)
rslider bounds(14, 164, 88, 88) channel("arc") range(0, 1, 0.5, 1, 0.001) text("Long arcs") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(36, 252, 44, 22) channel("cc_arc") range(0, 127, 27, 1, 1) fontColour(255, 210, 31)
rslider bounds(118, 164, 88, 88) channel("wild") range(0, 1, 0.3, 1, 0.001) text("Unsteady") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(140, 252, 44, 22) channel("cc_wild") range(0, 127, 28, 1, 1) fontColour(255, 210, 31)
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
; electricity-4.csd: The laboratory
; Step 4 of 4: Build electricity: hum, sizzle and a Tesla coil. Classic style.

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
ivolts    chnget    "volts"
gkvolts   init      ivolts
imains    chnget    "mains"
gkmains   init      int(imains*1+.5)
ibuzz     chnget    "buzz"
gkbuzz    init      ibuzz
ispark    chnget    "spark"
gkspark   init      ispark
isizz     chnget    "sizz"
gksizz    init      isizz
iarc      chnget    "arc"
gkarc     init      iarc
iwild     chnget    "wild"
gkwild    init      iwild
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

; A TRANSFORMER
          opcode    Hum, a, 0
kfr       =         (gkmains == 0 ? 50 : 60)
a1        poscil    .35, kfr*2        ; THE IRON IS PULLED TWICE IN EVERY PERIOD
a2        poscil    .16, kfr*4
a3        poscil    .1*gkbuzz, kfr*6
ab        vco2      .3*gkbuzz*gkvolts, kfr*2, 2, .06
ab        butterbp  ab, 1400, 1800
aout      =         (a1+a2+a3)*(.4+gkvolts*.6)+ab*1.4
          xout      aout
          endop

; THE AIR BREAKS
          opcode    Sparks, a, 0
kmn       =         (gkmains == 0 ? 100 : 120)
kjt       jspline   gkwild*.8, 3, 12
kon       portk     (kjt > -.25 ? 1 : 0), .003
anoi      rand      1, 2
aph       phasor    kmn
agt       =         (1-aph)^6         ; IT LIGHTS UP TWICE IN EVERY PERIOD AND GOES OUT AGAIN
asz       butterhp  anoi*agt, 2800
acr       dust2     1, 12+380*gkspark*gkvolts
ac2       butterbp  acr, 3800, 5000
abg       dust2     1, 2.5*gkspark+.01
ab2       reson     abg, 1500, 1200, 1
aout      =         asz*gksizz*.6*kon*(.3+gkvolts)+ac2*gkspark*3+ab2*gkspark*14
          xout      aout
          endop

; A TESLA COIL THAT PLAYS NOTES
          opcode    Coil, a, k
kcps      xin
kjt       jspline   gkwild*.02, 4, 15
kfr       =         kcps*(1+kjt)
apl       mpulse    1, 1/kfr          ; EVERY PERIOD IS ONE LIGHTNING BOLT
anoi      rand      1, 2
aev       follow2   apl, .00005, .0006+.002*gkarc
abt       =         aev*(.4+anoi*.9)
kbr       randomh   .55, 1, 40, 3     ; THE ARC LOOKS FOR A NEW WAY
abt       =         abt*kbr
a1        butterhp  abt, 300
a2        butterbp  abt, 2600, 2600
aout      =         tanh((a1*1.1+a2*1.6)*(1.2+gkvolts*3))
atr       vco2      .16*gkarc, kfr, 2, .05
aout      =         aout*.8+atr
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
iamp      ampmidi   .6
kbend     pchbend                     ; FROM -1 TO 1
kcps      =         icps*semitone(kbend*2) ; TWO SEMITONES UP OR DOWN
ahm       Hum
asp       Sparks
aco       Coil      kcps
kh        =         (gkact == 0 ? 1 : (gkact == 1 ? .4 : (gkact == 2 ? .08 : .5)))
ks        =         (gkact == 0 ? 0 : (gkact == 1 ? 1 : (gkact == 2 ? .15 : .8)))
kc        =         (gkact == 2 ? 1 : (gkact == 3 ? .35 : 0))
aout      =         ahm*kh+asp*ks+aco*kc
kenv      madsr     .004, .1, 1, .08
kpn       jspline   .4, .5, 4
gaL       =         gaL+(ahm*kh+asp*ks*(.5-kpn)*1.4+aco*kc)*kenv*iamp
gaR       =         gaR+(ahm*kh+asp*ks*(.5+kpn)*1.4+aco*kc)*kenv*iamp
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
kvolts    Control   "volts", 4
gkvolts   =         kvolts
kmains    Control   "mains", 5
gkmains   =         int(kmains*1+.5)
kbuzz     Control   "buzz", 6
gkbuzz    =         kbuzz
kspark    Control   "spark", 7
gkspark   =         kspark
ksizz     Control   "sizz", 8
gksizz    =         ksizz
karc      Control   "arc", 9
gkarc     =         karc
kwild     Control   "wild", 10
gkwild    =         kwild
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
