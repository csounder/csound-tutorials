<Cabbage>
form caption("Build finger snaps, claps and a whip 3") size(742, 410), colour(20, 22, 42), pluginId("Daif")
label bounds(14, 12, 460, 20) text("Finished for the mix") align("left") fontColour(255, 210, 31)
combobox bounds(552, 10, 176, 24) channel("learn") value(1) text("MIDI learn off", "Output Volume", "Sound Kind", "Sound Size", "Layers Hands", "Layers Loose", "Sound Tone", "Sound Body", "Mix Drive", "Mix Tail", "Mix Reverb", "Mix Gate")
rslider bounds(14, 46, 88, 88) channel("volume") range(0, 1, 0.7, 1, 0.001) text("Volume") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(36, 134, 44, 22) channel("cc_volume") range(0, 127, 1, 1, 1) fontColour(255, 210, 31)
rslider bounds(118, 46, 88, 88) channel("kind") range(0, 1, 0, 1, 0.001) text("Kind") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(140, 134, 44, 22) channel("cc_kind") range(0, 127, 21, 1, 1) fontColour(255, 210, 31)
rslider bounds(222, 46, 88, 88) channel("size") range(0, 1, 0.5, 1, 0.001) text("Size") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(244, 134, 44, 22) channel("cc_size") range(0, 127, 22, 1, 1) fontColour(255, 210, 31)
rslider bounds(326, 46, 88, 88) channel("crowd") range(0, 1, 0, 1, 0.001) text("Hands") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(348, 134, 44, 22) channel("cc_crowd") range(0, 127, 23, 1, 1) fontColour(255, 210, 31)
rslider bounds(430, 46, 88, 88) channel("loose") range(0, 1, 0.3, 1, 0.001) text("Loose") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(452, 134, 44, 22) channel("cc_loose") range(0, 127, 24, 1, 1) fontColour(255, 210, 31)
rslider bounds(534, 46, 88, 88) channel("tone") range(0, 1, 0.5, 1, 0.001) text("Tone") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(556, 134, 44, 22) channel("cc_tone") range(0, 127, 25, 1, 1) fontColour(255, 210, 31)
rslider bounds(638, 46, 88, 88) channel("body") range(0, 1, 0.4, 1, 0.001) text("Body") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(660, 134, 44, 22) channel("cc_body") range(0, 127, 26, 1, 1) fontColour(255, 210, 31)
rslider bounds(14, 164, 88, 88) channel("drive") range(0, 1, 0.2, 1, 0.001) text("Drive") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(36, 252, 44, 22) channel("cc_drive") range(0, 127, 27, 1, 1) fontColour(255, 210, 31)
rslider bounds(118, 164, 88, 88) channel("tail") range(0, 1, 0.508, 1, 0.001) text("Tail") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(140, 252, 44, 22) channel("cc_tail") range(0, 127, 28, 1, 1) fontColour(255, 210, 31)
rslider bounds(222, 164, 88, 88) channel("room") range(0, 1, 0.25, 1, 0.001) text("Reverb") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(244, 252, 44, 22) channel("cc_room") range(0, 127, 14, 1, 1) fontColour(255, 210, 31)
rslider bounds(326, 164, 88, 88) channel("gate") range(0, 1, 0, 1, 0.001) text("Gate") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(348, 252, 44, 22) channel("cc_gate") range(0, 127, 15, 1, 1) fontColour(255, 210, 31)
keyboard bounds(14, 302, 714, 96)
</Cabbage>
<CsoundSynthesizer>
<CsOptions>
-n -d -+rtmidi=NULL -M0
</CsOptions>
<CsInstruments>
; snaps-3.csd: Finished for the mix
; Step 3 of 3: Build finger snaps, claps and a whip. Classic style.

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
isize     chnget    "size"
gksize    init      0.4*6.25^isize
icrowd    chnget    "crowd"
gkcrowd   init      1+icrowd*11
iloose    chnget    "loose"
gkloose   init      iloose*60
itone     chnget    "tone"
gktone    init      0.5*4^itone
ibody     chnget    "body"
gkbody    init      ibody
idrive    chnget    "drive"
gkdrive   init      idrive
itail     chnget    "tail"
gktail    init      0.05*60^itail
iroom     chnget    "room"
gkroom    init      iroom
igate     chnget    "gate"
gkgate    init      int(igate*1+.5)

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

