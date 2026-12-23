<Cabbage>
form caption("Build a wah-wah 4") size(742, 410), colour(20, 22, 42), pluginId("Pjqt")
label bounds(14, 12, 460, 20) text("Let it talk") align("left") fontColour(255, 210, 31)
combobox bounds(552, 10, 176, 24) channel("learn") value(1) text("MIDI learn off", "Output Volume", "Sound Source", "Output Effect", "Wah Pedal", "Wah Resonance", "Movement Moved by", "Movement Rate", "Movement Depth", "Movement Sensitivity", "Movement Falls back", "Mouth Talk", "Mouth Dirt")
rslider bounds(14, 46, 88, 88) channel("volume") range(0, 1, 0.7, 1, 0.001) text("Volume") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(36, 134, 44, 22) channel("cc_volume") range(0, 127, 1, 1, 1) fontColour(255, 210, 31)
rslider bounds(118, 46, 88, 88) channel("src") range(0, 1, 0.667, 1, 0.001) text("Source") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(140, 134, 44, 22) channel("cc_src") range(0, 127, 21, 1, 1) fontColour(255, 210, 31)
rslider bounds(222, 46, 88, 88) channel("mix") range(0, 1, 0.6, 1, 0.001) text("Effect") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(244, 134, 44, 22) channel("cc_mix") range(0, 127, 22, 1, 1) fontColour(255, 210, 31)
rslider bounds(326, 46, 88, 88) channel("pedal") range(0, 1, 0.4, 1, 0.001) text("Pedal") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(348, 134, 44, 22) channel("cc_pedal") range(0, 127, 23, 1, 1) fontColour(255, 210, 31)
rslider bounds(430, 46, 88, 88) channel("q") range(0, 1, 0.316, 1, 0.001) text("Resonance") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(452, 134, 44, 22) channel("cc_q") range(0, 127, 24, 1, 1) fontColour(255, 210, 31)
rslider bounds(534, 46, 88, 88) channel("mode") range(0, 1, 0, 1, 0.001) text("Moved by") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(556, 134, 44, 22) channel("cc_mode") range(0, 127, 25, 1, 1) fontColour(255, 210, 31)
rslider bounds(638, 46, 88, 88) channel("rate") range(0, 1, 0.589, 1, 0.001) text("Rate") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(660, 134, 44, 22) channel("cc_rate") range(0, 127, 26, 1, 1) fontColour(255, 210, 31)
rslider bounds(14, 164, 88, 88) channel("depth") range(0, 1, 0.8, 1, 0.001) text("Depth") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(36, 252, 44, 22) channel("cc_depth") range(0, 127, 27, 1, 1) fontColour(255, 210, 31)
rslider bounds(118, 164, 88, 88) channel("sens") range(0, 1, 0.368, 1, 0.001) text("Sensitivity") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(140, 252, 44, 22) channel("cc_sens") range(0, 127, 28, 1, 1) fontColour(255, 210, 31)
rslider bounds(222, 164, 88, 88) channel("back") range(0, 1, 0.546, 1, 0.001) text("Falls back") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(244, 252, 44, 22) channel("cc_back") range(0, 127, 14, 1, 1) fontColour(255, 210, 31)
rslider bounds(326, 164, 88, 88) channel("talk") range(0, 1, 0, 1, 0.001) text("Talk") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(348, 252, 44, 22) channel("cc_talk") range(0, 127, 15, 1, 1) fontColour(255, 210, 31)
rslider bounds(430, 164, 88, 88) channel("dirt") range(0, 1, 0.2, 1, 0.001) text("Dirt") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(452, 252, 44, 22) channel("cc_dirt") range(0, 127, 16, 1, 1) fontColour(255, 210, 31)
keyboard bounds(14, 302, 714, 96)
</Cabbage>
<CsoundSynthesizer>
<CsOptions>
-n -d -+rtmidi=NULL -M0
</CsOptions>
<CsInstruments>
; wah-4.csd: Let it talk
; Step 4 of 4: Build a wah-wah. Classic style.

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
isrc      chnget    "src"
gksrc     init      int(isrc*3+.5)
imix      chnget    "mix"
gkmix     init      imix
ipedal    chnget    "pedal"
gkpedal   init      ipedal
iq        chnget    "q"
gkq       init      1+iq*19
imode     chnget    "mode"
gkmode    init      int(imode*2+.5)
irate     chnget    "rate"
gkrate    init      0.2*50^irate
idepth    chnget    "depth"
gkdepth   init      -1+idepth*2
isens     chnget    "sens"
gksens    init      1+isens*19
iback     chnget    "back"
gkback    init      20*40^iback
italk     chnget    "talk"
gktalk    init      italk
idirt     chnget    "dirt"
gkdirt    init      idirt

