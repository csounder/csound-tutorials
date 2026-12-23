<Cabbage>
form caption("Build a stutter edit 3") size(742, 410), colour(20, 22, 42), pluginId("Qean")
label bounds(14, 12, 460, 20) text("Every piece is a note") align("left") fontColour(255, 210, 31)
combobox bounds(552, 10, 176, 24) channel("learn") value(1) text("MIDI learn off", "Output Volume", "Sound Source", "Output Effect", "Time Tempo", "Time Stutter", "Time Chance", "Repeat Length", "Repeat Faster", "Repeat Pitch", "Repeat Fade", "Repeat Filter", "Repeat Gate")
rslider bounds(14, 46, 88, 88) channel("volume") range(0, 1, 0.7, 1, 0.001) text("Volume") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(36, 134, 44, 22) channel("cc_volume") range(0, 127, 1, 1, 1) fontColour(255, 210, 31)
rslider bounds(118, 46, 88, 88) channel("src") range(0, 1, 0.333, 1, 0.001) text("Source") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(140, 134, 44, 22) channel("cc_src") range(0, 127, 21, 1, 1) fontColour(255, 210, 31)
rslider bounds(222, 46, 88, 88) channel("mix") range(0, 1, 1, 1, 0.001) text("Effect") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(244, 134, 44, 22) channel("cc_mix") range(0, 127, 22, 1, 1) fontColour(255, 210, 31)
rslider bounds(326, 46, 88, 88) channel("bpm") range(0, 1, 0.492, 1, 0.001) text("Tempo") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(348, 134, 44, 22) channel("cc_bpm") range(0, 127, 23, 1, 1) fontColour(255, 210, 31)
rslider bounds(430, 46, 88, 88) channel("on") range(0, 1, 0.333, 1, 0.001) text("Stutter") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(452, 134, 44, 22) channel("cc_on") range(0, 127, 24, 1, 1) fontColour(255, 210, 31)
rslider bounds(534, 46, 88, 88) channel("chance") range(0, 1, 0.4, 1, 0.001) text("Chance") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(556, 134, 44, 22) channel("cc_chance") range(0, 127, 25, 1, 1) fontColour(255, 210, 31)
rslider bounds(638, 46, 88, 88) channel("len") range(0, 1, 0.5, 1, 0.001) text("Length") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(660, 134, 44, 22) channel("cc_len") range(0, 127, 26, 1, 1) fontColour(255, 210, 31)
rslider bounds(14, 164, 88, 88) channel("accel") range(0, 1, 0, 1, 0.001) text("Faster") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(36, 252, 44, 22) channel("cc_accel") range(0, 127, 27, 1, 1) fontColour(255, 210, 31)
rslider bounds(118, 164, 88, 88) channel("fall") range(0, 1, 0.5, 1, 0.001) text("Pitch") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(140, 252, 44, 22) channel("cc_fall") range(0, 127, 28, 1, 1) fontColour(255, 210, 31)
rslider bounds(222, 164, 88, 88) channel("fade") range(0, 1, 0.2, 1, 0.001) text("Fade") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(244, 252, 44, 22) channel("cc_fade") range(0, 127, 14, 1, 1) fontColour(255, 210, 31)
rslider bounds(326, 164, 88, 88) channel("filt") range(0, 1, 0.5, 1, 0.001) text("Filter") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(348, 252, 44, 22) channel("cc_filt") range(0, 127, 15, 1, 1) fontColour(255, 210, 31)
rslider bounds(430, 164, 88, 88) channel("gate") range(0, 1, 0.889, 1, 0.001) text("Gate") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(452, 252, 44, 22) channel("cc_gate") range(0, 127, 16, 1, 1) fontColour(255, 210, 31)
keyboard bounds(14, 302, 714, 96)
</Cabbage>
<CsoundSynthesizer>
<CsOptions>
-n -d -+rtmidi=NULL -M0
</CsOptions>
<CsInstruments>
; stutter-3.csd: Every piece is a note
; Step 3 of 3: Build a stutter edit. Classic style.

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
ibpm      chnget    "bpm"
gkbpm     init      60+ibpm*120
ion       chnget    "on"
gkon      init      int(ion*3+.5)
ichance   chnget    "chance"
gkchance  init      ichance
ilen      chnget    "len"
gklen     init      int(ilen*4+.5)
iaccel    chnget    "accel"
gkaccel   init      iaccel
ifall     chnget    "fall"
gkfall    init      -24+ifall*48
ifade     chnget    "fade"
gkfade    init      ifade
ifilt     chnget    "filt"
gkfilt    init      -1+ifilt*2
igate     chnget    "gate"
gkgate    init      0.1+igate*0.9

