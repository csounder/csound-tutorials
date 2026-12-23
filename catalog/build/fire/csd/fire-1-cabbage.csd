<Cabbage>
form caption("Build fire, crackle and popcorn 1") size(742, 292), colour(20, 22, 42), pluginId("Lk70")
label bounds(14, 12, 460, 20) text("Cracks") align("left") fontColour(255, 210, 31)
combobox bounds(552, 10, 176, 24) channel("learn") value(1) text("MIDI learn off", "Output Volume", "Fire Kind", "Fire Size", "Fire Crackle", "Fire Big snaps", "Fire Flames", "Fire Hiss", "Popcorn Pan", "Popcorn Cooking time", "Place Distance", "Place Reverb")
rslider bounds(14, 46, 88, 88) channel("volume") range(0, 1, 0.7, 1, 0.001) text("Volume") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(36, 134, 44, 22) channel("cc_volume") range(0, 127, 1, 1, 1) fontColour(255, 210, 31)
rslider bounds(118, 46, 88, 88) channel("crackle") range(0, 1, 0.595, 1, 0.001) text("Crackle") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(140, 134, 44, 22) channel("cc_crackle") range(0, 127, 23, 1, 1) fontColour(255, 210, 31)
keyboard bounds(14, 184, 714, 96)
</Cabbage>
<CsoundSynthesizer>
<CsOptions>
-n -d -+rtmidi=NULL -M0
</CsOptions>
<CsInstruments>
; fire-1.csd: Cracks
; Step 1 of 3: Build fire, crackle and popcorn. Classic style.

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
icrackle  chnget    "crackle"
gkcrackle init      0.3*200^icrackle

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

; ONE CRACK. P4 LEVEL, P5 PITCH, P6 PLACE
          instr     10
acl       linseg    0, .0002, 1, .0012, 0, 1, 0
anoi      rand      1, 2
aen       expon     1, p3, .001
aex       =         acl+anoi*aen*.35
a1        reson     aex, p5, p5*.25, 1
a2        reson     aex, p5*2.3, p5*.6, 1
aout      =         (aex*.5+a1*5+a2*3)*p4
gaL       =         gaL+aout*sqrt(1-p6)
gaR       =         gaR+aout*sqrt(p6)
          endin

          instr     1                 ; ONE NOTE OF THE KEYBOARD
icps      cpsmidi
iamp      ampmidi   .7
kbend     pchbend                     ; FROM -1 TO 1
kcps      =         icps*semitone(kbend*2) ; TWO SEMITONES UP OR DOWN
kwait     init      0
kwait     =         kwait-ksmps/sr
          if        kwait <= 0 then
ku        random    .001, 1
kv        random    0, 1
kf        random    900, 5200
kp        random    .1, .9
          event     "i", 10, 0, .03, iamp*(.12+kv^5), kf*kcps/261.626, kp
kb        random    0, 1
kwait     =         -log(ku)/gkcrackle*(kb < .35 ? .08 : 1.3)
          endif
          endin

          instr     90                ; READS THE MIDI CONTROLLERS
kstatus, kchan, kdata1, kdata2 midiin
gknewcc   =         (kstatus == 176 ? 1 : 0)
gkcc      =         kdata1
gkccval   =         kdata2
kvolume   Control   "volume", 2
gkvolume  =         kvolume
kcrackle  Control   "crackle", 5
gkcrackle =         0.3*200^kcrackle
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
