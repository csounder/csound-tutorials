<Cabbage>
form caption("Build a resonator 3") size(742, 410), colour(20, 22, 42), pluginId("A5kp")
label bounds(14, 12, 460, 20) text("Only the attacks") align("left") fontColour(255, 210, 31)
combobox bounds(552, 10, 176, 24) channel("learn") value(1) text("MIDI learn off", "Output Volume", "Sound Source", "Output Effect", "Strings Root", "Strings Chord", "Strings Ring", "Strings Damping", "Strings Movement", "Strings Speed")
rslider bounds(14, 46, 88, 88) channel("volume") range(0, 1, 0.7, 1, 0.001) text("Volume") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(36, 134, 44, 22) channel("cc_volume") range(0, 127, 1, 1, 1) fontColour(255, 210, 31)
rslider bounds(118, 46, 88, 88) channel("src") range(0, 1, 0.333, 1, 0.001) text("Source") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(140, 134, 44, 22) channel("cc_src") range(0, 127, 21, 1, 1) fontColour(255, 210, 31)
rslider bounds(222, 46, 88, 88) channel("mix") range(0, 1, 0.6, 1, 0.001) text("Effect") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(244, 134, 44, 22) channel("cc_mix") range(0, 127, 22, 1, 1) fontColour(255, 210, 31)
rslider bounds(326, 46, 88, 88) channel("root") range(0, 1, 0.396, 1, 0.001) text("Root") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(348, 134, 44, 22) channel("cc_root") range(0, 127, 23, 1, 1) fontColour(255, 210, 31)
rslider bounds(430, 46, 88, 88) channel("chord") range(0, 1, 0.6, 1, 0.001) text("Chord") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(452, 134, 44, 22) channel("cc_chord") range(0, 127, 24, 1, 1) fontColour(255, 210, 31)
rslider bounds(534, 46, 88, 88) channel("ring") range(0, 1, 0.686, 1, 0.001) text("Ring") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(556, 134, 44, 22) channel("cc_ring") range(0, 127, 25, 1, 1) fontColour(255, 210, 31)
rslider bounds(638, 46, 88, 88) channel("damp") range(0, 1, 0.35, 1, 0.001) text("Damping") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(660, 134, 44, 22) channel("cc_damp") range(0, 127, 26, 1, 1) fontColour(255, 210, 31)
rslider bounds(14, 164, 88, 88) channel("move") range(0, 1, 0, 1, 0.001) text("Movement") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(36, 252, 44, 22) channel("cc_move") range(0, 127, 27, 1, 1) fontColour(255, 210, 31)
rslider bounds(118, 164, 88, 88) channel("mrate") range(0, 1, 0.353, 1, 0.001) text("Speed") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(140, 252, 44, 22) channel("cc_mrate") range(0, 127, 28, 1, 1) fontColour(255, 210, 31)
keyboard bounds(14, 302, 714, 96)
</Cabbage>
<CsoundSynthesizer>
<CsOptions>
-n -d -+rtmidi=NULL -M0
</CsOptions>
<CsInstruments>
; resonator-3.csd: Only the attacks
; Step 3 of 3: Build a resonator. Classic style.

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
iroot     chnget    "root"
gkroot    init      24+iroot*48
ichord    chnget    "chord"
gkchord   init      int(ichord*5+.5)
iring     chnget    "ring"
gkring    init      0.05*300^iring
idamp     chnget    "damp"
gkdamp    init      idamp
imove     chnget    "move"
gkmove    init      imove
imrate    chnget    "mrate"
gkmrate   init      0.05*160^imrate

; THE FUNCTION TABLES
gisrc     ftgen     1, 0, 4, -2, 0, 2, 3, 4 ; THE NUMBERS OF THE RECORDINGS
gidru     ftgen     2, 0, 0, 1, "drumloop.aif", 0, 0, 0
gigui     ftgen     3, 0, 0, 1, "guitar.aif", 0, 0, 0
gispe     ftgen     4, 0, 0, 1, "speech1.aiff", 0, 0, 0
gigan     ftgen     5, 0, 4, -2, 1, 1.1, 1.3, 2.4 ; THEIR LEVELS
; SIX CHORDS WITH SIX STRINGS, IN SEMITONES ABOVE THE ROOT
gicho     ftgen     10, 0, 64, -2, 0, 12, 24, 36, 12, 24, 0, 0, 0, 7, 12, 19, 24, 31, 0, 0, 0, 7, 12, 16, 19, 24, 0, 0, 0, 7, 12, 15, 19, 24, 0, 0, 0, 7, 12, 17, 19, 24, 0, 0, 0, 11.3, 18.7, 25.1, 30.6, 34.9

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

; ONE STRING THAT ANSWERS
          opcode    Answer, a, ak
ain, kfreq xin
          setksmps  1
alast     init      0
kf        limit     kfreq, 20, 8000
kg        =         .001^(1/(kf*gkring))
abuf      delayr    .06
atap      deltap3   1/kf
alast     =         atap*(1-gkdamp*.8)+alast*gkdamp*.8
          delayw    ain+alast*kg
          xout      atap
          endop

; SIX STRINGS TUNED TO A CHORD: EACH ONE CALLS THE NEXT
          opcode    Chord, aa, ai
ain, inum xin
kst       table     gkchord*8+inum, 10
kmv       poscil    gkmove*2.5, gkmrate*(1+inum*.13), -1, inum/6
kst       portk     kst, .05
ast       Answer    ain, cpsmidinn(int(gkroot)+kst+kmv)
ipan      =         .1+.16*inum
aoL       =         ast*sqrt(1-ipan)
aoR       =         ast*sqrt(ipan)
          if        inum < 5 then
anL, anR  Chord     ain, inum+1
aoL       =         aoL+anL
aoR       =         aoR+anR
          endif
          xout      aoL, aoR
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
kroot     Control   "root", 5
gkroot    =         24+kroot*48
kchord    Control   "chord", 6
gkchord   =         int(kchord*5+.5)
kring     Control   "ring", 7
gkring    =         0.05*300^kring
kdamp     Control   "damp", 8
gkdamp    =         kdamp
kmove     Control   "move", 9
gkmove    =         kmove
kmrate    Control   "mrate", 10
gkmrate   =         0.05*160^kmrate
          endin

          instr     95                ; THE OUTPUT FOR ALL NOTES TOGETHER
aL        =         gaL*gkvolume*gkvolume*2
aR        =         gaR*gkvolume*gkvolume*2
ain       =         (aL+aR)*.5
afast     follow2   ain, .001, .02
aslow     follow2   ain, .03, .15
kopen     downsamp  afast-aslow*.8
ahit      =         ain*portk(limit(kopen*15, 0, 1), .002)
awL, awR  Chord     ahit, 0
awL       =         awL*.22
awR       =         awR*.22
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
