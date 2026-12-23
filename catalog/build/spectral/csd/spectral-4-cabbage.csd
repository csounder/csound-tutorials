<Cabbage>
form caption("Build a spectral synthesizer 4") size(742, 410), colour(20, 22, 42), pluginId("Sw2y")
label bounds(14, 12, 460, 20) text("From one sound into another") align("left") fontColour(255, 210, 31)
combobox bounds(552, 10, 176, 24) channel("learn") value(1) text("MIDI learn off", "Output Volume", "Source Sound", "Source Start", "Source Speed", "Time Freeze", "Time Blur", "Morph Second sound", "Morph Morph", "Shape Clean", "Shape Shift", "Shape Mouth", "Envelope Attack", "Envelope Release", "Space Chorus", "Space Delay", "Space Delay time", "Space Reverb")
rslider bounds(14, 46, 88, 88) channel("volume") range(0, 1, 0.7, 1, 0.001) text("Volume") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(36, 134, 44, 22) channel("cc_volume") range(0, 127, 1, 1, 1) fontColour(255, 210, 31)
rslider bounds(118, 46, 88, 88) channel("smp") range(0, 1, 0.333, 1, 0.001) text("Sound") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(140, 134, 44, 22) channel("cc_smp") range(0, 127, 21, 1, 1) fontColour(255, 210, 31)
rslider bounds(222, 46, 88, 88) channel("start") range(0, 1, 0.105, 1, 0.001) text("Start") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(244, 134, 44, 22) channel("cc_start") range(0, 127, 22, 1, 1) fontColour(255, 210, 31)
rslider bounds(326, 46, 88, 88) channel("speed") range(0, 1, 0.5, 1, 0.001) text("Speed") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(348, 134, 44, 22) channel("cc_speed") range(0, 127, 23, 1, 1) fontColour(255, 210, 31)
rslider bounds(430, 46, 88, 88) channel("frz") range(0, 1, 0, 1, 0.001) text("Freeze") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(452, 134, 44, 22) channel("cc_frz") range(0, 127, 24, 1, 1) fontColour(255, 210, 31)
rslider bounds(534, 46, 88, 88) channel("blur") range(0, 1, 0, 1, 0.001) text("Blur") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(556, 134, 44, 22) channel("cc_blur") range(0, 127, 25, 1, 1) fontColour(255, 210, 31)
rslider bounds(638, 46, 88, 88) channel("smp2") range(0, 1, 0.667, 1, 0.001) text("Second sound") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(660, 134, 44, 22) channel("cc_smp2") range(0, 127, 26, 1, 1) fontColour(255, 210, 31)
rslider bounds(14, 164, 88, 88) channel("morph") range(0, 1, 0, 1, 0.001) text("Morph") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(36, 252, 44, 22) channel("cc_morph") range(0, 127, 27, 1, 1) fontColour(255, 210, 31)
rslider bounds(118, 164, 88, 88) channel("att") range(0, 1, 0.472, 1, 0.001) text("Attack") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(140, 252, 44, 22) channel("cc_att") range(0, 127, 16, 1, 1) fontColour(255, 210, 31)
rslider bounds(222, 164, 88, 88) channel("rel") range(0, 1, 0.564, 1, 0.001) text("Release") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(244, 252, 44, 22) channel("cc_rel") range(0, 127, 17, 1, 1) fontColour(255, 210, 31)
keyboard bounds(14, 302, 714, 96)
</Cabbage>
<CsoundSynthesizer>
<CsOptions>
-n -d -+rtmidi=NULL -M0
</CsOptions>
<CsInstruments>
; spectral-4.csd: From one sound into another
; Step 4 of 5: Build a spectral synthesizer. Classic style.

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
ismp      chnget    "smp"
gksmp     init      int(ismp*3+.5)
istart    chnget    "start"
gkstart   init      istart*0.95
ispeed    chnget    "speed"
gkspeed   init      ispeed*2
ifrz      chnget    "frz"
gkfrz     init      int(ifrz*1+.5)
iblur     chnget    "blur"
gkblur    init      iblur*2
ismp2     chnget    "smp2"
gksmp2    init      int(ismp2*3+.5)
imorph    chnget    "morph"
gkmorph   init      imorph
iatt      chnget    "att"
gkatt     init      0.001*4000^iatt
irel      chnget    "rel"
gkrel     init      0.02*300^irel

; THE FUNCTION TABLES
gisam     ftgen     1, 0, 4, -2, 2, 3, 4, 5 ; THE NUMBERS OF THE SAMPLES
gispe     ftgen     2, 0, 0, 1, "speech1.aiff", 0, 0, 0
giper     ftgen     3, 0, 0, 1, "perotin.aif", 0, 0, 0
gisan     ftgen     4, 0, 0, 1, "santur1.aiff", 0, 0, 0
giflu     ftgen     5, 0, 0, 1, "stoneflute.aif", 0, 0, 0
gilev     ftgen     6, 0, 4, -2, 2.4, 1.6, 1.2, 1 ; THEIR LEVELS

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

; READS A SAMPLE IN A LOOP
          opcode    Reader, a, ikk
isnd, kstart, kspeed xin
ifn       table     isnd, 1
ilev      table     isnd, 6
ilen      =         ftlen(ifn)
aph       phasor    kspeed*ftsr(ifn)/ilen, i(kstart)
aout      table3    aph, ifn, 1
aout      =         aout*ilev
          xout      aout
          endop

          instr     1                 ; ONE NOTE OF THE KEYBOARD
icps      cpsmidi
iamp      ampmidi   .5
kbend     pchbend                     ; FROM -1 TO 1
kcps      =         icps*semitone(kbend*2) ; TWO SEMITONES UP OR DOWN
ain       Reader    i(gksmp), gkstart, gkspeed
ain2      Reader    i(gksmp2), gkstart, gkspeed
fsnd      pvsanal   ain, 1024, 256, 1024, 1
fsn2      pvsanal   ain2, 1024, 256, 1024, 1
fmor      pvsmorph  fsnd, fsn2, gkmorph, gkmorph ; LEVELS AND FREQUENCIES
kold      timeinsts
kfrz      =         (gkfrz == 1 && kold > .15 ? 1 : 0)
fice      pvsfreeze fmor, kfrz, kfrz
fblr      pvsblur   fice, gkblur, 2
fpit      pvscale   fblr, kcps/261.6
aout      pvsynth   fpit
kenv      madsr     i(gkatt), .1, 1, i(gkrel)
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
ksmp      Control   "smp", 3
gksmp     =         int(ksmp*3+.5)
kstart    Control   "start", 4
gkstart   =         kstart*0.95
kspeed    Control   "speed", 5
gkspeed   =         kspeed*2
kfrz      Control   "frz", 6
gkfrz     =         int(kfrz*1+.5)
kblur     Control   "blur", 7
gkblur    =         kblur*2
ksmp2     Control   "smp2", 8
gksmp2    =         int(ksmp2*3+.5)
kmorph    Control   "morph", 9
gkmorph   =         kmorph
katt      Control   "att", 13
gkatt     =         0.001*4000^katt
krel      Control   "rel", 14
gkrel     =         0.02*300^krel
          endin

          instr     95                ; THE OUTPUT FOR ALL NOTES TOGETHER
          outs      tanh(gaL*gkvolume*gkvolume*2), tanh(gaR*gkvolume*gkvolume*2) ; TANH KEEPS A FULL CHORD FROM CLIPPING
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
