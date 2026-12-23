<Cabbage>
form caption("Build a roaring monster 4") size(742, 410), colour(20, 22, 42), pluginId("Bi37")
label bounds(14, 12, 460, 20) text("It is coming") align("left") fontColour(255, 210, 31)
combobox bounds(552, 10, 176, 24) channel("learn") value(1) text("MIDI learn off", "Output Volume", "Beast Beast", "Throat Growl", "Throat Air", "Throat Opens the mouth", "Throat Rage", "Body Neck", "Body Length", "Body Steps", "Place Distance", "Place Reverb")
rslider bounds(14, 46, 88, 88) channel("volume") range(0, 1, 0.7, 1, 0.001) text("Volume") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(36, 134, 44, 22) channel("cc_volume") range(0, 127, 1, 1, 1) fontColour(255, 210, 31)
rslider bounds(118, 46, 88, 88) channel("kind") range(0, 1, 0.667, 1, 0.001) text("Beast") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(140, 134, 44, 22) channel("cc_kind") range(0, 127, 21, 1, 1) fontColour(255, 210, 31)
rslider bounds(222, 46, 88, 88) channel("growl") range(0, 1, 0.487, 1, 0.001) text("Growl") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(244, 134, 44, 22) channel("cc_growl") range(0, 127, 22, 1, 1) fontColour(255, 210, 31)
rslider bounds(326, 46, 88, 88) channel("air") range(0, 1, 0.5, 1, 0.001) text("Air") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(348, 134, 44, 22) channel("cc_air") range(0, 127, 23, 1, 1) fontColour(255, 210, 31)
rslider bounds(430, 46, 88, 88) channel("gape") range(0, 1, 0.8, 1, 0.001) text("Opens the mouth") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(452, 134, 44, 22) channel("cc_gape") range(0, 127, 24, 1, 1) fontColour(255, 210, 31)
rslider bounds(534, 46, 88, 88) channel("rage") range(0, 1, 0.5, 1, 0.001) text("Rage") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(556, 134, 44, 22) channel("cc_rage") range(0, 127, 25, 1, 1) fontColour(255, 210, 31)
rslider bounds(638, 46, 88, 88) channel("size") range(0, 1, 0.333, 1, 0.001) text("Neck") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(660, 134, 44, 22) channel("cc_size") range(0, 127, 26, 1, 1) fontColour(255, 210, 31)
rslider bounds(14, 164, 88, 88) channel("len") range(0, 1, 0.63, 1, 0.001) text("Length") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(36, 252, 44, 22) channel("cc_len") range(0, 127, 27, 1, 1) fontColour(255, 210, 31)
rslider bounds(118, 164, 88, 88) channel("steps") range(0, 1, 0, 1, 0.001) text("Steps") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(140, 252, 44, 22) channel("cc_steps") range(0, 127, 28, 1, 1) fontColour(255, 210, 31)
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
; beasts-4.csd: It is coming
; Step 4 of 4: Build a roaring monster. Classic style.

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
gkkind    init      int(ikind*3+.5)
igrowl    chnget    "growl"
gkgrowl   init      12*7.5^igrowl
iair      chnget    "air"
gkair     init      iair
igape     chnget    "gape"
gkgape    init      igape
irage     chnget    "rage"
gkrage    init      irage
isize     chnget    "size"
gksize    init      0.5+isize*1.5
ilen      chnget    "len"
gklen     init      0.4*15^ilen
isteps    chnget    "steps"
gksteps   init      isteps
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

; ONE STEP OF SOMETHING HEAVY
          instr     10
kf        expon     70, .5, 24
aenv      expon     1, p3, .001
atum      poscil    aenv, kf
anoi      rand      1, 2
agr       butterlp  anoi*aenv, 350
adust     butterbp  anoi*aenv^3, 1800, 1500
aout      =         (atum+agr*1.5+adust*.15)*p4
gaL       =         gaL+aout*sqrt(1-p5)
gaR       =         gaR+aout*sqrt(p5)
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
ilen      =         i(gklen)
kpush     linseg    0, ilen*.12, 1, ilen*.4, .85, ilen*.48, 0, 1, 0 ; THE LUNGS
kjit      jspline   .25, 3, 15
kgrw      =         gkgrowl*kcps/261.626*(.6+.7*kpush)*(1+kjit)
apls      mpulse    1, 1/kgrw
apls      butterlp  apls, 2500
anoi      rand      1, 2
asrc      =         apls*14*(1-gkair*.6)+anoi*gkair*.35
kop       =         kpush*gkgape      ; PRESSURE OPENS THE MOUTH
a1        reson     asrc, (180+420*kop)/gksize, 90, 1
a2        reson     asrc, (520+800*kop)/gksize, 150, 1
a3        reson     asrc, (1500+1200*kop)/gksize, 350, 1
abody     =         a1*1.4+a2+a3*.6
kdr       =         1+gkrage*14
abody     =         tanh(abody*kdr)/(kdr^.35)
          if        gkkind == 1 then  ; DRAGON: THE FIRE IN THE THROAT
acr       dust2     1, 400
afire     butterbp  anoi*.4+acr*2, 900+1800*kop, 1600
abody     =         abody*.6+afire*kpush*1.1
          elseif    gkkind == 2 then  ; DINOSAUR: A SCREAM ON TOP
kscr      =         (420+900*kop)*(1+kjit*.15)*kcps/261.626
ascr      vco2      1, kscr
asc2      vco2      1, kscr*1.063
ascr      butterbp  ascr+asc2, 1700, 1800
abody     =         abody*.8+ascr*kpush*kpush*.55
          elseif    gkkind == 3 then  ; ZOMBIE: A TIRED HUMAN VOICE
kmoan     =         (85+25*kpush)*(1+kjit*.3)*kcps/261.626
amoan     vco2      1, kmoan
am1       reson     amoan, 450+150*kop, 80, 1
am2       reson     amoan, 950, 120, 1
abody     =         abody*.45+(am1+am2)*.9
          endif
aout      =         abody*kpush*.7
kst       metro     .75
kleft     init      0
          if        kst == 1 && gksteps > 0 then
kleft     =         1-kleft
          event     "i", 10, 0, .9, gksteps*iamp*1.1, .3+.4*kleft
          endif
gaL       =         gaL+aout*iamp
gaR       =         gaR+aout*iamp
          endin

          instr     90                ; READS THE MIDI CONTROLLERS
kstatus, kchan, kdata1, kdata2 midiin
gknewcc   =         (kstatus == 176 ? 1 : 0)
gkcc      =         kdata1
gkccval   =         kdata2
kvolume   Control   "volume", 2
gkvolume  =         kvolume
kkind     Control   "kind", 3
gkkind    =         int(kkind*3+.5)
kgrowl    Control   "growl", 4
gkgrowl   =         12*7.5^kgrowl
kair      Control   "air", 5
gkair     =         kair
kgape     Control   "gape", 6
gkgape    =         kgape
krage     Control   "rage", 7
gkrage    =         krage
ksize     Control   "size", 8
gksize    =         0.5+ksize*1.5
klen      Control   "len", 9
gklen     =         0.4*15^klen
ksteps    Control   "steps", 10
gksteps   =         ksteps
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
