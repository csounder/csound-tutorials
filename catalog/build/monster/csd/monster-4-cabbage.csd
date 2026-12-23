<Cabbage>
form caption("Build a monster voice 4") size(742, 410), colour(20, 22, 42), pluginId("Nz9k")
label bounds(14, 12, 460, 20) text("Many of them, in a cave") align("left") fontColour(255, 210, 31)
combobox bounds(552, 10, 176, 24) channel("learn") value(1) text("MIDI learn off", "Output Volume", "Sound Source", "Output Effect", "Body Creature", "Body Size", "Throat Growl", "Throat Growl speed", "Throat Rough", "Throat Many", "Place Cave")
rslider bounds(14, 46, 88, 88) channel("volume") range(0, 1, 0.7, 1, 0.001) text("Volume") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(36, 134, 44, 22) channel("cc_volume") range(0, 127, 1, 1, 1) fontColour(255, 210, 31)
rslider bounds(118, 46, 88, 88) channel("src") range(0, 1, 1, 1, 0.001) text("Source") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(140, 134, 44, 22) channel("cc_src") range(0, 127, 21, 1, 1) fontColour(255, 210, 31)
rslider bounds(222, 46, 88, 88) channel("mix") range(0, 1, 1, 1, 0.001) text("Effect") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(244, 134, 44, 22) channel("cc_mix") range(0, 127, 22, 1, 1) fontColour(255, 210, 31)
rslider bounds(326, 46, 88, 88) channel("who") range(0, 1, 0, 1, 0.001) text("Creature") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(348, 134, 44, 22) channel("cc_who") range(0, 127, 23, 1, 1) fontColour(255, 210, 31)
rslider bounds(430, 46, 88, 88) channel("size") range(0, 1, 0.5, 1, 0.001) text("Size") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(452, 134, 44, 22) channel("cc_size") range(0, 127, 24, 1, 1) fontColour(255, 210, 31)
rslider bounds(534, 46, 88, 88) channel("growl") range(0, 1, 0.4, 1, 0.001) text("Growl") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(556, 134, 44, 22) channel("cc_growl") range(0, 127, 25, 1, 1) fontColour(255, 210, 31)
rslider bounds(638, 46, 88, 88) channel("grate") range(0, 1, 0.468, 1, 0.001) text("Growl speed") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(660, 134, 44, 22) channel("cc_grate") range(0, 127, 26, 1, 1) fontColour(255, 210, 31)
rslider bounds(14, 164, 88, 88) channel("rough") range(0, 1, 0.3, 1, 0.001) text("Rough") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(36, 252, 44, 22) channel("cc_rough") range(0, 127, 27, 1, 1) fontColour(255, 210, 31)
rslider bounds(118, 164, 88, 88) channel("legion") range(0, 1, 0, 1, 0.001) text("Many") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(140, 252, 44, 22) channel("cc_legion") range(0, 127, 28, 1, 1) fontColour(255, 210, 31)
rslider bounds(222, 164, 88, 88) channel("cave") range(0, 1, 0.25, 1, 0.001) text("Cave") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(244, 252, 44, 22) channel("cc_cave") range(0, 127, 14, 1, 1) fontColour(255, 210, 31)
keyboard bounds(14, 302, 714, 96)
</Cabbage>
<CsoundSynthesizer>
<CsOptions>
-n -d -+rtmidi=NULL -M0
</CsOptions>
<CsInstruments>
; monster-4.csd: Many of them, in a cave
; Step 4 of 4: Build a monster voice. Classic style.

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
iwho      chnget    "who"
gkwho     init      int(iwho*4+.5)
isize     chnget    "size"
gksize    init      -1+isize*2
igrowl    chnget    "growl"
gkgrowl   init      igrowl
igrate    chnget    "grate"
gkgrate   init      10*12^igrate
irough    chnget    "rough"
gkrough   init      irough
ilegion   chnget    "legion"
gklegion  init      ilegion
icave     chnget    "cave"
gkcave    init      icave

