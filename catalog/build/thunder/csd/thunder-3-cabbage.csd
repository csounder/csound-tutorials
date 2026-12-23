<Cabbage>
form caption("Build a thunderstorm 3") size(742, 410), colour(20, 22, 42), pluginId("Ke1o")
label bounds(14, 12, 460, 20) text("The storm") align("left") fontColour(255, 210, 31)
combobox bounds(552, 10, 176, 24) channel("learn") value(1) text("MIDI learn off", "Output Volume", "Lightning Distance", "Lightning Crack", "Thunder Rolls", "Thunder Length", "Thunder Deep", "Weather Storm", "Weather Rain", "Weather Wind", "Weather Reverb")
rslider bounds(14, 46, 88, 88) channel("volume") range(0, 1, 0.7, 1, 0.001) text("Volume") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(36, 134, 44, 22) channel("cc_volume") range(0, 127, 1, 1, 1) fontColour(255, 210, 31)
rslider bounds(118, 46, 88, 88) channel("km") range(0, 1, 0.5, 1, 0.001) text("Distance") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(140, 134, 44, 22) channel("cc_km") range(0, 127, 21, 1, 1) fontColour(255, 210, 31)
rslider bounds(222, 46, 88, 88) channel("crack") range(0, 1, 0.7, 1, 0.001) text("Crack") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(244, 134, 44, 22) channel("cc_crack") range(0, 127, 22, 1, 1) fontColour(255, 210, 31)
rslider bounds(326, 46, 88, 88) channel("roll") range(0, 1, 0.6, 1, 0.001) text("Rolls") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(348, 134, 44, 22) channel("cc_roll") range(0, 127, 23, 1, 1) fontColour(255, 210, 31)
rslider bounds(430, 46, 88, 88) channel("length") range(0, 1, 0.648, 1, 0.001) text("Length") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(452, 134, 44, 22) channel("cc_length") range(0, 127, 24, 1, 1) fontColour(255, 210, 31)
rslider bounds(534, 46, 88, 88) channel("deep") range(0, 1, 0.6, 1, 0.001) text("Deep") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(556, 134, 44, 22) channel("cc_deep") range(0, 127, 25, 1, 1) fontColour(255, 210, 31)
rslider bounds(638, 46, 88, 88) channel("storm") range(0, 1, 0, 1, 0.001) text("Storm") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(660, 134, 44, 22) channel("cc_storm") range(0, 127, 26, 1, 1) fontColour(255, 210, 31)
rslider bounds(14, 164, 88, 88) channel("rain") range(0, 1, 0.3, 1, 0.001) text("Rain") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(36, 252, 44, 22) channel("cc_rain") range(0, 127, 27, 1, 1) fontColour(255, 210, 31)
rslider bounds(118, 164, 88, 88) channel("wind") range(0, 1, 0.2, 1, 0.001) text("Wind") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(140, 252, 44, 22) channel("cc_wind") range(0, 127, 28, 1, 1) fontColour(255, 210, 31)
rslider bounds(222, 164, 88, 88) channel("room") range(0, 1, 0.35, 1, 0.001) text("Reverb") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(244, 252, 44, 22) channel("cc_room") range(0, 127, 14, 1, 1) fontColour(255, 210, 31)
keyboard bounds(14, 302, 714, 96)
</Cabbage>
<CsoundSynthesizer>
<CsOptions>
-n -d -+rtmidi=NULL -M0
</CsOptions>
<CsInstruments>
; thunder-3.csd: The storm
; Step 3 of 3: Build a thunderstorm. Classic style.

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
ikm       chnget    "km"
gkkm      init      0.1*100^ikm
icrack    chnget    "crack"
gkcrack   init      icrack
iroll     chnget    "roll"
gkroll    init      iroll
ilength   chnget    "length"
gklength  init      1*12^ilength
ideep     chnget    "deep"
gkdeep    init      ideep
istorm    chnget    "storm"
gkstorm   init      istorm
irain     chnget    "rain"
gkrain    init      irain
iwind     chnget    "wind"
gkwind    init      iwind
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

; THE CRACK: A SHOCK, AND SMALLER ONES RIGHT AFTER IT
          instr     10
