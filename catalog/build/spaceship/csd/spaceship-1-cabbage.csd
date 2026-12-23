<Cabbage>
form caption("Build a spaceship and a warp drive 1") size(742, 292), colour(20, 22, 42), pluginId("G252")
label bounds(14, 12, 460, 20) text("On the bridge") align("left") fontColour(255, 210, 31)
combobox bounds(552, 10, 176, 24) channel("learn") value(1) text("MIDI learn off", "Output Volume", "Scene Scene", "Ship Size", "Ship Power", "Ship Singing", "Ship Throb", "Ship Computers", "Flight Time", "Flight Stars", "Place Distance", "Place Reverb")
rslider bounds(14, 46, 88, 88) channel("volume") range(0, 1, 0.7, 1, 0.001) text("Volume") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(36, 134, 44, 22) channel("cc_volume") range(0, 127, 1, 1, 1) fontColour(255, 210, 31)
rslider bounds(118, 46, 88, 88) channel("size") range(0, 1, 0.465, 1, 0.001) text("Size") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(140, 134, 44, 22) channel("cc_size") range(0, 127, 22, 1, 1) fontColour(255, 210, 31)
rslider bounds(222, 46, 88, 88) channel("power") range(0, 1, 0.5, 1, 0.001) text("Power") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(244, 134, 44, 22) channel("cc_power") range(0, 127, 23, 1, 1) fontColour(255, 210, 31)
rslider bounds(326, 46, 88, 88) channel("sing") range(0, 1, 0.4, 1, 0.001) text("Singing") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(348, 134, 44, 22) channel("cc_sing") range(0, 127, 24, 1, 1) fontColour(255, 210, 31)
rslider bounds(430, 46, 88, 88) channel("throb") range(0, 1, 0.586, 1, 0.001) text("Throb") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(452, 134, 44, 22) channel("cc_throb") range(0, 127, 25, 1, 1) fontColour(255, 210, 31)
keyboard bounds(14, 184, 714, 96)
</Cabbage>
<CsoundSynthesizer>
<CsOptions>
-n -d -+rtmidi=NULL -M0
</CsOptions>
<CsInstruments>
; spaceship-1.csd: On the bridge
; Step 1 of 3: Build a spaceship and a warp drive. Classic style.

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
isize     chnget    "size"
gksize    init      0.3*13.3333^isize
ipower    chnget    "power"
gkpower   init      ipower
ising     chnget    "sing"
gksing    init      ising
ithrob    chnget    "throb"
gkthrob   init      0.2*60^ithrob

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

; THE HUM OF A SHIP
          opcode    Ship, a, kk
krel, kpow xin
kf        =         (42+30*kpow)*krel/gksize^.7
kj        jspline   .004, .2, 1
a1        vco2      .4, kf*(1+kj)
a2        vco2      .4, kf*1.503*(1-kj)
a3        vco2      .3, kf*2.007
kth       poscil    .3, gkthrob
asum      =         (a1+a2+a3)*(1+kth)
alow      moogladder asum, 160+900*kpow+120*kth, .35
as1       poscil    .12, kf*24.2*(1+kj*2)
as2       poscil    .1, kf*32.7*(1-kj)
as3       poscil    .07, kf*41.1
kto       jspline   .5, .3, 1.5
anoi      pinker
aair      butterbp  anoi, 700, 700    ; THE VENTILATION
aout      =         alow*1.5+(as1+as2*(.5+kto)+as3)*gksing+aair*.22
          xout      aout
          endop

          instr     1                 ; ONE NOTE OF THE KEYBOARD
icps      cpsmidi
iamp      ampmidi   .6
kbend     pchbend                     ; FROM -1 TO 1
kcps      =         icps*semitone(kbend*2) ; TWO SEMITONES UP OR DOWN
ashp      Ship      kcps/261.626, gkpower
kenv      madsr     .4, .1, 1, .6
gaL       =         gaL+ashp*kenv*iamp
gaR       =         gaR+ashp*kenv*iamp
          endin

          instr     90                ; READS THE MIDI CONTROLLERS
kstatus, kchan, kdata1, kdata2 midiin
gknewcc   =         (kstatus == 176 ? 1 : 0)
gkcc      =         kdata1
gkccval   =         kdata2
kvolume   Control   "volume", 2
gkvolume  =         kvolume
ksize     Control   "size", 4
gksize    =         0.3*13.3333^ksize
kpower    Control   "power", 5
gkpower   =         kpower
ksing     Control   "sing", 6
gksing    =         ksing
kthrob    Control   "throb", 7
gkthrob   =         0.2*60^kthrob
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
