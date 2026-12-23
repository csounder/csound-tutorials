<Cabbage>
form caption("Build explosions and bombs 1") size(742, 292), colour(20, 22, 42), pluginId("Hxsb")
label bounds(14, 12, 460, 20) text("The blast") align("left") fontColour(255, 210, 31)
combobox bounds(552, 10, 176, 24) channel("learn") value(1) text("MIDI learn off", "Output Volume", "Blast Size", "Blast Deep", "Blast Fire", "Blast Breath before", "After Stones", "After Your ears ring", "Before Bomb falls", "Place Distance", "Place Rolls")
rslider bounds(14, 46, 88, 88) channel("volume") range(0, 1, 0.7, 1, 0.001) text("Volume") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(36, 134, 44, 22) channel("cc_volume") range(0, 127, 1, 1, 1) fontColour(255, 210, 31)
rslider bounds(118, 46, 88, 88) channel("size") range(0, 1, 0.5, 1, 0.001) text("Size") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(140, 134, 44, 22) channel("cc_size") range(0, 127, 21, 1, 1) fontColour(255, 210, 31)
rslider bounds(222, 46, 88, 88) channel("sub") range(0, 1, 0.7, 1, 0.001) text("Deep") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(244, 134, 44, 22) channel("cc_sub") range(0, 127, 22, 1, 1) fontColour(255, 210, 31)
keyboard bounds(14, 184, 714, 96)
</Cabbage>
<CsoundSynthesizer>
<CsOptions>
-n -d -+rtmidi=NULL -M0
</CsOptions>
<CsInstruments>
; explosions-1.csd: The blast
; Step 1 of 3: Build explosions and bombs. Classic style.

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
gksize    init      0.2*25^isize
isub      chnget    "sub"
gksub     init      isub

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

; THE BLAST. P4 LEVEL, P5 SIZE
          instr     10
ilen      =         1.1*p5^.7
anoi      rand      1, 2
ano2      rand      1, 2
ahit      linseg    0, .001, 1, .02*p5^.5, .35, .1, .3, 1, .3
aenv      expon     1, ilen, .002
kcf       expseg    9000, .06, 2200/p5^.3, ilen, 90
a1        butterlp  anoi, kcf
a2        butterlp  ano2, kcf
kfs       expon     95/p5^.35, ilen*.8, 20
asub      poscil    1, kfs
aeS       expon     1, ilen*1.1, .002
afr       =         0
aL        =         tanh((a1*ahit*3.4*aenv+asub*aeS*gksub*1.5+afr)*1.6)*p4
aR        =         tanh((a2*ahit*3.4*aenv+asub*aeS*gksub*1.5+afr)*1.6)*p4
aend      linseg    1, p3-.05, 1, .05, 0
gaL       =         gaL+aL*aend
gaR       =         gaR+aR*aend
          endin

          instr     1                 ; ONE NOTE OF THE KEYBOARD
icps      cpsmidi
iamp      ampmidi   .9
kbend     pchbend                     ; FROM -1 TO 1
kcps      =         icps*semitone(kbend*2) ; TWO SEMITONES UP OR DOWN
          event_i   "i", 10, 0, 1.4*i(gksize)^.7, iamp, i(gksize)*261.626/icps
          endin

          instr     90                ; READS THE MIDI CONTROLLERS
kstatus, kchan, kdata1, kdata2 midiin
gknewcc   =         (kstatus == 176 ? 1 : 0)
gkcc      =         kdata1
gkccval   =         kdata2
kvolume   Control   "volume", 2
gkvolume  =         kvolume
ksize     Control   "size", 3
gksize    =         0.2*25^ksize
ksub      Control   "sub", 4
gksub     =         ksub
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
