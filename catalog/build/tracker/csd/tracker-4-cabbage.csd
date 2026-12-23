<Cabbage>
form caption("Build a pitch tracker 4") size(742, 410), colour(20, 22, 42), pluginId("Q16v")
label bounds(14, 12, 460, 20) text("Side by side") align("left") fontColour(255, 210, 31)
combobox bounds(552, 10, 176, 24) channel("learn") value(1) text("MIDI learn off", "Output Volume", "Sound Source", "Output Effect", "Synthesizer Instrument", "Synthesizer Octave", "Synthesizer Glide", "Synthesizer Notes", "Tracker Sensitivity", "Synthesizer Brightness")
rslider bounds(14, 46, 88, 88) channel("volume") range(0, 1, 0.7, 1, 0.001) text("Volume") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(36, 134, 44, 22) channel("cc_volume") range(0, 127, 1, 1, 1) fontColour(255, 210, 31)
rslider bounds(118, 46, 88, 88) channel("src") range(0, 1, 1, 1, 0.001) text("Source") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(140, 134, 44, 22) channel("cc_src") range(0, 127, 21, 1, 1) fontColour(255, 210, 31)
rslider bounds(222, 46, 88, 88) channel("mix") range(0, 1, 0.6, 1, 0.001) text("Effect") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(244, 134, 44, 22) channel("cc_mix") range(0, 127, 22, 1, 1) fontColour(255, 210, 31)
rslider bounds(326, 46, 88, 88) channel("inst") range(0, 1, 0.333, 1, 0.001) text("Instrument") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(348, 134, 44, 22) channel("cc_inst") range(0, 127, 23, 1, 1) fontColour(255, 210, 31)
rslider bounds(430, 46, 88, 88) channel("oct") range(0, 1, 0.5, 1, 0.001) text("Octave") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(452, 134, 44, 22) channel("cc_oct") range(0, 127, 24, 1, 1) fontColour(255, 210, 31)
rslider bounds(534, 46, 88, 88) channel("gli") range(0, 1, 0.525, 1, 0.001) text("Glide") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(556, 134, 44, 22) channel("cc_gli") range(0, 127, 25, 1, 1) fontColour(255, 210, 31)
rslider bounds(638, 46, 88, 88) channel("grid") range(0, 1, 0, 1, 0.001) text("Notes") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(660, 134, 44, 22) channel("cc_grid") range(0, 127, 26, 1, 1) fontColour(255, 210, 31)
rslider bounds(14, 164, 88, 88) channel("sens") range(0, 1, 0.458, 1, 0.001) text("Sensitivity") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(36, 252, 44, 22) channel("cc_sens") range(0, 127, 27, 1, 1) fontColour(255, 210, 31)
rslider bounds(118, 164, 88, 88) channel("bri") range(0, 1, 0.5, 1, 0.001) text("Brightness") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(140, 252, 44, 22) channel("cc_bri") range(0, 127, 28, 1, 1) fontColour(255, 210, 31)
keyboard bounds(14, 302, 714, 96)
</Cabbage>
<CsoundSynthesizer>
<CsOptions>
-n -d -+rtmidi=NULL -M0
</CsOptions>
<CsInstruments>
; tracker-4.csd: Side by side
; Step 4 of 4: Build a pitch tracker. Classic style.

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
iinst     chnget    "inst"
gkinst    init      int(iinst*3+.5)
ioct      chnget    "oct"
gkoct     init      int(ioct*4+.5)
igli      chnget    "gli"
gkgli     init      1*300^igli
igrid     chnget    "grid"
gkgrid    init      int(igrid*3+.5)
isens     chnget    "sens"
gksens    init      0.002*50^isens
ibri      chnget    "bri"
gkbri     init      ibri

