<Cabbage>
form caption("Build a granular processor 4") size(742, 410), colour(20, 22, 42), pluginId("Ilto")
label bounds(14, 12, 460, 20) text("Freeze, feedback and space") align("left") fontColour(255, 210, 31)
combobox bounds(552, 10, 176, 24) channel("learn") value(1) text("MIDI learn off", "Output Volume", "Sound Source", "Output Effect", "Grains Density", "Grains Size", "Grains How long ago", "Grains Scatter", "Pitch Pitch", "Pitch Random", "Pitch Backward", "Memory Freeze", "Memory Feedback", "Room Width", "Room Reverb")
rslider bounds(14, 46, 88, 88) channel("volume") range(0, 1, 0.7, 1, 0.001) text("Volume") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(36, 134, 44, 22) channel("cc_volume") range(0, 127, 1, 1, 1) fontColour(255, 210, 31)
rslider bounds(118, 46, 88, 88) channel("src") range(0, 1, 0.667, 1, 0.001) text("Source") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(140, 134, 44, 22) channel("cc_src") range(0, 127, 21, 1, 1) fontColour(255, 210, 31)
rslider bounds(222, 46, 88, 88) channel("mix") range(0, 1, 0.6, 1, 0.001) text("Effect") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(244, 134, 44, 22) channel("cc_mix") range(0, 127, 22, 1, 1) fontColour(255, 210, 31)
rslider bounds(326, 46, 88, 88) channel("dens") range(0, 1, 0.617, 1, 0.001) text("Density") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(348, 134, 44, 22) channel("cc_dens") range(0, 127, 23, 1, 1) fontColour(255, 210, 31)
rslider bounds(430, 46, 88, 88) channel("gsize") range(0, 1, 0.635, 1, 0.001) text("Size") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(452, 134, 44, 22) channel("cc_gsize") range(0, 127, 24, 1, 1) fontColour(255, 210, 31)
rslider bounds(534, 46, 88, 88) channel("ago") range(0, 1, 0.075, 1, 0.001) text("How long ago") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(556, 134, 44, 22) channel("cc_ago") range(0, 127, 25, 1, 1) fontColour(255, 210, 31)
rslider bounds(638, 46, 88, 88) channel("spray") range(0, 1, 0.3, 1, 0.001) text("Scatter") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(660, 134, 44, 22) channel("cc_spray") range(0, 127, 26, 1, 1) fontColour(255, 210, 31)
rslider bounds(14, 164, 88, 88) channel("pit") range(0, 1, 0.5, 1, 0.001) text("Pitch") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(36, 252, 44, 22) channel("cc_pit") range(0, 127, 27, 1, 1) fontColour(255, 210, 31)
rslider bounds(118, 164, 88, 88) channel("jpit") range(0, 1, 0, 1, 0.001) text("Random") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(140, 252, 44, 22) channel("cc_jpit") range(0, 127, 28, 1, 1) fontColour(255, 210, 31)
rslider bounds(222, 164, 88, 88) channel("rprob") range(0, 1, 0, 1, 0.001) text("Backward") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(244, 252, 44, 22) channel("cc_rprob") range(0, 127, 14, 1, 1) fontColour(255, 210, 31)
rslider bounds(326, 164, 88, 88) channel("frz") range(0, 1, 0, 1, 0.001) text("Freeze") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(348, 252, 44, 22) channel("cc_frz") range(0, 127, 15, 1, 1) fontColour(255, 210, 31)
rslider bounds(430, 164, 88, 88) channel("fb") range(0, 1, 0, 1, 0.001) text("Feedback") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(452, 252, 44, 22) channel("cc_fb") range(0, 127, 16, 1, 1) fontColour(255, 210, 31)
rslider bounds(534, 164, 88, 88) channel("width") range(0, 1, 0.9, 1, 0.001) text("Width") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(556, 252, 44, 22) channel("cc_width") range(0, 127, 17, 1, 1) fontColour(255, 210, 31)
rslider bounds(638, 164, 88, 88) channel("room") range(0, 1, 0.2, 1, 0.001) text("Reverb") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(660, 252, 44, 22) channel("cc_room") range(0, 127, 18, 1, 1) fontColour(255, 210, 31)
keyboard bounds(14, 302, 714, 96)
</Cabbage>
<CsoundSynthesizer>
<CsOptions>
-n -d -+rtmidi=NULL -M0
</CsOptions>
<CsInstruments>
; grainfx-4.csd: Freeze, feedback and space
; Step 4 of 4: Build a granular processor. Classic style.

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
idens     chnget    "dens"
gkdens    init      2*60^idens
igsize    chnget    "gsize"
gkgsize   init      10*50^igsize
iago      chnget    "ago"
gkago     init      iago*4000
ispray    chnget    "spray"
gkspray   init      ispray
ipit      chnget    "pit"
gkpit     init      -24+ipit*48
ijpit     chnget    "jpit"
gkjpit    init      int(ijpit*3+.5)
irprob    chnget    "rprob"
gkrprob   init      irprob
ifrz      chnget    "frz"
gkfrz     init      int(ifrz*1+.5)
ifb       chnget    "fb"
gkfb      init      ifb*0.95
iwidth    chnget    "width"
gkwidth   init      iwidth
iroom     chnget    "room"
gkroom    init      iroom

