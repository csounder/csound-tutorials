<Cabbage>
form caption("Build a turntable 4") size(742, 410), colour(20, 22, 42), pluginId("F61m")
label bounds(14, 12, 460, 20) text("Vinyl") align("left") fontColour(255, 210, 31)
combobox bounds(552, 10, 176, 24) channel("learn") value(1) text("MIDI learn off", "Output Volume", "Record Record", "Record Start at", "Motor Pitch", "Motor Motor", "Motor Heavy", "Hand Scratch", "Hand Speed", "Hand Distance", "Hand Hand", "Hand Crossfader", "Vinyl Dust", "Vinyl Warped")
rslider bounds(14, 46, 88, 88) channel("volume") range(0, 1, 0.7, 1, 0.001) text("Volume") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(36, 134, 44, 22) channel("cc_volume") range(0, 127, 1, 1, 1) fontColour(255, 210, 31)
rslider bounds(118, 46, 88, 88) channel("rec") range(0, 1, 0.667, 1, 0.001) text("Record") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(140, 134, 44, 22) channel("cc_rec") range(0, 127, 21, 1, 1) fontColour(255, 210, 31)
rslider bounds(222, 46, 88, 88) channel("start") range(0, 1, 0, 1, 0.001) text("Start at") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(244, 134, 44, 22) channel("cc_start") range(0, 127, 22, 1, 1) fontColour(255, 210, 31)
rslider bounds(326, 46, 88, 88) channel("rpm") range(0, 1, 0.5, 1, 0.001) text("Pitch") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(348, 134, 44, 22) channel("cc_rpm") range(0, 127, 23, 1, 1) fontColour(255, 210, 31)
rslider bounds(430, 46, 88, 88) channel("motor") range(0, 1, 1, 1, 0.001) text("Motor") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(452, 134, 44, 22) channel("cc_motor") range(0, 127, 24, 1, 1) fontColour(255, 210, 31)
rslider bounds(534, 46, 88, 88) channel("brake") range(0, 1, 0.607, 1, 0.001) text("Heavy") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(556, 134, 44, 22) channel("cc_brake") range(0, 127, 25, 1, 1) fontColour(255, 210, 31)
rslider bounds(638, 46, 88, 88) channel("scr") range(0, 1, 0, 1, 0.001) text("Scratch") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(660, 134, 44, 22) channel("cc_scr") range(0, 127, 26, 1, 1) fontColour(255, 210, 31)
rslider bounds(14, 164, 88, 88) channel("srate") range(0, 1, 0.538, 1, 0.001) text("Speed") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(36, 252, 44, 22) channel("cc_srate") range(0, 127, 27, 1, 1) fontColour(255, 210, 31)
rslider bounds(118, 164, 88, 88) channel("sdist") range(0, 1, 0.4, 1, 0.001) text("Distance") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(140, 252, 44, 22) channel("cc_sdist") range(0, 127, 28, 1, 1) fontColour(255, 210, 31)
rslider bounds(222, 164, 88, 88) channel("hand") range(0, 1, 0.5, 1, 0.001) text("Hand") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(244, 252, 44, 22) channel("cc_hand") range(0, 127, 14, 1, 1) fontColour(255, 210, 31)
rslider bounds(326, 164, 88, 88) channel("cut") range(0, 1, 1, 1, 0.001) text("Crossfader") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(348, 252, 44, 22) channel("cc_cut") range(0, 127, 15, 1, 1) fontColour(255, 210, 31)
rslider bounds(430, 164, 88, 88) channel("dust") range(0, 1, 0.2, 1, 0.001) text("Dust") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(452, 252, 44, 22) channel("cc_dust") range(0, 127, 16, 1, 1) fontColour(255, 210, 31)
rslider bounds(534, 164, 88, 88) channel("warp") range(0, 1, 0.1, 1, 0.001) text("Warped") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(556, 252, 44, 22) channel("cc_warp") range(0, 127, 17, 1, 1) fontColour(255, 210, 31)
keyboard bounds(14, 302, 714, 96)
</Cabbage>
<CsoundSynthesizer>
<CsOptions>
-n -d -+rtmidi=NULL -M0
</CsOptions>
<CsInstruments>
; turntable-4.csd: Vinyl
; Step 4 of 4: Build a turntable. Classic style.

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
irec      chnget    "rec"
gkrec     init      int(irec*3+.5)
istart    chnget    "start"
gkstart   init      istart*0.95
irpm      chnget    "rpm"
gkrpm     init      -50+irpm*100
imotor    chnget    "motor"
gkmotor   init      int(imotor*1+.5)
ibrake    chnget    "brake"
gkbrake   init      0.05*60^ibrake
iscr      chnget    "scr"
gkscr     init      int(iscr*5+.5)
israte    chnget    "srate"
gksrate   init      0.5*28^israte
isdist    chnget    "sdist"
gksdist   init      isdist
ihand     chnget    "hand"
gkhand    init      ihand
icut      chnget    "cut"
gkcut     init      icut
idust     chnget    "dust"
gkdust    init      idust
iwarp     chnget    "warp"
gkwarp    init      iwarp