; ONE SNAP, CLAP OR WHIP. P4 LEVEL, P5 KIND, P6 PLACE, P7 PITCH
          instr     10
anoi      rand      1, 2
          if        p5 == 0 then      ; THE FINGER HITS THE PALM, AND THE PALM IS A SMALL BOX
acl       linseg    0, .0003, 1, .0015, 0, 1, 0
aen       expon     1, .035, .001
a1        reson     acl*anoi+anoi*aen*.08, 2150*p7, 320, 1
a2        reson     acl*anoi+anoi*aen*.08, 3400*p7, 650, 1
a3        poscil    aen*i(gkbody)*.5, 1180*p7
aout      =         a1*3.2+a2*2+a3+acl*anoi*.5
          elseif    p5 == 1 then      ; TWO PALMS, AND THE AIR BETWEEN THEM
acl       linseg    0, .0006, 1, .004, 0, 1, 0
aen       expon     1, .06, .001
aex       =         acl*anoi+anoi*aen*.25
a1        reson     aex, 1080*p7, 420, 1
a2        reson     aex, 2300*p7, 900, 1
a3        reson     aex, 520*p7, 220, 1
aout      =         a1*1.9+a2*1.3+a3*i(gkbody)*2.2+acl*anoi*.4
          else                        ; THE END OF A WHIP IS FASTER THAN SOUND
ish       =         .16
kx        linseg    0, ish, 1, .001, 0, 1, 0
asw       butterbp  anoi, 500+2600*kx*kx, 900
acl       linseg    0, ish, 0, .0002, 1.4, .001, -1, .001, 0, 1, 0
aen       expseg    .001, ish, .001, .001, 1, .05, .001, 1, .001
a1        butterhp  anoi*aen, 1800*p7
aout      =         asw*kx*kx*kx*.9+acl*2+a1*1.6
          endif
aout      =         aout*p4*.75
gaL       =         gaL+aout*sqrt(1-p6)
gaR       =         gaR+aout*sqrt(p6)
          endin

          instr     1                 ; ONE NOTE OF THE KEYBOARD
icps      cpsmidi
iamp      ampmidi   .7
kbend     pchbend                     ; FROM -1 TO 1
kcps      =         icps*semitone(kbend*2) ; TWO SEMITONES UP OR DOWN
inm       =         int(i(gkcrowd)+.5)
ik        =         0
          while     ik < inm do
ild       random    0, 1
ild       =         (ik == 0 ? 0 : ild*i(gkloose)/1000)
ipt       random    .88, 1.14
ipl       random    .1, .9
ilv       random    .5, 1
ikd       =         (i(gkkind) == 3 ? ik%2 : i(gkkind))
          event_i   "i", 10, ild, .5, iamp*(ik == 0 ? 1 : ilv)/(inm^.45), ikd, (ik == 0 ? .5 : ipl), i(gktone)*(ik == 0 ? 1 : ipt)*icps/261.626/i(gksize)^.4
ik        =         ik+1
          od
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
ksize     Control   "size", 4
gksize    =         0.4*6.25^ksize
kcrowd    Control   "crowd", 5
gkcrowd   =         1+kcrowd*11
kloose    Control   "loose", 6
gkloose   =         kloose*60
ktone     Control   "tone", 7
gktone    =         0.5*4^ktone
kbody     Control   "body", 8
gkbody    =         kbody
kdrive    Control   "drive", 9
gkdrive   =         kdrive
ktail     Control   "tail", 10
gktail    =         0.05*60^ktail
kroom     Control   "room", 11
gkroom    =         kroom
kgate     Control   "gate", 12
gkgate    =         int(kgate*1+.5)
          endin

          instr     95                ; THE OUTPUT FOR ALL NOTES TOGETHER
aL        =         gaL*gkvolume*gkvolume*2
aR        =         gaR*gkvolume*gkvolume*2
kd        =         1+gkdrive*8
aL        =         tanh(aL*kd)/(kd^.6)
aR        =         tanh(aR*kd)/(kd^.6)
arL, arR  reverbsc  aL, aR, .001^(.045/gktail), 9000
kloud     rms       aL+aR, 30
khold     init      0
khold     =         (kloud > .02 ? .16 : khold-ksmps/sr)
kgt       portk     (khold > 0 ? 1 : 1-gkgate), .008
aL        =         aL+arL*gkroom*1.4*kgt
aR        =         aR+arR*gkroom*1.4*kgt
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
