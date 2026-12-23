<Cabbage>
form caption("Build generative music 1") size(742, 292), colour(20, 22, 42), pluginId("Ut8p")
label bounds(14, 12, 460, 20) text("Two loops") align("left") fontColour(255, 210, 31)
combobox bounds(552, 10, 176, 24) channel("learn") value(1) text("MIDI learn off", "Output Volume", "Garden Voices", "Garden Slow", "Garden Chance", "Garden Notes", "Garden Season changes", "Sound Soft", "Sound Bright", "Sound Mist", "Space Chorus", "Space Delay", "Space Delay time", "Space Reverb")
rslider bounds(14, 46, 88, 88) channel("volume") range(0, 1, 0.7, 1, 0.001) text("Volume") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(36, 134, 44, 22) channel("cc_volume") range(0, 127, 1, 1, 1) fontColour(255, 210, 31)
rslider bounds(118, 46, 88, 88) channel("slow") range(0, 1, 0.559, 1, 0.001) text("Slow") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(140, 134, 44, 22) channel("cc_slow") range(0, 127, 22, 1, 1) fontColour(255, 210, 31)
rslider bounds(222, 46, 88, 88) channel("soft") range(0, 1, 0.7, 1, 0.001) text("Soft") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(244, 134, 44, 22) channel("cc_soft") range(0, 127, 26, 1, 1) fontColour(255, 210, 31)
rslider bounds(326, 46, 88, 88) channel("bright") range(0, 1, 0.3, 1, 0.001) text("Bright") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(348, 134, 44, 22) channel("cc_bright") range(0, 127, 27, 1, 1) fontColour(255, 210, 31)
keyboard bounds(14, 184, 714, 96)
</Cabbage>
<CsoundSynthesizer>
<CsOptions>
-n -d -+rtmidi=NULL -M0
</CsOptions>
<CsInstruments>
; generative-1.csd: Two loops
; Step 1 of 3: Build generative music. Classic style.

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
islow     chnget    "slow"
gkslow    init      0.3*20^islow
isoft     chnget    "soft"
gksoft    init      isoft
ibright   chnget    "bright"
gkbright  init      ibright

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

; ONE NOTE OF THE GARDEN. P4 LEVEL, P5 KEY, P6 PLACE
          instr     10
ifr       =         cpsmidinn(p5)
iatt      =         .005+i(gksoft)^2*1.2
aenv      linseg    0, iatt, 1, p3*.3, .5, p3*.7-iatt, 0
amd       poscil    ifr*2*(.1+gkbright*2.2)*aenv, ifr*2
a1        poscil    aenv, ifr+amd
a2        poscil    aenv*.5, ifr*1.003
aout      =         (a1+a2)*.5*p4
gaL       =         gaL+aout*sqrt(1-p6)
gaR       =         gaR+aout*sqrt(p6)
          endin

          instr     1                 ; ONE NOTE OF THE KEYBOARD
icps      cpsmidi
iamp      ampmidi   .4
kbend     pchbend                     ; FROM -1 TO 1
kcps      =         icps*semitone(kbend*2) ; TWO SEMITONES UP OR DOWN
iroot     =         int(12*(octcps(icps)-8)+60.5)
k1        metro     1/(4.7*gkslow)
k2        metro     1/(5.9*gkslow), .6
          if        k1 == 1 then
          event     "i", 10, 0, 4, iamp, iroot+12, .3
          endif
          if        k2 == 1 then
          event     "i", 10, 0, 4, iamp, iroot+7, .7
          endif
          endin

          instr     90                ; READS THE MIDI CONTROLLERS
kstatus, kchan, kdata1, kdata2 midiin
gknewcc   =         (kstatus == 176 ? 1 : 0)
gkcc      =         kdata1
gkccval   =         kdata2
kvolume   Control   "volume", 2
gkvolume  =         kvolume
kslow     Control   "slow", 4
gkslow    =         0.3*20^kslow
ksoft     Control   "soft", 8
gksoft    =         ksoft
kbright   Control   "bright", 9
gkbright  =         kbright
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