; THE FUNCTION TABLES
gisrc     ftgen     1, 0, 4, -2, 0, 2, 3, 4 ; THE NUMBERS OF THE RECORDINGS
gidru     ftgen     2, 0, 0, 1, "drumloop.aif", 0, 0, 0
gigui     ftgen     3, 0, 0, 1, "guitar.aif", 0, 0, 0
gispe     ftgen     4, 0, 0, 1, "speech1.aiff", 0, 0, 0
gigan     ftgen     5, 0, 4, -2, 1, 1.1, 1.3, 2.4 ; THEIR LEVELS
gilen     ftgen     11, 0, 8, -2, 1, .5, .25, .125, .0625 ; NOTE LENGTHS IN BEATS
gibuf     ftgen     12, 0, 262144, -7, 0, 262144, 0 ; THE MEMORY: ALMOST SIX SECONDS
gaS       init      0                 ; THE PIECES COME HERE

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

; PLAYS ONE PIECE OF THE MEMORY
          instr     10
ist       =         p4
irat      =         p5
aline     line      0, 1, sr*irat
arep      table3    aline+ist, 12, 0, 0, 1
          if        p7 > 0 then
arep      butterhp  arep, 100*(40^p7)
          elseif    p7 < 0 then
arep      butterlp  arep, 12000*(40^p7)
          endif
aenv      linseg    0, .002, 1, p3-.006, 1, .004, 0
gaS       =         gaS+arep*aenv*p6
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
kbpm      Control   "bpm", 5
gkbpm     =         60+kbpm*120
kon       Control   "on", 6
gkon      =         int(kon*3+.5)
kchance   Control   "chance", 7
gkchance  =         kchance
klen      Control   "len", 8
gklen     =         int(klen*4+.5)
kaccel    Control   "accel", 9
gkaccel   =         kaccel
kfall     Control   "fall", 10
gkfall    =         -24+kfall*48
kfade     Control   "fade", 11
gkfade    =         kfade
kfilt     Control   "filt", 12
gkfilt    =         -1+kfilt*2
kgate     Control   "gate", 13
gkgate    =         0.1+kgate*0.9
          endin

          instr     95                ; THE OUTPUT FOR ALL NOTES TOGETHER
aL        =         gaL*gkvolume*gkvolume*2
aR        =         gaR*gkvolume*gkvolume*2
ilen      =         262144
aw        phasor    sr/ilen           ; THE RECORDING HEAD NEVER STOPS
          tablew    (aL+aR)*.5, aw, 12, 1
kwr       downsamp  aw
kbeat     phasor    gkbpm/60
kold      init      0
ktick     =         (kbeat < kold ? 1 : 0)
kold      =         kbeat
kcount    init      0
kon       init      0
kstart    init      0
          if        ktick == 1 then
kcount    =         (kcount+1)%4
kdice     random    0, 1
kon       =         (gkon == 3 || (gkon == 1 && kcount == 3) || (gkon == 2 && kdice < gkchance) ? 1 : 0)
kstart    =         kwr*ilen          ; REMEMBER WHERE THE BEAT BEGAN
          endif
klen      table     gklen, 11
knum      init      0                 ; WHICH REPETITION IS THIS?
kwait     init      0
          if        ktick == 1 then
knum      =         0
kwait     =         0
          endif
kwait     =         kwait-1/kr
          if        kon == 1 && kwait <= 0 then
kall      =         1/klen
kgo       =         knum/kall         ; FROM 0 TO 1 DURING THE BEAT
kls       =         klen*60/gkbpm*(1-gkaccel*.8*kgo)
          event     "i", 10, 0, kls*gkgate, kstart, semitone(gkfall*kgo), 1-gkfade*.8*kgo, gkfilt*kgo
kwait     =         kwait+kls
knum      =         knum+1
          endif
kx        portk     kon, .003
awL       =         aL*(1-kx)+gaS
awR       =         aR*(1-kx)+gaS
gaS       =         0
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
