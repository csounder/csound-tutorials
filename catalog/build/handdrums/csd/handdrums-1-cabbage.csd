<Cabbage>
form caption("Build a hand drum ensemble 1") size(742, 292), colour(20, 22, 42), pluginId("On8g")
label bounds(14, 12, 460, 20) text("Three strokes on one drum") align("left") fontColour(255, 210, 31)
combobox bounds(552, 10, 176, 24) channel("learn") value(1) text("MIDI learn off", "Output Volume", "Players Ensemble", "Players Tempo", "Players Rhythm", "Parts Bell", "Parts High drum", "Parts Low drum", "Parts Master drum", "Skin Tune", "Skin Ring", "Skin Hard hand", "Players Human", "Place Village")
rslider bounds(14, 46, 88, 88) channel("volume") range(0, 1, 0.7, 1, 0.001) text("Volume") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(36, 134, 44, 22) channel("cc_volume") range(0, 127, 1, 1, 1) fontColour(255, 210, 31)
rslider bounds(118, 46, 88, 88) channel("tune") range(0, 1, 0.5, 1, 0.001) text("Tune") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(140, 134, 44, 22) channel("cc_tune") range(0, 127, 28, 1, 1) fontColour(255, 210, 31)
rslider bounds(222, 46, 88, 88) channel("ringd") range(0, 1, 0.504, 1, 0.001) text("Ring") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(244, 134, 44, 22) channel("cc_ringd") range(0, 127, 14, 1, 1) fontColour(255, 210, 31)
rslider bounds(326, 46, 88, 88) channel("hand") range(0, 1, 0.5, 1, 0.001) text("Hard hand") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(348, 134, 44, 22) channel("cc_hand") range(0, 127, 15, 1, 1) fontColour(255, 210, 31)
keyboard bounds(14, 184, 714, 96)
</Cabbage>
<CsoundSynthesizer>
<CsOptions>
-n -d -+rtmidi=NULL -M0
</CsOptions>
<CsInstruments>
; handdrums-1.csd: Three strokes on one drum
; Step 1 of 3: Build a hand drum ensemble. Classic style.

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
itune     chnget    "tune"
gktune    init      -7+itune*14
iringd    chnget    "ringd"
gkringd   init      0.08*18.75^iringd
ihand     chnget    "hand"
gkhand    init      ihand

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

; ONE STROKE. P4 LEVEL, P5 PITCH, P6 STROKE (0 BASS, 1 TONE, 2 SLAP), P7 PLACE
          instr     10
ifr       =         p5*semitone(i(gktune))
ihd       =         i(gkhand)
icon      =         (p6 == 0 ? .007 : (p6 == 1 ? .0035 : .0008))*(1.4-ihd)
ahit      linseg    0, icon*.5, 1, icon*.5, 0, 1, 0
anoi      rand      1, 2
aex       =         ahit*.0012/icon+ahit*anoi*(p6 == 2 ? .5 : .06)
idec      =         i(gkringd)*(p6 == 0 ? 1.3 : (p6 == 1 ? 1 : .35))
kbend     expon     1.12, .05, 1      ; A HARD STROKE STRETCHES THE SKIN
kbend     =         (kbend < 1.001 ? 1 : kbend)
kf0       =         ifr*(p6 == 0 ? .5 : 1)*kbend
a0        mode      aex, kf0, ifr*idec*.8 ; THE AIR IN THE BODY AND THE LOWEST MODE
a1        mode      aex, kf0*1.594, ifr*idec*1.1
a2        mode      aex, kf0*2.136, ifr*idec*1.1
a3        mode      aex, kf0*2.653, ifr*idec
a4        mode      aex, kf0*3.6, ifr*idec*1.4
ig1       =         (p6 == 0 ? 7 : (p6 == 1 ? 1 : .25))
ig2       =         (p6 == 0 ? .1 : (p6 == 1 ? .55 : .9))
aout      =         (a0*ig1+(a1+a2+a3*.8+a4*.6)*ig2)*ifr/sr*14
aslap     butterbp  ahit*anoi, 3200, 2600
aout      =         aout+aslap*(p6 == 2 ? .7 : .05)
aout      dcblock2  aout
aend      linseg    1, p3-.03, 1, .03, 0
aout      =         aout*p4*aend
gaL       =         gaL+aout*sqrt(1-p7)
gaR       =         gaR+aout*sqrt(p7)
          endin

          instr     1                 ; ONE NOTE OF THE KEYBOARD
icps      cpsmidi
iamp      ampmidi   .8
kbend     pchbend                     ; FROM -1 TO 1
kcps      =         icps*semitone(kbend*2) ; TWO SEMITONES UP OR DOWN
inote     =         int(12*(octcps(icps)-8)+60.5)
ikey      =         inote%12
istr      =         (ikey < 4 ? 0 : (ikey < 8 ? 1 : 2)) ; C TO D# BASS, E TO G TONE, G# TO B SLAP
          event_i   "i", 10, 0, .9, iamp, 195*powoftwo(int(inote/12)-5), istr, .5
          endin

          instr     90                ; READS THE MIDI CONTROLLERS
kstatus, kchan, kdata1, kdata2 midiin
gknewcc   =         (kstatus == 176 ? 1 : 0)
gkcc      =         kdata1
gkccval   =         kdata2
kvolume   Control   "volume", 2
gkvolume  =         kvolume
ktune     Control   "tune", 10
gktune    =         -7+ktune*14
kringd    Control   "ringd", 11
gkringd   =         0.08*18.75^kringd
khand     Control   "hand", 12
gkhand    =         khand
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
