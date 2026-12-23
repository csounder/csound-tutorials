<Cabbage>
form caption("Build a ghost 2") size(742, 292), colour(20, 22, 42), pluginId("P31r")
label bounds(14, 12, 460, 20) text("A voice of air") align("left") fontColour(255, 210, 31)
combobox bounds(552, 10, 176, 24) channel("learn") value(1) text("MIDI learn off", "Output Volume", "Voice Wail", "Voice Wanders", "Voice Breath", "Voice Mouth", "Body Cold", "Body Backward", "Body Floats", "Time Appears", "Time Fades", "Place House")
rslider bounds(14, 46, 88, 88) channel("volume") range(0, 1, 0.7, 1, 0.001) text("Volume") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(36, 134, 44, 22) channel("cc_volume") range(0, 127, 1, 1, 1) fontColour(255, 210, 31)
rslider bounds(118, 46, 88, 88) channel("wail") range(0, 1, 0.417, 1, 0.001) text("Wail") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(140, 134, 44, 22) channel("cc_wail") range(0, 127, 21, 1, 1) fontColour(255, 210, 31)
rslider bounds(222, 46, 88, 88) channel("wander") range(0, 1, 0.508, 1, 0.001) text("Wanders") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(244, 134, 44, 22) channel("cc_wander") range(0, 127, 22, 1, 1) fontColour(255, 210, 31)
rslider bounds(326, 46, 88, 88) channel("breath") range(0, 1, 0.5, 1, 0.001) text("Breath") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(348, 134, 44, 22) channel("cc_breath") range(0, 127, 23, 1, 1) fontColour(255, 210, 31)
rslider bounds(430, 46, 88, 88) channel("word") range(0, 1, 0.3, 1, 0.001) text("Mouth") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(452, 134, 44, 22) channel("cc_word") range(0, 127, 24, 1, 1) fontColour(255, 210, 31)
rslider bounds(534, 46, 88, 88) channel("att") range(0, 1, 0.684, 1, 0.001) text("Appears") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(556, 134, 44, 22) channel("cc_att") range(0, 127, 28, 1, 1) fontColour(255, 210, 31)
rslider bounds(638, 46, 88, 88) channel("rel") range(0, 1, 0.776, 1, 0.001) text("Fades") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(660, 134, 44, 22) channel("cc_rel") range(0, 127, 14, 1, 1) fontColour(255, 210, 31)
keyboard bounds(14, 184, 714, 96)
</Cabbage>
<CsoundSynthesizer>
<CsOptions>
-n -d -+rtmidi=NULL -M0
</CsOptions>
<CsInstruments>
; ghosts-2.csd: A voice of air
; Step 2 of 4: Build a ghost. Classic style.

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
iwail     chnget    "wail"
gkwail    init      iwail*12
iwander   chnget    "wander"
gkwander  init      0.05*60^iwander
ibreath   chnget    "breath"
gkbreath  init      ibreath
iword     chnget    "word"
gkword    init      iword
iatt      chnget    "att"
gkatt     init      0.05*80^iatt
irel      chnget    "rel"
gkrel     init      0.1*80^irel

; THE FUNCTION TABLES
gicos     ftgen     1, 0, 16384, 11, 1  ; COSINE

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
iamp      ampmidi   .4
kbend     pchbend                     ; FROM -1 TO 1
kcps      =         icps*semitone(kbend*2) ; TWO SEMITONES UP OR DOWN
kw        jspline   gkwail, gkwander*.4, gkwander*1.5
kvib      poscil    .25, 5.5+kw*.05
kfrq      =         kcps*semitone(kw+kvib)
asrc      gbuzz     1, kfrq, 20, 1, .5, 1
anoi      rand      1, 2
amix      =         asrc*(1-gkbreath)+anoi*gkbreath*.7
km        =         limit(gkword+jspline:k(.3, .1, .6), 0, 1) ; THE MOUTH MOVES TOO: FROM U TO A
a1        reson     amix, 300+450*km, 70, 1
a2        reson     amix, 750+500*km, 90, 1
a3        reson     amix, 2400+300*km, 160, 1
avox      =         (a1+a2*.7+a3*.35)*5
aenv      linsegr   0, i(gkatt), 1, 1, 1, i(gkrel), 0
gaL       =         gaL+avox*aenv*iamp
gaR       =         gaR+avox*aenv*iamp
          endin

          instr     90                ; READS THE MIDI CONTROLLERS
kstatus, kchan, kdata1, kdata2 midiin
gknewcc   =         (kstatus == 176 ? 1 : 0)
gkcc      =         kdata1
gkccval   =         kdata2
kvolume   Control   "volume", 2
gkvolume  =         kvolume
kwail     Control   "wail", 3
gkwail    =         kwail*12
kwander   Control   "wander", 4
gkwander  =         0.05*60^kwander
kbreath   Control   "breath", 5
gkbreath  =         kbreath
kword     Control   "word", 6
gkword    =         kword
katt      Control   "att", 10
gkatt     =         0.05*80^katt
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