kn        linseg    900, p3, 60
anoi      rand      1, 2
acl       dust2     1, kn
asnap     expon     1, .05, .001
atear     expon     1, p3, .001
aout      =         (anoi*asnap*2.6+acl*atear*3)*p4
aout      butterlp  aout, p5
gaL       =         gaL+aout*.8
gaR       =         gaR+aout
          endin

; THE ROLL: MANY EXPLOSIONS, ONE AFTER THE OTHER, FROM FARTHER AND FARTHER AWAY
          instr     11
aenv      linseg    0, .04+p5*.05, 1, p3*.25, .7, p3*.7, 0, 1, 0
kbump     randomi   0, 1, 2+4*gkroll, 3
kbum2     randomi   0, 1, 7, 3
kwave     =         1-gkroll+gkroll*kbump*kbump*1.8*(.5+kbum2)
anoi      rand      1, 2
kcf       expseg    900/(1+p5*.5), p3, 70
a1        butterlp  anoi, kcf*(.6+kwave*.6)
a1        butterlp  a1, kcf*1.6
abrown    tone      anoi, 45
aout      =         (a1*2.6+abrown*gkdeep*9)*aenv*kwave*p4
adL       delay     aout, .013
gaL       =         gaL+aout*.8+adL*.3
gaR       =         gaR+aout*.5+adL*.6
          endin

          instr     1                 ; ONE NOTE OF THE KEYBOARD
icps      cpsmidi
iamp      ampmidi   .8
kbend     pchbend                     ; FROM -1 TO 1
kcps      =         icps*semitone(kbend*2) ; TWO SEMITONES UP OR DOWN
ikm       =         i(gkkm)
          event_i   "i", 10, 0, .7, iamp*i(gkcrack)/(.6+ikm), 16000/(1+ikm*2.5)
          event_i   "i", 11, .05+ikm*.05, i(gklength), iamp*.9/(.7+ikm*.12), ikm
kwait     init      3
kwait     =         kwait-ksmps/sr
          if        gkstorm > 0 && kwait <= 0 then
kk        random    -1, 1.5
kdist     =         gkkm*powoftwo(kk)
kv        random    .5, 1
kln       random    .6, 1.4
          event     "i", 10, 0, .7, iamp*kv*gkcrack/(.6+kdist), 16000/(1+kdist*2.5)
          event     "i", 11, .05+kdist*.05, gklength*kln, iamp*kv*.9/(.7+kdist*.12), kdist
krest     random    2, 16
kwait     =         krest*(1.15-gkstorm)
          endif
arn       rand      1, 2
arn2      rand      1, 2
adr       dust2     1, 1200
arL       butterhp  arn*.12+adr*.5, 2200
arR       butterhp  arn2*.12+adr*.4, 2200
kgust     jspline   .5, .1, .5
awn       pinker
awn       butterbp  awn, 400+250*kgust, 300
kenv      linsegr   0, 1.5, 1, 1, 1, 2, 0
gaL       =         gaL+(arL*gkrain*.6+awn*gkwind*(1+kgust))*kenv*iamp
gaR       =         gaR+(arR*gkrain*.6+awn*gkwind*(1-kgust*.5))*kenv*iamp
          endin

          instr     90                ; READS THE MIDI CONTROLLERS
kstatus, kchan, kdata1, kdata2 midiin
gknewcc   =         (kstatus == 176 ? 1 : 0)
gkcc      =         kdata1
gkccval   =         kdata2
kvolume   Control   "volume", 2
gkvolume  =         kvolume
kkm       Control   "km", 3
gkkm      =         0.1*100^kkm
kcrack    Control   "crack", 4
gkcrack   =         kcrack
kroll     Control   "roll", 5
gkroll    =         kroll
klength   Control   "length", 6
gklength  =         1*12^klength
kdeep     Control   "deep", 7
gkdeep    =         kdeep
kstorm    Control   "storm", 8
gkstorm   =         kstorm
krain     Control   "rain", 9
gkrain    =         krain
kwind     Control   "wind", 10
gkwind    =         kwind
kroom     Control   "room", 11
gkroom    =         kroom
          endin

          instr     95                ; THE OUTPUT FOR ALL NOTES TOGETHER
aL        =         gaL*gkvolume*gkvolume*2
aR        =         gaR*gkvolume*gkvolume*2
arL, arR  reverbsc  aL, aR, .9, 2500
aL        =         aL+arL*gkroom
aR        =         aR+arR*gkroom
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
