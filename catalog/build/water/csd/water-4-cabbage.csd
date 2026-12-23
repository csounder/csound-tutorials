<Cabbage>
form caption("Build a brook and the rain 4") size(742, 410), colour(20, 22, 42), pluginId("Q1cn")
label bounds(14, 12, 460, 20) text("Outside") align("left") fontColour(255, 210, 31)
combobox bounds(552, 10, 176, 24) channel("learn") value(1) text("MIDI learn off", "Output Volume", "Water Water", "Water How much", "Bubbles Size", "Bubbles Rise", "Bubbles Ring", "Water Hiss", "Water Changes", "Water Ends", "Place Distance", "Place Reverb")
rslider bounds(14, 46, 88, 88) channel("volume") range(0, 1, 0.7, 1, 0.001) text("Volume") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(36, 134, 44, 22) channel("cc_volume") range(0, 127, 1, 1, 1) fontColour(255, 210, 31)
rslider bounds(118, 46, 88, 88) channel("kind") range(0, 1, 0, 1, 0.001) text("Water") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(140, 134, 44, 22) channel("cc_kind") range(0, 127, 21, 1, 1) fontColour(255, 210, 31)
rslider bounds(222, 46, 88, 88) channel("flow") range(0, 1, 0.731, 1, 0.001) text("How much") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(244, 134, 44, 22) channel("cc_flow") range(0, 127, 22, 1, 1) fontColour(255, 210, 31)
rslider bounds(326, 46, 88, 88) channel("size") range(0, 1, 0.259, 1, 0.001) text("Size") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(348, 134, 44, 22) channel("cc_size") range(0, 127, 23, 1, 1) fontColour(255, 210, 31)
rslider bounds(430, 46, 88, 88) channel("rise") range(0, 1, 0.4, 1, 0.001) text("Rise") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(452, 134, 44, 22) channel("cc_rise") range(0, 127, 24, 1, 1) fontColour(255, 210, 31)
rslider bounds(534, 46, 88, 88) channel("ring") range(0, 1, 0.259, 1, 0.001) text("Ring") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(556, 134, 44, 22) channel("cc_ring") range(0, 127, 25, 1, 1) fontColour(255, 210, 31)
rslider bounds(638, 46, 88, 88) channel("hiss") range(0, 1, 0.3, 1, 0.001) text("Hiss") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(660, 134, 44, 22) channel("cc_hiss") range(0, 127, 26, 1, 1) fontColour(255, 210, 31)
rslider bounds(14, 164, 88, 88) channel("drift") range(0, 1, 0.5, 1, 0.001) text("Changes") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(36, 252, 44, 22) channel("cc_drift") range(0, 127, 27, 1, 1) fontColour(255, 210, 31)
rslider bounds(118, 164, 88, 88) channel("rel") range(0, 1, 0.54, 1, 0.001) text("Ends") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(140, 252, 44, 22) channel("cc_rel") range(0, 127, 28, 1, 1) fontColour(255, 210, 31)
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
; water-4.csd: Outside
; Step 4 of 4: Build a brook and the rain. Classic style.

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
gkkind    init      int(ikind*4+.5)
iflow     chnget    "flow"
gkflow    init      0.5*400^iflow
isize     chnget    "size"
gksize    init      0.3+isize*2.7
irise     chnget    "rise"
gkrise    init      irise
iring     chnget    "ring"
gkring    init      0.3+iring*2.7
ihiss     chnget    "hiss"
gkhiss    init      ihiss
idrift    chnget    "drift"
gkdrift   init      idrift
irel      chnget    "rel"
gkrel     init      0.05*100^irel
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

; ONE BUBBLE. P4 LEVEL, P5 FREQUENCY, P6 PLACE, P7 RISE
          instr     10
aenv      expon     1, p3, .001
kf        linseg    p5, p3, p5*(1+p7) ; IT COMES CLOSER TO THE SURFACE, AND THE PITCH RISES
aatt      linseg    0, .0015, 1, 1, 1
aout      poscil    aenv*aatt*p4, kf
gaL       =         gaL+aout*sqrt(1-p6)
gaR       =         gaR+aout*sqrt(p6)
          endin

