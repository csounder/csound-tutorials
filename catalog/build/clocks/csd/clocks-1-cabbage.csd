<Cabbage>
form caption("Build clocks and bells 1") size(742, 292), colour(20, 22, 42), pluginId("X6he")
label bounds(14, 12, 460, 20) text("Tick and tock") align("left") fontColour(255, 210, 31)
combobox bounds(552, 10, 176, 24) channel("learn") value(1) text("MIDI learn off", "Output Volume", "Clock Clock", "Clock Tick", "Clock Runs", "Bell Strikes", "Bell Rings", "Bell Minor third", "Bell Beats", "Bell Between strokes", "Place Distance", "Place Reverb")
rslider bounds(14, 46, 88, 88) channel("volume") range(0, 1, 0.7, 1, 0.001) text("Volume") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(36, 134, 44, 22) channel("cc_volume") range(0, 127, 1, 1, 1) fontColour(255, 210, 31)
rslider bounds(118, 46, 88, 88) channel("kind") range(0, 1, 0.5, 1, 0.001) text("Clock") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(140, 134, 44, 22) channel("cc_kind") range(0, 127, 21, 1, 1) fontColour(255, 210, 31)
rslider bounds(222, 46, 88, 88) channel("tick") range(0, 1, 0.6, 1, 0.001) text("Tick") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(244, 134, 44, 22) channel("cc_tick") range(0, 127, 22, 1, 1) fontColour(255, 210, 31)
rslider bounds(326, 46, 88, 88) channel("tempo") range(0, 1, 0.333, 1, 0.001) text("Runs") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(348, 134, 44, 22) channel("cc_tempo") range(0, 127, 23, 1, 1) fontColour(255, 210, 31)
keyboard bounds(14, 184, 714, 96)
</Cabbage>
<CsoundSynthesizer>
<CsOptions>
-n -d -+rtmidi=NULL -M0
</CsOptions>
<CsInstruments>
; clocks-1.csd: Tick and tock
; Step 1 of 3: Build clocks and bells. Classic style.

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
gkkind    init      int(ikind*4+.5)
itick     chnget    "tick"
gktick    init      itick
itempo    chnget    "tempo"
gktempo   init      0.5*8^itempo

; THE FUNCTION TABLES
; FIVE CLOCKS: TICKS IN A SECOND, SIZE OF THE CASE IN HZ, BELL IN HZ, LEVEL OF THE BELL
giclk     ftgen     20, 0, 32, -2, 5, 5200, 0, 0, 2, 1900, 1050, .5, 1, 620, 311, 1, 1.35, 1150, 700, .7, .5, 260, 196, 1.3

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

; ONE TICK. P4 LEVEL, P5 CASE, P6 TICK OR TOCK
          instr     10
acl       linseg    0, .0002, 1, .0008, 0, .004, 0, .0002, .4, .0008, 0, 1, 0 ; THE TOOTH FALLS, AND BOUNCES
ifr       =         p5*(p6 == 1 ? 1 : .86)
a1        mode      acl, ifr, 11
a2        mode      acl, ifr*2.37, 16
a3        mode      acl, ifr*4.1, 20
anoi      rand      1, 2
aout      =         ((a1+a2*.9+a3*.7)*ifr/sr*7+acl*anoi*.3)*p4
gaL       =         gaL+aout*.9
gaR       =         gaR+aout*.8
          endin

          instr     1                 ; ONE NOTE OF THE KEYBOARD
icps      cpsmidi
iamp      ampmidi   .6
kbend     pchbend                     ; FROM -1 TO 1
kcps      =         icps*semitone(kbend*2) ; TWO SEMITONES UP OR DOWN
krt       table     gkkind*4, 20
kcs       table     gkkind*4+1, 20
ktk       metro     krt*gktempo
ktc       init      0
          if        ktk == 1 then
ktc       =         1-ktc
          event     "i", 10, 0, .15, iamp*gktick, kcs*kcps/261.626, ktc
          endif
          endin

          instr     90                ; READS THE MIDI CONTROLLERS
kstatus, kchan, kdata1, kdata2 midiin
gknewcc   =         (kstatus == 176 ? 1 : 0)
gkcc      =         kdata1
gkccval   =         kdata2
kvolume   Control   "volume", 2
gkvolume  =         kvolume
kkind     Control   "kind", 3
gkkind    =         int(kkind*4+.5)
ktick     Control   "tick", 4
gktick    =         ktick
ktempo    Control   "tempo", 5
gktempo   =         0.5*8^ktempo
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