; THE FUNCTION TABLES
gipic     ftgen     1, 0, 4, -2, 2, 3, 4, 5 ; THE NUMBERS OF THE RECORDINGS
gispe     ftgen     2, 0, 0, 1, "speech1.aiff", 0, 0, 0
giper     ftgen     3, 0, 0, 1, "perotin.aif", 0, 0, 0
gidru     ftgen     4, 0, 0, 1, "drumloop.aif", 0, 0, 0
gigui     ftgen     5, 0, 0, 1, "guitar.aif", 0, 0, 0
gilev     ftgen     6, 0, 4, -2, 2.4, 1.8, 1, 1.3 ; THEIR LEVELS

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

          instr     1                 ; ONE NOTE OF THE KEYBOARD
icps      cpsmidi
iamp      ampmidi   .7
kbend     pchbend                     ; FROM -1 TO 1
kcps      =         icps*semitone(kbend*2) ; TWO SEMITONES UP OR DOWN
ifn       table     i(gkrec), 1
ilev      table     i(gkrec), 6
ilen      =         ftlen(ifn)
kgoal     =         (gkmotor == 1 ? 1+gkrpm/100 : 0)
kspd      init      0
kc        =         exp(-3*ksmps/(sr*gkbrake))
kspd      =         kgoal+(kspd-kgoal)*kc ; THE PLATE IS HEAVY: IT NEEDS TIME
kwarp     poscil    gkwarp*.03, .5556 ; ONE TURN OF THE RECORD
kspd2     =         kspd*(1+kwarp)
kph       phasor    gksrate
kwave     =         sin(kph*6.28318)  ; FORWARD AND BACK
          if        gkscr == 0 then
khand     =         0
kheld     =         0
          elseif    gkscr == 4 then   ; SCRIBBLE: VERY SHORT AND FAST
khand     poscil    gksdist*.03, gksrate*3
kheld     =         1
          elseif    gkscr == 5 then   ; YOUR OWN HAND
khand     portk     (gkhand-.5)*gksdist*2, .03
kheld     =         1
          else
khand     =         kwave*gksdist*.16
kheld     =         1
          endif
krun      init      i(gkstart)*ilen/ftsr(ifn)
kheld     portk     kheld, .02
krun      =         krun+kspd2*(1-kheld)*ksmps/sr ; THE HAND STOPS THE RECORD, NOT THE MOTOR
kplace    =         krun+khand
kplace    wrap      kplace, 0, ilen/ftsr(ifn)
kold      init      0
kjump     =         (abs(kplace-kold) > .5 ? 1 : 0)
kold      =         kplace
; THE OTHER HAND IS ON THE CROSSFADER
          if        gkscr == 2 then   ; CHIRP: CLOSED WHEN THE HAND TURNS AROUND
kcut      =         (abs(cos(kph*6.28318)) > .35 ? 1 : 0)
          elseif    gkscr == 3 then   ; TRANSFORMER: OPENS AND CLOSES FOUR TIMES
kcut      =         (frac(kph*8) < .5 ? 1 : 0)
          else
kcut      =         1
          endif
kcut      portk     kcut*gkcut, .002
aplace    interp    kplace
aout      table3    aplace*ftsr(ifn), ifn
aout      dcblock2  aout*ilev
aout      =         aout*kcut
adust     dust2     gkdust*.25, 14*gkdust+1
adust     butterbp  adust*4, 2500, 2500
asurf     pinker
asurf     butterhp  asurf*gkdust*.015, 400
aout      =         aout+adust+asurf
aout      butterhp  aout, 40
aout      pareq     aout, 9000, 1-gkdust*.5, .7, 2
kenv      madsr     .01, .1, 1, .1
gaL       =         gaL+aout*kenv*iamp
gaR       =         gaR+aout*kenv*iamp
          endin

          instr     90                ; READS THE MIDI CONTROLLERS
kstatus, kchan, kdata1, kdata2 midiin
gknewcc   =         (kstatus == 176 ? 1 : 0)
gkcc      =         kdata1
gkccval   =         kdata2
kvolume   Control   "volume", 2
gkvolume  =         kvolume
krec      Control   "rec", 3
gkrec     =         int(krec*3+.5)
kstart    Control   "start", 4
gkstart   =         kstart*0.95
krpm      Control   "rpm", 5
gkrpm     =         -50+krpm*100
kmotor    Control   "motor", 6
gkmotor   =         int(kmotor*1+.5)
kbrake    Control   "brake", 7
gkbrake   =         0.05*60^kbrake
kscr      Control   "scr", 8
gkscr     =         int(kscr*5+.5)
ksrate    Control   "srate", 9
gksrate   =         0.5*28^ksrate
ksdist    Control   "sdist", 10
gksdist   =         ksdist
khand     Control   "hand", 11
gkhand    =         khand
kcut      Control   "cut", 12
gkcut     =         kcut
kdust     Control   "dust", 13
gkdust    =         kdust
kwarp     Control   "warp", 14
gkwarp    =         kwarp
          endin

          instr     95                ; THE OUTPUT FOR ALL NOTES TOGETHER
aL        =         gaL*gkvolume*gkvolume*2
aR        =         gaR*gkvolume*gkvolume*2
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
