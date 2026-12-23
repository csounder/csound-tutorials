<Cabbage>
form caption("Build a bit crusher 4") size(742, 410), colour(20, 22, 42), pluginId("Du2y")
label bounds(14, 12, 460, 20) text("Clean up, or not") align("left") fontColour(255, 210, 31)
combobox bounds(552, 10, 176, 24) channel("learn") value(1) text("MIDI learn off", "Output Volume", "Sound Source", "Output Effect", "Crush Bits", "Crush Rate", "Crush Unsteady", "Movement Follows loudness", "Tone Smooth", "Tone Gate")
rslider bounds(14, 46, 88, 88) channel("volume") range(0, 1, 0.7, 1, 0.001) text("Volume") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(36, 134, 44, 22) channel("cc_volume") range(0, 127, 1, 1, 1) fontColour(255, 210, 31)
rslider bounds(118, 46, 88, 88) channel("src") range(0, 1, 0.333, 1, 0.001) text("Source") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(140, 134, 44, 22) channel("cc_src") range(0, 127, 21, 1, 1) fontColour(255, 210, 31)
rslider bounds(222, 46, 88, 88) channel("mix") range(0, 1, 0.6, 1, 0.001) text("Effect") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(244, 134, 44, 22) channel("cc_mix") range(0, 127, 22, 1, 1) fontColour(255, 210, 31)
rslider bounds(326, 46, 88, 88) channel("bits") range(0, 1, 0.333, 1, 0.001) text("Bits") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(348, 134, 44, 22) channel("cc_bits") range(0, 127, 23, 1, 1) fontColour(255, 210, 31)
rslider bounds(430, 46, 88, 88) channel("rate") range(0, 1, 0.705, 1, 0.001) text("Rate") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(452, 134, 44, 22) channel("cc_rate") range(0, 127, 24, 1, 1) fontColour(255, 210, 31)
rslider bounds(534, 46, 88, 88) channel("jit") range(0, 1, 0, 1, 0.001) text("Unsteady") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(556, 134, 44, 22) channel("cc_jit") range(0, 127, 25, 1, 1) fontColour(255, 210, 31)
rslider bounds(638, 46, 88, 88) channel("track") range(0, 1, 0, 1, 0.001) text("Follows loudness") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(660, 134, 44, 22) channel("cc_track") range(0, 127, 26, 1, 1) fontColour(255, 210, 31)
rslider bounds(14, 164, 88, 88) channel("smooth") range(0, 1, 0.3, 1, 0.001) text("Smooth") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(36, 252, 44, 22) channel("cc_smooth") range(0, 127, 27, 1, 1) fontColour(255, 210, 31)
rslider bounds(118, 164, 88, 88) channel("gate") range(0, 1, 0.2, 1, 0.001) text("Gate") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(140, 252, 44, 22) channel("cc_gate") range(0, 127, 28, 1, 1) fontColour(255, 210, 31)
keyboard bounds(14, 302, 714, 96)
</Cabbage>
<CsoundSynthesizer>
<CsOptions>
-n -d -+rtmidi=NULL -M0
</CsOptions>
<CsInstruments>
; crusher-4.csd: Clean up, or not
; Step 4 of 4: Build a bit crusher. Classic style.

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
ibits     chnget    "bits"
gkbits    init      1+ibits*15
irate     chnget    "rate"
gkrate    init      200*220.5^irate
ijit      chnget    "jit"
gkjit     init      ijit
itrack    chnget    "track"
gktrack   init      itrack
ismooth   chnget    "smooth"
gksmooth  init      ismooth
igate     chnget    "gate"
gkgate    init      igate

; THE FUNCTION TABLES
gisrc     ftgen     1, 0, 4, -2, 0, 2, 3, 4 ; THE NUMBERS OF THE RECORDINGS
gidru     ftgen     2, 0, 0, 1, "drumloop.aif", 0, 0, 0
gigui     ftgen     3, 0, 0, 1, "guitar.aif", 0, 0, 0
gispe     ftgen     4, 0, 0, 1, "speech1.aiff", 0, 0, 0
gigan     ftgen     5, 0, 4, -2, 1, 1.1, 1.3, 2.4 ; THEIR LEVELS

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

; HOLDS EVERY SAMPLE UNTIL THE NEXT TICK OF A SLOWER CLOCK
          opcode    Hold, a, ak
ain, krate xin
          setksmps  1
kph       init      1
kval      init      0
kjit      init      1
kph       =         kph+krate*kjit/sr
          if        kph >= 1 then
kph       =         kph-1
kval      downsamp  ain
knew      random    -.9, .9
kjit      =         1+knew*gkjit      ; AN UNSTEADY CLOCK
          endif
aout      upsamp    kval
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
kbits     Control   "bits", 5
gkbits    =         1+kbits*15
krate     Control   "rate", 6
gkrate    =         200*220.5^krate
kjit      Control   "jit", 7
gkjit     =         kjit
ktrack    Control   "track", 8
gktrack   =         ktrack
ksmooth   Control   "smooth", 9
gksmooth  =         ksmooth
kgate     Control   "gate", 10
gkgate    =         kgate
          endin

          instr     95                ; THE OUTPUT FOR ALL NOTES TOGETHER
aL        =         gaL*gkvolume*gkvolume*2
aR        =         gaR*gkvolume*gkvolume*2
kloud     rms       (aL+aR)*.5, 20
kfol      portk     limit(kloud*6, .02, 1), .03
krt       =         gkrate*(1-gktrack)+gkrate*3*kfol*gktrack
ahL       Hold      aL, krt
ahR       Hold      aR, krt
kstep     =         2^(1-gkbits)
awL       =         floor(ahL/kstep+.5)*kstep
awR       =         floor(ahR/kstep+.5)*kstep
kcf       limit     krt*(.5+3*(1-gksmooth)^2), 100, 18000
awL       butterlp  awL, kcf
awR       butterlp  awR, kcf
kopen     portk     (kloud > gkgate*.05 ? 1 : 0), .01
awL       =         awL*kopen
awR       =         awR*kopen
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
