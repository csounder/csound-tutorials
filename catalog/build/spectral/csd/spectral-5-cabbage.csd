<Cabbage>
form caption("Build a spectral synthesizer 5") size(742, 528), colour(20, 22, 42), pluginId("S4nq")
label bounds(14, 12, 460, 20) text("Shape, shift and space") align("left") fontColour(255, 210, 31)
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
rslider bounds(118, 164, 88, 88) channel("clean") range(0, 1, 0, 1, 0.001) text("Clean") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(140, 252, 44, 22) channel("cc_clean") range(0, 127, 28, 1, 1) fontColour(255, 210, 31)
rslider bounds(222, 164, 88, 88) channel("shift") range(0, 1, 0.333, 1, 0.001) text("Shift") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(244, 252, 44, 22) channel("cc_shift") range(0, 127, 14, 1, 1) fontColour(255, 210, 31)
rslider bounds(326, 164, 88, 88) channel("form") range(0, 1, 0, 1, 0.001) text("Mouth") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(348, 252, 44, 22) channel("cc_form") range(0, 127, 15, 1, 1) fontColour(255, 210, 31)
rslider bounds(430, 164, 88, 88) channel("att") range(0, 1, 0.472, 1, 0.001) text("Attack") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(452, 252, 44, 22) channel("cc_att") range(0, 127, 16, 1, 1) fontColour(255, 210, 31)
rslider bounds(534, 164, 88, 88) channel("rel") range(0, 1, 0.564, 1, 0.001) text("Release") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(556, 252, 44, 22) channel("cc_rel") range(0, 127, 17, 1, 1) fontColour(255, 210, 31)
rslider bounds(638, 164, 88, 88) channel("cho") range(0, 1, 0.3, 1, 0.001) text("Chorus") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(660, 252, 44, 22) channel("cc_cho") range(0, 127, 18, 1, 1) fontColour(255, 210, 31)
rslider bounds(14, 282, 88, 88) channel("del") range(0, 1, 0.15, 1, 0.001) text("Delay") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(36, 370, 44, 22) channel("cc_del") range(0, 127, 19, 1, 1) fontColour(255, 210, 31)
rslider bounds(118, 282, 88, 88) channel("dtime") range(0, 1, 0.368, 1, 0.001) text("Delay time") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(140, 370, 44, 22) channel("cc_dtime") range(0, 127, 70, 1, 1) fontColour(255, 210, 31)
rslider bounds(222, 282, 88, 88) channel("rev") range(0, 1, 0.25, 1, 0.001) text("Reverb") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(244, 370, 44, 22) channel("cc_rev") range(0, 127, 71, 1, 1) fontColour(255, 210, 31)
keyboard bounds(14, 420, 714, 96)
</Cabbage>
<CsoundSynthesizer>
<CsOptions>
-n -d -+rtmidi=NULL -M0
</CsOptions>
<CsInstruments>
; spectral-5.csd: Shape, shift and space
; Step 5 of 5: Build a spectral synthesizer. Classic style.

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
iclean    chnget    "clean"
gkclean   init      iclean
ishift    chnget    "shift"
gkshift   init      -500+ishift*1500
iform     chnget    "form"
gkform    init      int(iform*1+.5)
iatt      chnget    "att"
gkatt     init      0.001*4000^iatt
irel      chnget    "rel"
gkrel     init      0.02*300^irel
icho      chnget    "cho"
gkcho     init      icho
idel      chnget    "del"
gkdel     init      idel
idtime    chnget    "dtime"
gkdtime   init      30+idtime*870
irev      chnget    "rev"
gkrev     init      irev

; THE FUNCTION TABLES
gisam     ftgen     1, 0, 4, -2, 2, 3, 4, 5 ; THE NUMBERS OF THE SAMPLES
gispe     ftgen     2, 0, 0, 1, "speech1.aiff", 0, 0, 0
giper     ftgen     3, 0, 0, 1, "perotin.aif", 0, 0, 0
gisan     ftgen     4, 0, 0, 1, "santur1.aiff", 0, 0, 0
giflu     ftgen     5, 0, 0, 1, "stoneflute.aif", 0, 0, 0
gilev     ftgen     6, 0, 4, -2, 2.4, 1.6, 1.2, 1 ; THEIR LEVELS
giones    ftgen     7, 0, 1024, -7, 1, 1024, 1 ; THE SAME LIMIT FOR ALL BANDS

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

; CHORUS, STEREO DELAY AND REVERB FOR THE WHOLE INSTRUMENT
          opcode    Space, aa, aakkkk
aL, aR, kcho, kdel, kms, krev xin
alfo      poscil    2.5, .4
alfo2     poscil    2.5, .53
ac1       vdelay3   aL, 14+alfo, 50
ac2       vdelay3   aR, 17+alfo2, 50
aL        =         aL+ac2*kcho       ; THE CHORUS CROSSES THE SIDES
aR        =         aR+ac1*kcho
adL       init      0
adR       init      0
ams       interp    kms
abL       delayr    1.1
atL       deltap3   ams/1000
          delayw    aL+adR*.45
abR       delayr    1.1
atR       deltap3   ams/1000
          delayw    aR+adL*.45
adL       tone      atL, 4500
adR       tone      atR, 4500
aL        =         aL+adL*kdel
aR        =         aR+adR*kdel
arL, arR  reverbsc  aL, aR, .85, 8000
aL        =         aL+arL*krev
aR        =         aR+arR*krev
          xout      aL, aR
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
fcln      pvstencil fblr, 0, gkclean^2*.02, 7
          if        gkform == 1 then
fpit      pvscale   fcln, kcps/261.6, 1 ; 1 KEEPS THE FORMANTS
          else
fpit      pvscale   fcln, kcps/261.6
          endif
fsft      pvshift   fpit, gkshift, 0
aout      pvsynth   fsft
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
kclean    Control   "clean", 10
gkclean   =         kclean
kshift    Control   "shift", 11
gkshift   =         -500+kshift*1500
kform     Control   "form", 12
gkform    =         int(kform*1+.5)
katt      Control   "att", 13
gkatt     =         0.001*4000^katt
krel      Control   "rel", 14
gkrel     =         0.02*300^krel
kcho      Control   "cho", 15
gkcho     =         kcho
kdel      Control   "del", 16
gkdel     =         kdel
kdtime    Control   "dtime", 17
gkdtime   =         30+kdtime*870
krev      Control   "rev", 18
gkrev     =         krev
          endin

          instr     95                ; THE OUTPUT FOR ALL NOTES TOGETHER
aL        =         gaL*gkvolume*gkvolume*2
aR        =         gaR*gkvolume*gkvolume*2
aL, aR    Space     aL, aR, gkcho, gkdel, gkdtime, gkrev
          outs      tanh(aL), tanh(aR) ; TANH KEEPS A FULL CHORD FROM CLIPPING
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