; THE FUNCTION TABLES
gisrc     ftgen     1, 0, 4, -2, 0, 2, 3, 4 ; THE NUMBERS OF THE RECORDINGS
gidru     ftgen     2, 0, 0, 1, "drumloop.aif", 0, 0, 0
gigui     ftgen     3, 0, 0, 1, "guitar.aif", 0, 0, 0
gispe     ftgen     4, 0, 0, 1, "speech1.aiff", 0, 0, 0
gigan     ftgen     5, 0, 4, -2, 1, 1.1, 1.3, 2.4 ; THEIR LEVELS
giwho     ftgen     20, 0, 8, -2, -8, 9, 0, 4, -5 ; SEMITONES FOR EACH CREATURE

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

; CHANGES THE PITCH WITH TWO PLAYBACK HEADS THAT TAKE TURNS
          opcode    Heads, a, akk
ain, kratio, kwin xin
kw        limit     kwin, .005, .2
aph1      phasor    (1-kratio)/kw   ; THE HEAD MOVES, AND THEN IT JUMPS BACK
aph2      =         frac(aph1+.5)
abuf      delayr    .25
a1        deltap3   .002+aph1*kw
a2        deltap3   .002+aph2*kw
          delayw    ain
aout      =         a1*sin(aph1*3.14159)^2+a2*sin(aph2*3.14159)^2
          xout      aout
          endop

; A THROAT THAT DOES NOT CLOSE WELL
          opcode    Throat, a, a
ain       xin
kjit      jspline   gkgrate*.3, 4, 15
apulse    vco2      .5, gkgrate+kjit, 4, .3 ; THE FALSE VOCAL CORDS OPEN AND CLOSE
apulse    =         .5+apulse
agr       =         ain*(1-gkgrowl)+ain*apulse*gkgrowl*1.7
kdr       =         1+gkrough*25
aout      =         tanh(agr*kdr)/sqrt(kdr)
aout      =         agr*(1-gkrough)+aout*gkrough
          xout      aout
          endop

; WHAT MAKES EACH CREATURE SPECIAL
          opcode    Creature, a, a
ain       xin
          if        gkwho == 2 then   ; ROBOT: ONE PITCH FOR EVERYTHING, AND A METAL TUBE
kloud     rms       ain, 30
asaw      vco2      1, 110
fvox      pvsanal   ain, 1024, 256, 1024, 1
fsaw      pvsanal   asaw, 1024, 256, 1024, 1
frob      pvsfilter fsaw, fvox, 1, 30
aout      pvsynth   frob
aout      comb      aout*.6, .12, .0045
          elseif    gkwho == 3 then   ; ALIEN: EVERY PARTIAL MOVES BY THE SAME AMOUNT
fvox      pvsanal   ain, 1024, 256, 1024, 1
kwob      poscil    60, 5
falien    pvshift   fvox, 180+kwob, 0
aout      pvsynth   falien
          elseif    gkwho == 4 then   ; DEMON: A SECOND VOICE, MUCH LOWER
adeep     Heads     ain, .6, .09
aout      =         ain*.6+adeep
          else
aout      =         ain
          endif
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
kwho      Control   "who", 5
gkwho     =         int(kwho*4+.5)
ksize     Control   "size", 6
gksize    =         -1+ksize*2
kgrowl    Control   "growl", 7
gkgrowl   =         kgrowl
kgrate    Control   "grate", 8
gkgrate   =         10*12^kgrate
krough    Control   "rough", 9
gkrough   =         krough
klegion   Control   "legion", 10
gklegion  =         klegion
kcave     Control   "cave", 11
gkcave    =         kcave
          endin

          instr     95                ; THE OUTPUT FOR ALL NOTES TOGETHER
aL        =         gaL*gkvolume*gkvolume*2
aR        =         gaR*gkvolume*gkvolume*2
ain       =         (aL+aR)*.5
kst       table     gkwho, 20
abody     Heads     ain, semitone(kst+gksize*5), .07
aspec     Creature  abody
amon      Throat    aspec
alow      Heads     amon, .84, .08
ahigh     Heads     amon, 1.12, .06
alow      delay     alow, .031
ahigh     delay     ahigh, .047
awL       =         amon+alow*gklegion
awR       =         amon+ahigh*gklegion
arL, arR  reverbsc  awL, awR, .92, 3000
awL       =         awL+arL*gkcave
awR       =         awR+arR*gkcave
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