; THE FUNCTION TABLES
gisrc     ftgen     1, 0, 4, -2, 0, 2, 3, 4 ; THE NUMBERS OF THE RECORDINGS
gidru     ftgen     2, 0, 0, 1, "drumloop.aif", 0, 0, 0
gigui     ftgen     3, 0, 0, 1, "guitar.aif", 0, 0, 0
gispe     ftgen     4, 0, 0, 1, "speech1.aiff", 0, 0, 0
gigan     ftgen     5, 0, 4, -2, 1, 1.1, 1.3, 2.4 ; THEIR LEVELS
gibuf     ftgen     12, 0, 262144, -7, 0, 262144, 0 ; THE MEMORY: ALMOST SIX SECONDS
giwin     ftgen     13, 0, 1024, 20, 2, 1 ; THE SHAPE OF A GRAIN
gagL      init      0                 ; THE GRAINS COME HERE
gagR      init      0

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

; ONE GRAIN FROM THE MEMORY
          instr     10
aline     line      p4, 1, p4+sr*p5
aline     wrap      aline, 0, 262144
agr       table3    aline, 12
aenv      poscil    1, 1/p3, 13
gagL      =         gagL+agr*aenv*sqrt(1-p6)
gagR      =         gagR+agr*aenv*sqrt(p6)
          endin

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
kdens     Control   "dens", 5
gkdens    =         2*60^kdens
kgsize    Control   "gsize", 6
gkgsize   =         10*50^kgsize
kago      Control   "ago", 7
gkago     =         kago*4000
kspray    Control   "spray", 8
gkspray   =         kspray
kpit      Control   "pit", 9
gkpit     =         -24+kpit*48
kjpit     Control   "jpit", 10
gkjpit    =         int(kjpit*3+.5)
krprob    Control   "rprob", 11
gkrprob   =         krprob
kfrz      Control   "frz", 12
gkfrz     =         int(kfrz*1+.5)
kfb       Control   "fb", 13
gkfb      =         kfb*0.95
kwidth    Control   "width", 14
gkwidth   =         kwidth
kroom     Control   "room", 15
gkroom    =         kroom
          endin

          instr     95                ; THE OUTPUT FOR ALL NOTES TOGETHER
aL        =         gaL*gkvolume*gkvolume*2
aR        =         gaR*gkvolume*gkvolume*2
afbk      init      0
ain       =         (aL+aR)*.5+afbk
kwr       init      0
aw        phasor    sr/262144*(1-gkfrz) ; WHEN IT IS FROZEN, THE HEAD STANDS STILL
          if        gkfrz == 0 then
          tablew    ain, aw, 12, 1
          endif
kwr       downsamp  aw
ktick     metro     gkdens
klen      =         gkgsize/1000
ks1       random    -1, 1
kpan      random    .5-gkwidth*.5, .5+gkwidth*.5
kback     =         (gkago+(ks1+1)*gkspray*1500)/1000 ; EVERY GRAIN HAS ITS OWN DISTANCE
kd        random    0, 1
kj        random    -12, 12
kst       =         (gkjpit == 1 ? 12*int(kd*3-1) : (gkjpit == 2 ? 12*int(kd*2)+7*int(frac(kd*2)*2) : (gkjpit == 3 ? kj : 0)))
kr1       random    0, 1
krat      =         semitone(gkpit+kst)*(kr1 < gkrprob ? -1 : 1)
kneed     =         (krat > 1 ? krat : 1) ; A FAST GRAIN NEEDS A LONGER WAY BACK
kbeg      =         kwr*262144-(kback+klen*kneed+.01)*sr
kbeg      wrap      kbeg, 0, 262144
          schedkwhen ktick, 0, 0, 10, 0, klen, kbeg, krat, kpan
kg        =         1/sqrt(1+gkdens*klen*.6)
awL       =         gagL*kg*1.4
awR       =         gagR*kg*1.4
gagL      =         0
gagR      =         0
arL, arR  reverbsc  awL, awR, .88, 9000
awL       =         awL+arL*gkroom
awR       =         awR+arR*gkroom
afbk      =         tanh((awL+awR)*.5*gkfb)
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
