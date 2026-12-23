<Cabbage>
form caption("Build a sword fight 4") size(742, 410), colour(20, 22, 42), pluginId("Ag52")
label bounds(14, 12, 460, 20) text("The duel") align("left") fontColour(255, 210, 31)
combobox bounds(552, 10, 176, 24) channel("learn") value(1) text("MIDI learn off", "Output Volume", "Steel Blade", "Steel Ring", "Steel Edge", "Movement Swing", "Movement Swing time", "Movement Scrape", "Fight Action", "Fight Speed", "Place Distance", "Place Reverb")
rslider bounds(14, 46, 88, 88) channel("volume") range(0, 1, 0.7, 1, 0.001) text("Volume") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(36, 134, 44, 22) channel("cc_volume") range(0, 127, 1, 1, 1) fontColour(255, 210, 31)
rslider bounds(118, 46, 88, 88) channel("size") range(0, 1, 0.286, 1, 0.001) text("Blade") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(140, 134, 44, 22) channel("cc_size") range(0, 127, 21, 1, 1) fontColour(255, 210, 31)
rslider bounds(222, 46, 88, 88) channel("ring") range(0, 1, 0.696, 1, 0.001) text("Ring") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(244, 134, 44, 22) channel("cc_ring") range(0, 127, 22, 1, 1) fontColour(255, 210, 31)
rslider bounds(326, 46, 88, 88) channel("edge") range(0, 1, 0.6, 1, 0.001) text("Edge") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(348, 134, 44, 22) channel("cc_edge") range(0, 127, 23, 1, 1) fontColour(255, 210, 31)
rslider bounds(430, 46, 88, 88) channel("swing") range(0, 1, 0.6, 1, 0.001) text("Swing") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(452, 134, 44, 22) channel("cc_swing") range(0, 127, 24, 1, 1) fontColour(255, 210, 31)
rslider bounds(534, 46, 88, 88) channel("swt") range(0, 1, 0.435, 1, 0.001) text("Swing time") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(556, 134, 44, 22) channel("cc_swt") range(0, 127, 25, 1, 1) fontColour(255, 210, 31)
rslider bounds(638, 46, 88, 88) channel("scrape") range(0, 1, 0.4, 1, 0.001) text("Scrape") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(660, 134, 44, 22) channel("cc_scrape") range(0, 127, 26, 1, 1) fontColour(255, 210, 31)
rslider bounds(14, 164, 88, 88) channel("act") range(0, 1, 0, 1, 0.001) text("Action") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(36, 252, 44, 22) channel("cc_act") range(0, 127, 27, 1, 1) fontColour(255, 210, 31)
rslider bounds(118, 164, 88, 88) channel("pace") range(0, 1, 0.559, 1, 0.001) text("Speed") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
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
; swords-4.csd: The duel
; Step 4 of 4: Build a sword fight. Classic style.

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
isize     chnget    "size"
gksize    init      0.4+isize*2.1
iring     chnget    "ring"
gkring    init      0.05*120^iring
iedge     chnget    "edge"
gkedge    init      iedge
iswing    chnget    "swing"
gkswing   init      iswing
iswt      chnget    "swt"
gkswt     init      0.08*12.5^iswt
iscrape   chnget    "scrape"
gkscrape  init      iscrape
iact      chnget    "act"
gkact     init      int(iact*3+.5)
ipace     chnget    "pace"
gkpace    init      0.3*20^ipace
idist     chnget    "dist"
gkdist    init      idist
iroom     chnget    "room"
gkroom    init      iroom

; THE FUNCTION TABLES
; THE MODES OF A BAR THAT IS THINNER AT ONE END
giblad    ftgen     20, 0, 16, -2, 1, 2.67, 3.94, 5.31, 7.12, 8.86, 10.9, 13.3, 15.1, 17.8, 20.4, 22.7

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

; TEN MODES OF A THIN BLADE. P4 LEVEL, P5 SIZE, P6 PLACE
          opcode    Blade, a, akii
aex, ksz, inum, iring xin
irat      table     inum, 20
kf        limit     640*irat/ksz, 60, 15000
kq        =         kf*iring*.4546/(1+inum*.25)
amod      mode      aex, kf, kq
aout      =         amod*kf/sr*4*(inum < 3 ? 1 : .45+i(gkedge)*.9)
          if        inum < 11 then
anx       Blade     aex, ksz, inum+1, iring
aout      =         aout+anx
          endif
          xout      aout
          endop

