<Cabbage>
form caption("Build a home run and a strike 3") size(742, 410), colour(20, 22, 42), pluginId("Nb9q")
label bounds(14, 12, 460, 20) text("Ten pins") align("left") fontColour(255, 210, 31)
combobox bounds(552, 10, 176, 24) channel("learn") value(1) text("MIDI learn off", "Output Volume", "Sport Sport", "Bat Sweet spot", "Bat Power", "Bat Swing", "Bowling Rolls", "Bowling Pins", "Bowling Chaos", "Place Distance", "Place Reverb")
rslider bounds(14, 46, 88, 88) channel("volume") range(0, 1, 0.7, 1, 0.001) text("Volume") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(36, 134, 44, 22) channel("cc_volume") range(0, 127, 1, 1, 1) fontColour(255, 210, 31)
rslider bounds(118, 46, 88, 88) channel("act") range(0, 1, 0, 1, 0.001) text("Sport") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(140, 134, 44, 22) channel("cc_act") range(0, 127, 21, 1, 1) fontColour(255, 210, 31)
rslider bounds(222, 46, 88, 88) channel("sweet") range(0, 1, 0.8, 1, 0.001) text("Sweet spot") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(244, 134, 44, 22) channel("cc_sweet") range(0, 127, 22, 1, 1) fontColour(255, 210, 31)
rslider bounds(326, 46, 88, 88) channel("power") range(0, 1, 0.8, 1, 0.001) text("Power") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(348, 134, 44, 22) channel("cc_power") range(0, 127, 23, 1, 1) fontColour(255, 210, 31)
rslider bounds(430, 46, 88, 88) channel("swing") range(0, 1, 0.5, 1, 0.001) text("Swing") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(452, 134, 44, 22) channel("cc_swing") range(0, 127, 24, 1, 1) fontColour(255, 210, 31)
rslider bounds(534, 46, 88, 88) channel("roll") range(0, 1, 0.653, 1, 0.001) text("Rolls") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(556, 134, 44, 22) channel("cc_roll") range(0, 127, 25, 1, 1) fontColour(255, 210, 31)
rslider bounds(638, 46, 88, 88) channel("pins") range(0, 1, 1, 1, 0.001) text("Pins") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(660, 134, 44, 22) channel("cc_pins") range(0, 127, 26, 1, 1) fontColour(255, 210, 31)
rslider bounds(14, 164, 88, 88) channel("spin") range(0, 1, 0.5, 1, 0.001) text("Chaos") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(36, 252, 44, 22) channel("cc_spin") range(0, 127, 27, 1, 1) fontColour(255, 210, 31)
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
; strikes-3.csd: Ten pins
; Step 3 of 3: Build a home run and a strike. Classic style.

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
isweet    chnget    "sweet"
gksweet   init      isweet
ipower    chnget    "power"
gkpower   init      ipower
iswing    chnget    "swing"
gkswing   init      iswing
iroll     chnget    "roll"
gkroll    init      0.4*10^iroll
ipins     chnget    "pins"
gkpins    init      1+ipins*9
ispin     chnget    "spin"
gkspin    init      ispin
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

; BAT AND BALL. P4 LEVEL, P5 WOOD 0 OR METAL 1, P6 PLACE
          instr     10
isw       =         i(gksweet)
acl       linseg    0, .0002, 1, .0007+.002*(1-i(gkpower)), 0, 1, 0
anoi      rand      1, 2
ifr       =         (p5 == 0 ? 540 : 1850)
iq        =         (p5 == 0 ? 22 : 320)
a1        mode      acl, 172, (p5 == 0 ? 16 : 40) ; THIS ONE STINGS YOUR HANDS
a2        mode      acl, ifr, iq
a3        mode      acl, ifr*2.27, iq*.9
a4        mode      acl, ifr*3.65, iq*.8
aen       expon     1, .025, .001
aout      =         a1*.02*(1.1-isw)+(a2*1.2+a3+a4*.8)*ifr/sr*2.2*(.35+isw)+acl*anoi*1.2*(.4+isw)+anoi*aen*.25
aout      =         tanh(aout*1.6)*p4
gaL       =         gaL+aout*sqrt(1-p6)
gaR       =         gaR+aout*sqrt(p6)
          endin

; THE SWING. P4 LEVEL, P5 LENGTH, P6 PLACE
          instr     11
kx        line      0, p3, 1
ks        =         sin(kx*3.14159)^3
anoi      rand      1, 2
aout      butterbp  anoi, 250+1300*ks, 300+500*ks
aout      =         aout*ks*p4*1.3
gaL       =         gaL+aout*sqrt(1-p6)
gaR       =         gaR+aout*sqrt(p6)
          endin

; THE BALL ROLLS. P4 LEVEL, P5 HOW LONG
          instr     12
kx        line      0, p3, 1
anoi      rand      1, 2
apk       pinker
krt       =         7.5*(1-.2*kx)
kth       poscil    .25, krt          ; THE HOLES FOR THE FINGERS COME AROUND
alo       butterlp  apk, 130+90*kx
aup       butterbp  anoi, 700, 500
aen       linseg    0, .06, 1, p3-.08, .7, .02, 0
aout      =         (alo*5+aup*.12)*(1+kth)*aen*p4
adu       expon     1, .2, .001
adt       poscil    adu, 62
aout      =         aout+adt*p4*.8
gaL       =         gaL+aout*.9
gaR       =         gaR+aout*.8
          endin

; ONE PIN. P4 LEVEL, P5 PITCH, P6 PLACE
          instr     13
acl       linseg    0, .0002, 1, .0009, 0, 1, 0
a1        mode      acl, 640*p5, 24
a2        mode      acl, 1510*p5, 30
a3        mode      acl, 2660*p5, 30
anoi      rand      1, 2
aout      =         ((a1+a2*.9+a3*.7)*.045+acl*anoi*.5)*p4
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
          event_i   "i", 11, 0, .34, iamp*i(gkswing), 1, .4
          event_i   "i", 10, .17, .8, iamp*i(gkpower), i(gkact), .5
          elseif    i(gkact) == 2 then
          event_i   "i", 12, 0, i(gkroll), iamp*.7, 1
inm       =         int(i(gkpins)+.5)
ihs       =         inm*(3+int(i(gkspin)*7)) ; EVERY PIN HITS SEVERAL OTHERS
ik        =         0
          while     ik < ihs do
i1        random    0, 1
iwn       =         i(gkroll)+(ik < inm*.4 ? i1*.03 : i1*i1*(.35+i(gkspin)*1.5))
ilv       random    .25, 1
ipt       random    .85, 1.2
ipl       random    .2, .8
          event_i   "i", 13, iwn, .3, iamp*ilv*(ik < inm*.4 ? 1 : .5), ipt*(icps/261.626), ipl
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
kact      Control   "act", 3
gkact     =         int(kact*2+.5)
ksweet    Control   "sweet", 4
gksweet   =         ksweet
kpower    Control   "power", 5
gkpower   =         kpower
kswing    Control   "swing", 6
gkswing   =         kswing
kroll     Control   "roll", 7
gkroll    =         0.4*10^kroll
kpins     Control   "pins", 8
gkpins    =         1+kpins*9
kspin     Control   "spin", 9
gkspin    =         kspin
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