; THE FUNCTION TABLES
gisrc     ftgen     1, 0, 4, -2, 0, 2, 3, 4 ; THE NUMBERS OF THE RECORDINGS
gidru     ftgen     2, 0, 0, 1, "drumloop.aif", 0, 0, 0
gigui     ftgen     3, 0, 0, 1, "guitar.aif", 0, 0, 0
gispe     ftgen     4, 0, 0, 1, "speech1.aiff", 0, 0, 0
gigan     ftgen     5, 0, 4, -2, 1, 1.1, 1.3, 2.4 ; THEIR LEVELS
giscl     ftgen     20, 0, 64, -2, \
          1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0, 0, 0, 0, \
          1, 0, 1, 1, 0, 1, 0, 1, 1, 0, 1, 0, 0, 0, 0, 0, \
          1, 0, 0, 1, 0, 1, 0, 1, 0, 0, 1, 0, 0, 0, 0, 0 ; SEMITONES, MINOR, PENTATONIC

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

; HOW HIGH IS IT? A PITCH THAT YOU CAN TRUST
          opcode    Pitch, kk, a
ain       xin
alow      butterlp  ain, 1200
kraw, kdb ptrack    alow, 512
kloud     rms       ain, 20
kgood     init      180
          if        kraw > 60 && kraw < 1000 && kloud > .008 then
kgood     =         kraw              ; ONLY WHEN IT IS LOUD ENOUGH AND MAKES SENSE
          endif
kpit      mediank   kgood, 9, 17      ; THE MIDDLE OF THE LAST VALUES: ERRORS DISAPPEAR
          xout      kpit, kloud
          endop

; MOVES A PITCH TO THE NEAREST NOTE OF A SCALE
          opcode    Snap, k, kkk
kfrq, kgrid, kkey xin
knote     =         69+12*log2(limit(kfrq, 20, 9999)/440)
kbest     =         knote
          if        kgrid > 0 then
kdist     =         99
ki        =         -3
          while     ki <= 3 do
ktry      =         int(knote+.5)+ki
kin       table     ((ktry-kkey+1200)%12)+(kgrid-1)*16, 20 ; IS THIS NOTE IN THE SCALE?
          if        kin > 0 && abs(ktry-knote) < kdist then
kdist     =         abs(ktry-knote)
kbest     =         ktry
          endif
ki        =         ki+1
          od
          endif
          xout      kbest
          endop

; FOUR SYNTHESIZERS THAT FOLLOW
          opcode    Follow, a, kkk
kfrq, klev, ktrig xin
          if        gkinst == 0 then
aout      poscil    klev, kfrq
          elseif    gkinst == 1 then
aosc      vco2      klev, kfrq
aout      moogladder aosc, 300+gkbri*6000*limit(klev*3, 0, 1), .3
          elseif    gkinst == 2 then  ; A STRING THAT YOUR VOICE KEEPS PLUCKING
anoise    rand      klev, 2
aout      streson   anoise*.12, kfrq, .9+gkbri*.09
          else
acar      poscil    klev, kfrq
amod      poscil    kfrq*3.5*(gkbri*3+.2)*klev, kfrq*3.5
aout      poscil    klev, kfrq+amod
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
kinst     Control   "inst", 5
gkinst    =         int(kinst*3+.5)
koct      Control   "oct", 6
gkoct     =         int(koct*4+.5)
kgli      Control   "gli", 7
gkgli     =         1*300^kgli
kgrid     Control   "grid", 8
gkgrid    =         int(kgrid*3+.5)
ksens     Control   "sens", 9
gksens    =         0.002*50^ksens
kbri      Control   "bri", 10
gkbri     =         kbri
          endin

          instr     95                ; THE OUTPUT FOR ALL NOTES TOGETHER
aL        =         gaL*gkvolume*gkvolume*2
aR        =         gaR*gkvolume*gkvolume*2
ain       =         (aL+aR)*.5
kpit, kloud Pitch   ain
knote     Snap      kpit, gkgrid, 0
kfrq      =         cpsmidinn(knote+12*(gkoct-2))
kfrq      portk     kfrq, gkgli/1000, 200
kopen     portk     (kloud > gksens ? 1 : 0), .02
awL       Follow    kfrq*1.004, kloud*2.5*kopen, 0
awR       Follow    kfrq*.996, kloud*2.5*kopen, 0
adL       delay     awL, .24
adR       delay     awR, .36
awL       =         awL+adR*.35
awR       =         awR+adL*.35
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
