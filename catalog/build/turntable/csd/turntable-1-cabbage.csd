<Cabbage>
form caption("Build a turntable 1") size(742, 292), colour(20, 22, 42), pluginId("Orot")
label bounds(14, 12, 460, 20) text("Motor and plate") align("left") fontColour(255, 210, 31)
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
keyboard bounds(14, 184, 714, 96)
</Cabbage>
<CsoundSynthesizer>
<CsOptions>
-n -d -+rtmidi=NULL -M0
</CsOptions>
<CsInstruments>
; turntable-1.csd: Motor and plate
; Step 1 of 4: Build a turntable. Classic style.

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
aph       phasor    kspd*ftsr(ifn)/ilen, i(gkstart)
aout      table3    aph*ilen, ifn
aout      =         aout*ilev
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
