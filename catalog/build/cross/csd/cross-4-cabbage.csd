<Cabbage>
form caption("Build a cross synthesis effect 4") size(742, 410), colour(20, 22, 42), pluginId("Gugg")
label bounds(14, 12, 460, 20) text("Morph and blur") align("left") fontColour(255, 210, 31)
combobox bounds(552, 10, 176, 24) channel("learn") value(1) text("MIDI learn off", "Output Volume", "Sound Source", "Output Effect", "Sound Second sound", "Cross Kind", "Cross Follow", "Cross First or second", "Cross Detail", "Cross Blur", "Cross Level")
rslider bounds(14, 46, 88, 88) channel("volume") range(0, 1, 0.7, 1, 0.001) text("Volume") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(36, 134, 44, 22) channel("cc_volume") range(0, 127, 1, 1, 1) fontColour(255, 210, 31)
rslider bounds(118, 46, 88, 88) channel("src") range(0, 1, 1, 1, 0.001) text("Source") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(140, 134, 44, 22) channel("cc_src") range(0, 127, 21, 1, 1) fontColour(255, 210, 31)
rslider bounds(222, 46, 88, 88) channel("mix") range(0, 1, 1, 1, 0.001) text("Effect") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(244, 134, 44, 22) channel("cc_mix") range(0, 127, 22, 1, 1) fontColour(255, 210, 31)
rslider bounds(326, 46, 88, 88) channel("sec") range(0, 1, 0, 1, 0.001) text("Second sound") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(348, 134, 44, 22) channel("cc_sec") range(0, 127, 23, 1, 1) fontColour(255, 210, 31)
rslider bounds(430, 46, 88, 88) channel("kind") range(0, 1, 0, 1, 0.001) text("Kind") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(452, 134, 44, 22) channel("cc_kind") range(0, 127, 24, 1, 1) fontColour(255, 210, 31)
rslider bounds(534, 46, 88, 88) channel("fol") range(0, 1, 0.46, 1, 0.001) text("Follow") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(556, 134, 44, 22) channel("cc_fol") range(0, 127, 25, 1, 1) fontColour(255, 210, 31)
rslider bounds(638, 46, 88, 88) channel("amt") range(0, 1, 1, 1, 0.001) text("First or second") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(660, 134, 44, 22) channel("cc_amt") range(0, 127, 26, 1, 1) fontColour(255, 210, 31)
rslider bounds(14, 164, 88, 88) channel("sharp") range(0, 1, 0.7, 1, 0.001) text("Detail") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(36, 252, 44, 22) channel("cc_sharp") range(0, 127, 27, 1, 1) fontColour(255, 210, 31)
rslider bounds(118, 164, 88, 88) channel("blur") range(0, 1, 0, 1, 0.001) text("Blur") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(140, 252, 44, 22) channel("cc_blur") range(0, 127, 28, 1, 1) fontColour(255, 210, 31)
rslider bounds(222, 164, 88, 88) channel("gain") range(0, 1, 0.333, 1, 0.001) text("Level") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(244, 252, 44, 22) channel("cc_gain") range(0, 127, 14, 1, 1) fontColour(255, 210, 31)
keyboard bounds(14, 302, 714, 96)
</Cabbage>
<CsoundSynthesizer>
<CsOptions>
-n -d -+rtmidi=NULL -M0
</CsOptions>
<CsInstruments>
; cross-4.csd: Morph and blur
; Step 4 of 4: Build a cross synthesis effect. Classic style.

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
isec      chnget    "sec"
gksec     init      int(isec*3+.5)
ikind     chnget    "kind"
gkkind    init      int(ikind*3+.5)
ifol      chnget    "fol"
gkfol     init      2*150^ifol
iamt      chnget    "amt"
gkamt     init      iamt
isharp    chnget    "sharp"
gksharp   init      isharp
iblur     chnget    "blur"
gkblur    init      iblur
igain     chnget    "gain"
gkgain    init      igain*3

; THE FUNCTION TABLES
gisrc     ftgen     1, 0, 4, -2, 0, 2, 3, 4 ; THE NUMBERS OF THE RECORDINGS
gidru     ftgen     2, 0, 0, 1, "drumloop.aif", 0, 0, 0
gigui     ftgen     3, 0, 0, 1, "guitar.aif", 0, 0, 0
gispe     ftgen     4, 0, 0, 1, "speech1.aiff", 0, 0, 0
gigan     ftgen     5, 0, 4, -2, 1, 1.1, 1.3, 2.4 ; THEIR LEVELS
gisec     ftgen     6, 0, 4, -2, 7, 8, 9, 0 ; THE SECOND SOUNDS
giper     ftgen     7, 0, 0, 1, "perotin.aif", 0, 0, 0
gisan     ftgen     8, 0, 0, 1, "santur1.aiff", 0, 0, 0
giflu     ftgen     9, 0, 0, 1, "stoneflute.aif", 0, 0, 0
gaB       init      0                 ; THE SECOND SOUND TRAVELS HERE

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

          instr     1                 ; ONE NOTE OF THE KEYBOARD
icps      cpsmidi
iamp      ampmidi   .8
kbend     pchbend                     ; FROM -1 TO 1
kcps      =         icps*semitone(kbend*2) ; TWO SEMITONES UP OR DOWN
asrc      Source    kcps
kenv      madsr     .003, .1, 1, .08
gaL       =         gaL+asrc*kenv*iamp
gaR       =         gaR+asrc*kenv*iamp
          if        i(gksec) == 3 then
asec      vco2      .5, kcps
          else
if2       table     i(gksec), 6
aph       phasor    kcps/261.626*ftsr(if2)/ftlen(if2)
asec      table3    aph, if2, 1
          endif
gaB       =         gaB+asec*kenv*iamp*.8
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
ksec      Control   "sec", 5
gksec     =         int(ksec*3+.5)
kkind     Control   "kind", 6
gkkind    =         int(kkind*3+.5)
kfol      Control   "fol", 7
gkfol     =         2*150^kfol
kamt      Control   "amt", 8
gkamt     =         kamt
ksharp    Control   "sharp", 9
gksharp   =         ksharp
kblur     Control   "blur", 10
gkblur    =         kblur
kgain     Control   "gain", 11
gkgain    =         kgain*3
          endin

          instr     95                ; THE OUTPUT FOR ALL NOTES TOGETHER
aL        =         gaL*gkvolume*gkvolume*2
aR        =         gaR*gkvolume*gkvolume*2
ain       =         (aL+aR)*.5
asec      =         gaB*gkvolume*gkvolume*2
gaB       =         0
kloud     rms       ain, 50
kloud     portk     kloud, gkfol/1000
fone      pvsanal   ain, 1024, 256, 1024, 1
ftwo      pvsanal   asec, 1024, 256, 1024, 1
ffl       pvsfilter ftwo, fone, gkamt, 30
fmo       pvsmorph  fone, ftwo, gkamt, gksharp*gkamt
fsm1      pvsblur   ffl, gkblur, 1
fsm2      pvsblur   fmo, gkblur, 1
aspe      pvsynth   fsm1
amor      pvsynth   fsm2
          if        gkkind == 0 then
awL       =         asec*kloud*2.5*gkgain
          elseif    gkkind == 1 then
awL       =         ain*asec*6*gkgain
          elseif    gkkind == 2 then
awL       =         aspe*gkgain
          else
awL       =         amor*1.5*gkgain
          endif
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
