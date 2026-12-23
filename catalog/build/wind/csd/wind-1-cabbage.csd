<Cabbage>
form caption("Build the wind 1") size(742, 292), colour(20, 22, 42), pluginId("Whpt")
label bounds(14, 12, 460, 20) text("Air that moves") align("left") fontColour(255, 210, 31)
combobox bounds(552, 10, 176, 24) channel("learn") value(1) text("MIDI learn off", "Output Volume", "Wind Force", "Wind Gusts", "Wind Speed of the gusts", "Obstacles Around the house", "Obstacles Wires", "Obstacles Leaves", "Obstacles Gap under the door", "Time Rises", "Time Falls", "Place Distance", "Place Reverb")
rslider bounds(14, 46, 88, 88) channel("volume") range(0, 1, 0.7, 1, 0.001) text("Volume") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(36, 134, 44, 22) channel("cc_volume") range(0, 127, 1, 1, 1) fontColour(255, 210, 31)
rslider bounds(118, 46, 88, 88) channel("force") range(0, 1, 0.5, 1, 0.001) text("Force") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(140, 134, 44, 22) channel("cc_force") range(0, 127, 21, 1, 1) fontColour(255, 210, 31)
rslider bounds(222, 46, 88, 88) channel("gust") range(0, 1, 0.6, 1, 0.001) text("Gusts") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(244, 134, 44, 22) channel("cc_gust") range(0, 127, 22, 1, 1) fontColour(255, 210, 31)
rslider bounds(326, 46, 88, 88) channel("grate") range(0, 1, 0.436, 1, 0.001) text("Speed of the gusts") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(348, 134, 44, 22) channel("cc_grate") range(0, 127, 23, 1, 1) fontColour(255, 210, 31)
rslider bounds(430, 46, 88, 88) channel("att") range(0, 1, 0.664, 1, 0.001) text("Rises") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(452, 134, 44, 22) channel("cc_att") range(0, 127, 28, 1, 1) fontColour(255, 210, 31)
rslider bounds(534, 46, 88, 88) channel("rel") range(0, 1, 0.735, 1, 0.001) text("Falls") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(556, 134, 44, 22) channel("cc_rel") range(0, 127, 14, 1, 1) fontColour(255, 210, 31)
keyboard bounds(14, 184, 714, 96)
</Cabbage>
<CsoundSynthesizer>
<CsOptions>
-n -d -+rtmidi=NULL -M0
</CsOptions>
<CsInstruments>
; wind-1.csd: Air that moves
; Step 1 of 4: Build the wind. Classic style.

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
iforce    chnget    "force"
gkforce   init      iforce
igust     chnget    "gust"
gkgust    init      igust
igrate    chnget    "grate"
gkgrate   init      0.05*40^igrate
iatt      chnget    "att"
gkatt     init      0.05*120^iatt
irel      chnget    "rel"
gkrel     init      0.1*80^irel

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
iamp      ampmidi   .5
kbend     pchbend                     ; FROM -1 TO 1
kcps      =         icps*semitone(kbend*2) ; TWO SEMITONES UP OR DOWN
kslow     jspline   1, gkgrate*.5, gkgrate*1.5
kfast     jspline   .35, gkgrate*3, gkgrate*7
kwind     limit     gkforce*(1+(kslow+kfast)*gkgust), 0, 1.6 ; HOW HARD IT BLOWS NOW
anoi      pinker
anoi      =         anoi*1.7
abody     butterbp  anoi, 250+900*kwind, 300+500*kwind
aout      =         abody*kwind*2.2
aenv      linsegr   0, i(gkatt), 1, 1, 1, i(gkrel), 0
gaL       =         gaL+aout*aenv*iamp
gaR       =         gaR+aout*aenv*iamp
          endin

          instr     90                ; READS THE MIDI CONTROLLERS
kstatus, kchan, kdata1, kdata2 midiin
gknewcc   =         (kstatus == 176 ? 1 : 0)
gkcc      =         kdata1
gkccval   =         kdata2
kvolume   Control   "volume", 2
gkvolume  =         kvolume
kforce    Control   "force", 3
gkforce   =         kforce
kgust     Control   "gust", 4
gkgust    =         kgust
kgrate    Control   "grate", 5
gkgrate   =         0.05*40^kgrate
katt      Control   "att", 10
gkatt     =         0.05*120^katt
krel      Control   "rel", 11
gkrel     =         0.1*80^krel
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
