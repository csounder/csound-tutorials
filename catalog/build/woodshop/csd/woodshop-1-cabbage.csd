<Cabbage>
form caption("Build an axe, a saw and a drill 1") size(742, 292), colour(20, 22, 42), pluginId("Ya36")
label bounds(14, 12, 460, 20) text("The axe") align("left") fontColour(255, 210, 31)
combobox bounds(552, 10, 176, 24) channel("learn") value(1) text("MIDI learn off", "Output Volume", "Tool Tool", "Tool Material", "Tool Size", "Work Force", "Work Speed", "Work Splinters", "Work Goes on", "Place Distance", "Place Reverb")
rslider bounds(14, 46, 88, 88) channel("volume") range(0, 1, 0.7, 1, 0.001) text("Volume") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(36, 134, 44, 22) channel("cc_volume") range(0, 127, 1, 1, 1) fontColour(255, 210, 31)
rslider bounds(118, 46, 88, 88) channel("mat") range(0, 1, 0, 1, 0.001) text("Material") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(140, 134, 44, 22) channel("cc_mat") range(0, 127, 22, 1, 1) fontColour(255, 210, 31)
rslider bounds(222, 46, 88, 88) channel("size") range(0, 1, 0.455, 1, 0.001) text("Size") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(244, 134, 44, 22) channel("cc_size") range(0, 127, 23, 1, 1) fontColour(255, 210, 31)
rslider bounds(326, 46, 88, 88) channel("force") range(0, 1, 0.6, 1, 0.001) text("Force") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(348, 134, 44, 22) channel("cc_force") range(0, 127, 24, 1, 1) fontColour(255, 210, 31)
rslider bounds(430, 46, 88, 88) channel("chips") range(0, 1, 0.5, 1, 0.001) text("Splinters") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(452, 134, 44, 22) channel("cc_chips") range(0, 127, 26, 1, 1) fontColour(255, 210, 31)
keyboard bounds(14, 184, 714, 96)
</Cabbage>
<CsoundSynthesizer>
<CsOptions>
-n -d -+rtmidi=NULL -M0
</CsOptions>
<CsInstruments>
; woodshop-1.csd: The axe
; Step 1 of 3: Build an axe, a saw and a drill. Classic style.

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
imat      chnget    "mat"
gkmat     init      int(imat*1+.5)
isize     chnget    "size"
gksize    init      0.4*7.5^isize
iforce    chnget    "force"
gkforce   init      iforce
ichips    chnget    "chips"
gkchips   init      ichips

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

; THE AXE. P4 LEVEL, P5 SIZE, P6 PLACE
          instr     10
acl       linseg    0, .0004, 1, .0025, 0, 1, 0
anoi      rand      1, 2
          if        i(gkmat) == 0 then
a1        mode      acl, 118/p5^.6, 9 ; THE TRUNK
a2        mode      acl, 265/p5^.6, 11
a3        mode      acl, 590/p5^.5, 12
a4        mode      acl, 1320/p5^.4, 12
arg       =         (a1*.012+a2*.014+a3*.014+a4*.01)*2
          else
a1        mode      acl, 890/p5^.6, 210
a2        mode      acl, 2370/p5^.6, 260
a3        mode      acl, 4150/p5^.5, 260
arg       =         (a1+a2+a3)*.035
          endif
aen       expon     1, .06, .001
asp       expon     1, .22, .001
acr       dust2     1, 500          ; FIBERS TEAR
acr       =         acr*asp
acr       butterbp  acr, 2300, 2600
aout      =         (arg+acl*anoi*.7+anoi*aen*.12+acr*gkchips*2.2*(1-gkmat))*p4
aout      =         tanh(aout*1.5)
gaL       =         gaL+aout*sqrt(1-p6)
gaR       =         gaR+aout*sqrt(p6)
          endin

          instr     1                 ; ONE NOTE OF THE KEYBOARD
icps      cpsmidi
iamp      ampmidi   .7
kbend     pchbend                     ; FROM -1 TO 1
kcps      =         icps*semitone(kbend*2) ; TWO SEMITONES UP OR DOWN
isz       =         261.626/icps
isz       =         isz*i(gksize)
          event_i   "i", 10, 0, .9, iamp*(.4+i(gkforce)*.6), isz, .5
          endin

          instr     90                ; READS THE MIDI CONTROLLERS
kstatus, kchan, kdata1, kdata2 midiin
gknewcc   =         (kstatus == 176 ? 1 : 0)
gkcc      =         kdata1
gkccval   =         kdata2
kvolume   Control   "volume", 2
gkvolume  =         kvolume
kmat      Control   "mat", 4
gkmat     =         int(kmat*1+.5)
ksize     Control   "size", 5
gksize    =         0.4*7.5^ksize
kforce    Control   "force", 6
gkforce   =         kforce
kchips    Control   "chips", 8
gkchips   =         kchips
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