; TWO BLADES MEET
          instr     10
aclk      linseg    0, .0003, 1, .0012, 0, 1, 0
anoi      rand      1, 2
aex       =         aclk+aclk*anoi*.6
ijt       random    .97, 1.03
a1        Blade     aex, p5, 0, i(gkring)
a2        Blade     aex, p5*1.17*ijt, 0, i(gkring)*.8 ; THE OTHER ONE IS NOT THE SAME
aend      linseg    1, p3-.05, 1, .05, 0
aout      =         ((a1+a2*.8)*.2+aex*.25)*p4*aend
gaL       =         gaL+aout*sqrt(1-p6)
gaR       =         gaR+aout*sqrt(p6)
          endin

; THE BLADE CUTS THE AIR. P4 LEVEL, P5 SIZE, P6 PLACE
          instr     11
kx        linseg    0, p3, 1
kfast     =         sin(kx*3.14159)^3 ; SLOW, FAST, SLOW
anoi      rand      1, 2
a1        butterbp  anoi, (500+2600*kfast)/p5, 500+900*kfast
aout      =         a1*kfast*p4*1.3
kpan      =         p6+(kx-.5)*.6
kpan      limit     kpan, 0, 1
gaL       =         gaL+aout*sqrt(1-kpan)
gaR       =         gaR+aout*sqrt(kpan)
          endin

; STEEL SLIDES ALONG STEEL. P4 LEVEL, P5 SIZE, P6 PLACE
          instr     12
kx        linseg    0, p3, 1
anoi      dust2     .6, 2500+5000*kx
asl       butterbp  anoi, 2500+3500*kx, 3500
a1        Blade     anoi*.05, p5*(1.25-.35*kx), 0, .35
aenv      linseg    0, p3*.15, .5, p3*.75, 1, p3*.1, 0
aout      =         (asl*.4+a1*1.4)*aenv*p4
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
isz       =         i(gksize)*261.626/icps
iact      =         i(gkact)
          if        iact == 0 || iact == 3 then
          event_i   "i", 11, 0, i(gkswt), iamp*i(gkswing), isz, .4
          event_i   "i", 10, i(gkswt)*.55, i(gkring)*1.5+.2, iamp, isz, .5
          event_i   "i", 12, i(gkswt)*.6, .25, iamp*i(gkscrape)*.6, isz, .5
          elseif    iact == 1 then
          event_i   "i", 12, 0, .75, iamp*(.3+i(gkscrape)), isz, .5
          event_i   "i", 10, .7, i(gkring)*1.5+.2, iamp*.3, isz, .5
          elseif    iact == 2 then
          event_i   "i", 11, 0, i(gkswt), iamp*(.4+i(gkswing)), isz, .4
          endif
kwait     init      .8
kwait     =         kwait-ksmps/sr
          if        gkact == 3 && kwait <= 0 then
kd        random    0, 1
ks        random    .85, 1.2
kp        random    .25, .75
kv        random    .55, 1
          event     "i", 11, 0, gkswt, iamp*gkswing*kv, isz*ks, kp
          if        kd < .72 then
          event     "i", 10, gkswt*.55, gkring*1.2+.2, iamp*kv, isz*ks, kp
          endif
          if        kd > .5 && kd < .72 then
          event     "i", 12, gkswt*.6, .35, iamp*gkscrape*kv, isz*ks, kp
          endif
krs       random    .5, 1.6
kwait     =         krs/gkpace+(kd > .93 ? 1.5 : 0)
          endif
          endin

          instr     90                ; READS THE MIDI CONTROLLERS
kstatus, kchan, kdata1, kdata2 midiin
gknewcc   =         (kstatus == 176 ? 1 : 0)
gkcc      =         kdata1
gkccval   =         kdata2
kvolume   Control   "volume", 2
gkvolume  =         kvolume
ksize     Control   "size", 3
gksize    =         0.4+ksize*2.1
kring     Control   "ring", 4
gkring    =         0.05*120^kring
kedge     Control   "edge", 5
gkedge    =         kedge
kswing    Control   "swing", 6
gkswing   =         kswing
kswt      Control   "swt", 7
gkswt     =         0.08*12.5^kswt
kscrape   Control   "scrape", 8
gkscrape  =         kscrape
kact      Control   "act", 9
gkact     =         int(kact*3+.5)
kpace     Control   "pace", 10
gkpace    =         0.3*20^kpace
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