; MANY BUBBLES AT RANDOM TIMES
          opcode    Bubbles, 0, kkkk
krate, klev, ksize, kspread xin
kwait     init      0
kwait     =         kwait-ksmps/sr
          if        kwait <= 0 then
ku        random    .0001, 1
kwait     =         -log(ku)/krate    ; THE PAUSES OF ANYTHING THAT HAPPENS BY CHANCE
ks        random    -1, 1
ksz       =         ksize*powoftwo(ks*kspread)
kv        random    .2, 1
kpan      random    .05, .95
          event     "i", 10, 0, .05*ksz*gkring, klev*kv*kv*sqrt(ksz), 1300/ksz, kpan, gkrise
          endif
          endop

; THE RAIN, AND WHAT IT FALLS ON
          opcode    Rain, a, k
kenv      xin
kmany     =         gkflow*8
adrop     dust      1, kmany
anoi      rand      1, 2
apatt     follow2   adrop, .0005, .006
apatt     =         apatt*anoi
          if        gkkind == 1 then  ; LEAVES: SOFT, WITH LITTLE CLICKS
aout      butterbp  apatt, 3200, 3500
aout      =         aout*1.2
          elseif    gkkind == 2 then  ; A TIN ROOF: EVERY DROP RINGS
a1        reson     adrop, 820, 18, 1
a2        reson     adrop, 1370, 22, 1
a3        reson     adrop, 2210, 30, 1
ah        butterhp  apatt, 2000
aout      =         (a1+a2+a3*.7)*9+ah*.5
          else                        ; A LAKE: A SOFT CARPET
aout      butterbp  apatt, 1500, 1800
aout      =         aout*.9
          endif
abed      butterhp  anoi, 3500
aout      =         (aout+abed*gkhiss*.09*sqrt(gkflow/40))*kenv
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
kflow     jspline   gkdrift*.7, .2, .9
kenv      madsr     .3, .1, 1, i(gkrel)
ksz       =         gksize*261.626/kcps
          if        gkkind == 0 then
          Bubbles   gkflow*(1+kflow)+.1, iamp*.4*kenv, ksz, 1.1
          elseif    gkkind == 3 then  ; ONLY SOME DROPS MAKE A BUBBLE IN THE LAKE
          Bubbles   gkflow*.7+.1, iamp*.22*kenv, ksz*.6, .5
          elseif    gkkind == 4 then
          Bubbles   gkflow*.03+.1, iamp*.8*kenv, ksz*1.4, .15
          endif
arain     =         0
          if        gkkind > 0 && gkkind < 4 then
arain     Rain      kenv*(1+kflow*.4)
          endif
abrook    pinker
abrook    butterbp  abrook, 700, 900
abrook    =         abrook*gkhiss*.25*kenv*(gkkind == 0 ? 1 : 0)
aran2     =         0
          if        gkkind > 0 && gkkind < 4 then
aran2     Rain      kenv*(1-kflow*.4)
          endif
gaL       =         gaL+arain+abrook*iamp
gaR       =         gaR+aran2+abrook*iamp
          endin

          instr     90                ; READS THE MIDI CONTROLLERS
kstatus, kchan, kdata1, kdata2 midiin
gknewcc   =         (kstatus == 176 ? 1 : 0)
gkcc      =         kdata1
gkccval   =         kdata2
kvolume   Control   "volume", 2
gkvolume  =         kvolume
kkind     Control   "kind", 3
gkkind    =         int(kkind*4+.5)
kflow     Control   "flow", 4
gkflow    =         0.5*400^kflow
ksize     Control   "size", 5
gksize    =         0.3+ksize*2.7
krise     Control   "rise", 6
gkrise    =         krise
kring     Control   "ring", 7
gkring    =         0.3+kring*2.7
khiss     Control   "hiss", 8
gkhiss    =         khiss
kdrift    Control   "drift", 9
gkdrift   =         kdrift
krel      Control   "rel", 10
gkrel     =         0.05*100^krel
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
