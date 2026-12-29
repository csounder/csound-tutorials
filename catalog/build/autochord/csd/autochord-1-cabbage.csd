<Cabbage>
form caption("Build an AutoChord 1") size(742, 292), colour(20, 22, 42), pluginId("Q2v8")
label bounds(14, 12, 460, 20) text("One voice below, in the key") align("left") fontColour(255, 210, 31)
combobox bounds(552, 10, 176, 24) channel("learn") value(1) text("MIDI learn off", "Output Volume", "Key Key", "Key Mode", "Key Steps below", "Voices Voicing", "Voices Bass", "Choice New chord", "Choice Color", "Choice You play", "Outward How far out", "Sound Players", "Sound Strum", "Space Chorus", "Space Delay", "Space Delay time", "Space Reverb")
rslider bounds(14, 46, 88, 88) channel("volume") range(0, 1, 0.7, 1, 0.001) text("Volume") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(36, 134, 44, 22) channel("cc_volume") range(0, 127, 7, 1, 1) fontColour(255, 210, 31)
rslider bounds(118, 46, 88, 88) channel("home") range(0, 1, 0, 1, 0.001) text("Key") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(140, 134, 44, 22) channel("cc_home") range(0, 127, 21, 1, 1) fontColour(255, 210, 31)
rslider bounds(222, 46, 88, 88) channel("mode") range(0, 1, 0, 1, 0.001) text("Mode") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(244, 134, 44, 22) channel("cc_mode") range(0, 127, 22, 1, 1) fontColour(255, 210, 31)
rslider bounds(326, 46, 88, 88) channel("dist") range(0, 1, 0.2, 1, 0.001) text("Steps below") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(348, 134, 44, 22) channel("cc_dist") range(0, 127, 23, 1, 1) fontColour(255, 210, 31)
keyboard bounds(14, 184, 714, 96)
</Cabbage>
<CsoundSynthesizer>
<CsOptions>
-n -d -+rtmidi=NULL -M0
</CsOptions>
<CsInstruments>
; autochord-1.csd: One voice below, in the key
; Step 1 of 9: Build an AutoChord. Classic style.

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
ihome     chnget    "home"
gkhome    init      int(ihome*11+.5)
imode     chnget    "mode"
gkmode    init      int(imode*7+.5)
idist     chnget    "dist"
gkdist    init      1+idist*5

; THE FUNCTION TABLES
gimode    ftgen     20, 0, 64, -2, \
          0, 2, 4, 5, 7, 9, 11, 0, 0, 2, 3, 5, 7, 8, 10, 0, \
          0, 2, 3, 5, 7, 9, 10, 0, 0, 1, 3, 5, 7, 8, 10, 0, \
          0, 2, 4, 6, 7, 9, 11, 0, 0, 2, 4, 5, 7, 9, 10, 0, \
          0, 2, 3, 5, 7, 8, 11, 0, 0, 2, 3, 5, 7, 9, 11, 0 ; EIGHT MODES, IN HALF STEPS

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

; FROM A KEY OF THE PIANO TO A STEP OF OUR KEY. A STRANGER BECOMES THE STEP BELOW
          opcode    ToStep, i, i
inote     xin
irel      =         inote-i(gkhome)
ioct      =         int(irel/12)
ipc       =         irel%12
istep     =         0
ix        =         1
          while     ix < 7 do
itone     table     i(gkmode)*8+ix, 20
istep     =         (itone <= ipc ? ix : istep)
ix        =         ix+1
          od
iout      =         ioct*7+istep
          xout      iout
          endop

; AND BACK: FROM A STEP TO A KEY OF THE PIANO
          opcode    ToKey, i, i
istep     xin
ioct      =         int(istep/7)
itone     table     i(gkmode)*8+istep%7, 20
ikey      =         i(gkhome)+ioct*12+itone
          xout      ikey
          endop

; ONE VOICE: A SMALL ELECTRIC PIANO
          opcode    Tine, a, ik
inote, kb xin
kf        =         cpsmidinn(inote)*semitone(kb*2)
kx        expseg    1, .25, .3, 2, .12, 1, .12
amod      poscil    kf*kx*.9, kf
a1        poscil    .8, kf+amod
a2        poscil    kx*.12, kf*4
aout      =         a1+a2
          xout      aout
          endop

          instr     1                 ; ONE NOTE OF THE KEYBOARD
icps      cpsmidi
iamp      ampmidi   .3
kbend     pchbend                     ; FROM -1 TO 1
kcps      =         icps*semitone(kbend*2) ; TWO SEMITONES UP OR DOWN
inote     =         int(12*(octcps(icps)-8)+60.5)
istep     ToStep    inote
ibelow    ToKey     istep-int(i(gkdist)+.5)
a1        Tine      inote, kbend
a2        Tine      ibelow, kbend
asum      =         a1+a2
aenv      madsr     .004, 1.6, .5, .25
gaL       =         gaL+asum*aenv*iamp*.6
gaR       =         gaR+asum*aenv*iamp*.6
          endin

          instr     90                ; READS THE MIDI CONTROLLERS
kstatus, kchan, kdata1, kdata2 midiin
gknewcc   =         (kstatus == 176 ? 1 : 0)
gkcc      =         kdata1
gkccval   =         kdata2
kvolume   Control   "volume", 2
gkvolume  =         kvolume
khome     Control   "home", 3
gkhome    =         int(khome*11+.5)
kmode     Control   "mode", 4
gkmode    =         int(kmode*7+.5)
kdist     Control   "dist", 5
gkdist    =         1+kdist*5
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