; THE FUNCTION TABLES
gisrc     ftgen     1, 0, 4, -2, 0, 2, 3, 4 ; THE NUMBERS OF THE RECORDINGS
gidru     ftgen     2, 0, 0, 1, "drumloop.aif", 0, 0, 0
gigui     ftgen     3, 0, 0, 1, "guitar.aif", 0, 0, 0
gispe     ftgen     4, 0, 0, 1, "speech1.aiff", 0, 0, 0
gigan     ftgen     5, 0, 4, -2, 1, 1.1, 1.3, 2.4 ; THEIR LEVELS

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

; FOUR SOUNDS TO WORK WITH. MIDDLE C PLAYS A RECORDING AT ITS OWN SPEED
          opcode    Source, a, k
kcps      xin
isrc      =         i(gksrc)
          if        isrc == 0 then    ; A SYNTHESIZER
a1        vco2      .5, kcps
a2        vco2      .5, kcps*1.004
kcf       expsegr   5000, .5, 900, .3, 300
aout      moogladder a1+a2, kcf, .3
          else                        ; A RECORDING IN A LOOP
ifn       table     isrc, 1
aph       phasor    kcps/261.626*ftsr(ifn)/ftlen(ifn)
aout      table3    aph, ifn, 1
          endif
ilev      table     isrc, 5
aout      =         aout*ilev
          xout      aout
          endop

; THE FILTER OF THE PEDAL, FROM 350 TO 2200 HZ
          opcode    Wah, a, ak
ain, kpos xin
kfc       =         350*(6.3^limit(kpos, 0, 1))
alow, ahigh, aband svfilter ain, kfc, gkq
aout      =         aband*2.5/sqrt(gkq)+alow*.15
          xout      aout
          endop

          instr     1                 ; ONE NOTE OF THE KEYBOARD
icps      cpsmidi
iamp      ampmidi   .8
kbend     pchbend                     ; FROM -1 TO 1
kcps      =         icps*semitone(kbend*2) ; TWO SEMITONES UP OR DOWN
asrc      Source    kcps
kenv      madsr     .003, .1, 1, .08
gaL       =         gaL+asrc*kenv*iamp
gaR       =         gaR+asrc*kenv*iamp
          endin

          instr     90                ; READS THE MIDI CONTROLLERS
kstatus, kchan, kdata1, kdata2 midiin
gknewcc   =         (kstatus == 176 ? 1 : 0)
gkcc      =         kdata1
gkccval   =         kdata2
kvolume   Control   "volume", 2
gkvolume  =         kvolume
ksrc      Control   "src", 3
gksrc     =         int(ksrc*3+.5)
kmix      Control   "mix", 4
gkmix     =         kmix
kpedal    Control   "pedal", 5
gkpedal   =         kpedal
kq        Control   "q", 6
gkq       =         1+kq*19
kmode     Control   "mode", 7
gkmode    =         int(kmode*2+.5)
krate     Control   "rate", 8
gkrate    =         0.2*50^krate
kdepth    Control   "depth", 9
gkdepth   =         -1+kdepth*2
ksens     Control   "sens", 10
gksens    =         1+ksens*19
kback     Control   "back", 11
gkback    =         20*40^kback
ktalk     Control   "talk", 12
gktalk    =         ktalk
kdirt     Control   "dirt", 13
gkdirt    =         kdirt
          endin

          instr     95                ; THE OUTPUT FOR ALL NOTES TOGETHER
aL        =         gaL*gkvolume*gkvolume*2
aR        =         gaR*gkvolume*gkvolume*2
ain       =         (aL+aR)*.5
klfo      poscil    .5*gkdepth, gkrate
kloud     rms       (aL+aR)*.5, 30
kup       portk     limit(kloud*gksens, 0, 1), .008
kenv      init      0
kfall     =         .001^(1/(kr*gkback/1000)) ; HOW MUCH IS LEFT AFTER EACH K-CYCLE
kenv      =         (kup > kenv ? kup : kenv*kfall)
kmove     =         (gkmode == 1 ? klfo : (gkmode == 2 ? kenv*gkdepth : 0))
kpos      portk     gkpedal+kmove, .01
kdr       =         1+gkdirt*20
adr       =         tanh(ain*kdr)/sqrt(kdr)
awah      Wah       adr, kpos
kf1       =         300+500*limit(kpos, 0, 1)
kf2       =         800+1500*limit(kpos, 0, 1)
a1        reson     adr, kf1, 60, 1
a2        reson     adr, kf2, 110, 1
atalk     =         a1*2.2+a2*2
awL       =         awah*(1-gktalk)+atalk*gktalk
awR       =         awL
aL        =         aL*(1-gkmix)+awL*gkmix
aR        =         aR*(1-gkmix)+awR*gkmix
          outs      tanh(aL), tanh(aR) ; TANH KEEPS THE PEAKS FROM CLIPPING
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
