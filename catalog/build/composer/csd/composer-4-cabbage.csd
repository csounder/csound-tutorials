<Cabbage>
form caption("Build an algorithmic composer 4") size(742, 528), colour(20, 22, 42), pluginId("Lttt")
label bounds(14, 12, 460, 20) text("Two voices in a room") align("left") fontColour(255, 210, 31)
combobox bounds(552, 10, 176, 24) channel("learn") value(1) text("MIDI learn off", "Output Volume", "Time Tempo", "Rules Scale", "Rules Range", "Rules Leaps", "Rules Rests", "Rules Rhythm", "Form Memory", "Form Changes", "Form Second voice", "Sound Instrument", "Space Chorus", "Space Delay", "Space Delay time", "Space Reverb")
rslider bounds(14, 46, 88, 88) channel("volume") range(0, 1, 0.7, 1, 0.001) text("Volume") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(36, 134, 44, 22) channel("cc_volume") range(0, 127, 1, 1, 1) fontColour(255, 210, 31)
rslider bounds(118, 46, 88, 88) channel("bpm") range(0, 1, 0.35, 1, 0.001) text("Tempo") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(140, 134, 44, 22) channel("cc_bpm") range(0, 127, 21, 1, 1) fontColour(255, 210, 31)
rslider bounds(222, 46, 88, 88) channel("scale") range(0, 1, 0.25, 1, 0.001) text("Scale") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(244, 134, 44, 22) channel("cc_scale") range(0, 127, 22, 1, 1) fontColour(255, 210, 31)
rslider bounds(326, 46, 88, 88) channel("range") range(0, 1, 0.389, 1, 0.001) text("Range") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(348, 134, 44, 22) channel("cc_range") range(0, 127, 23, 1, 1) fontColour(255, 210, 31)
rslider bounds(430, 46, 88, 88) channel("leap") range(0, 1, 0.25, 1, 0.001) text("Leaps") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(452, 134, 44, 22) channel("cc_leap") range(0, 127, 24, 1, 1) fontColour(255, 210, 31)
rslider bounds(534, 46, 88, 88) channel("rest") range(0, 1, 0.2, 1, 0.001) text("Rests") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(556, 134, 44, 22) channel("cc_rest") range(0, 127, 25, 1, 1) fontColour(255, 210, 31)
rslider bounds(638, 46, 88, 88) channel("rhythm") range(0, 1, 0.4, 1, 0.001) text("Rhythm") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(660, 134, 44, 22) channel("cc_rhythm") range(0, 127, 26, 1, 1) fontColour(255, 210, 31)
rslider bounds(14, 164, 88, 88) channel("memory") range(0, 1, 0.7, 1, 0.001) text("Memory") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(36, 252, 44, 22) channel("cc_memory") range(0, 127, 27, 1, 1) fontColour(255, 210, 31)
rslider bounds(118, 164, 88, 88) channel("trick") range(0, 1, 1, 1, 0.001) text("Changes") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(140, 252, 44, 22) channel("cc_trick") range(0, 127, 28, 1, 1) fontColour(255, 210, 31)
rslider bounds(222, 164, 88, 88) channel("bass") range(0, 1, 0.6, 1, 0.001) text("Second voice") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(244, 252, 44, 22) channel("cc_bass") range(0, 127, 14, 1, 1) fontColour(255, 210, 31)
rslider bounds(326, 164, 88, 88) channel("inst") range(0, 1, 0, 1, 0.001) text("Instrument") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(348, 252, 44, 22) channel("cc_inst") range(0, 127, 15, 1, 1) fontColour(255, 210, 31)
rslider bounds(430, 164, 88, 88) channel("cho") range(0, 1, 0.3, 1, 0.001) text("Chorus") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(452, 252, 44, 22) channel("cc_cho") range(0, 127, 16, 1, 1) fontColour(255, 210, 31)
rslider bounds(534, 164, 88, 88) channel("del") range(0, 1, 0.15, 1, 0.001) text("Delay") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(556, 252, 44, 22) channel("cc_del") range(0, 127, 17, 1, 1) fontColour(255, 210, 31)
rslider bounds(638, 164, 88, 88) channel("dtime") range(0, 1, 0.368, 1, 0.001) text("Delay time") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(660, 252, 44, 22) channel("cc_dtime") range(0, 127, 18, 1, 1) fontColour(255, 210, 31)
rslider bounds(14, 282, 88, 88) channel("rev") range(0, 1, 0.25, 1, 0.001) text("Reverb") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(36, 370, 44, 22) channel("cc_rev") range(0, 127, 19, 1, 1) fontColour(255, 210, 31)
keyboard bounds(14, 420, 714, 96)
</Cabbage>
<CsoundSynthesizer>
<CsOptions>
-n -d -+rtmidi=NULL -M0
</CsOptions>
<CsInstruments>
; composer-4.csd: Two voices in a room
; Step 4 of 4: Build an algorithmic composer. Classic style.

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
ibpm      chnget    "bpm"
gkbpm     init      40+ibpm*160
iscale    chnget    "scale"
gkscale   init      int(iscale*4+.5)
irange    chnget    "range"
gkrange   init      3+irange*18
ileap     chnget    "leap"
gkleap    init      ileap
irest     chnget    "rest"
gkrest    init      irest
irhythm   chnget    "rhythm"
gkrhythm  init      irhythm
imemory   chnget    "memory"
gkmemory  init      imemory
itrick    chnget    "trick"
gktrick   init      int(itrick*3+.5)
ibass     chnget    "bass"
gkbass    init      ibass
iinst     chnget    "inst"
gkinst    init      int(iinst*3+.5)
icho      chnget    "cho"
gkcho     init      icho
idel      chnget    "del"
gkdel     init      idel
idtime    chnget    "dtime"
gkdtime   init      30+idtime*870
irev      chnget    "rev"
gkrev     init      irev

; THE FUNCTION TABLES
gisca     ftgen     20, 0, 128, -2, \
          0, 2, 4, 5, 7, 9, 11, 0, 7, 0, 0, 0, 0, 0, 0, 0, \
          0, 2, 3, 5, 7, 8, 10, 0, 7, 0, 0, 0, 0, 0, 0, 0, \
          0, 2, 4, 7, 9, 0, 0, 0, 5, 0, 0, 0, 0, 0, 0, 0, \
          0, 2, 4, 6, 8, 10, 0, 0, 6, 0, 0, 0, 0, 0, 0, 0, \
          0, 1, 2, 3, 4, 5, 6, 7, 8, 8, 9, 10, 11, 0, 0, 0 ; THE NOTES, AND HOW MANY THERE ARE
gimem1    ftgen     30, 0, 16, -2, 0  ; THE MEMORY: PITCHES, LENGTHS, RESTS
gimem2    ftgen     31, 0, 16, -2, .5
gimem3    ftgen     32, 0, 16, -2, 1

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

; ONE NOTE. P4 LEVEL, P5 NUMBER OF THE KEY, P6 PLACE
          instr     10
ifr       =         cpsmidinn(p5)
iin       =         i(gkinst)
          if        iin == 0 then     ; PIANO: A SOFT HAMMER ON TWO SINES AND THEIR HARMONICS
aenv      expon     1, 1.2+200/ifr*2, .01
a1        poscil    aenv, ifr
a2        poscil    aenv*aenv*.5, ifr*2.002
a3        poscil    aenv*aenv*aenv*.3, ifr*3.006
a4        poscil    aenv*aenv*aenv*.15, ifr*5.02
aout      =         (a1+a2+a3+a4)*.6
          elseif    iin == 1 then     ; FLUTE
aenv      linseg    0, .06, 1, p3-.16, .8, .1, 0
kvib      linseg    0, .3, 0, .4, 1, 1, 1
kvib      poscil    kvib*.006, 5
a1        poscil    aenv, ifr*(1+kvib)
a2        poscil    aenv*.25, ifr*2*(1+kvib)
anoi      rand      aenv*.3, 2
abr       reson     anoi, ifr*2, 200, 1
aout      =         (a1+a2+abr*.4)*.55
          elseif    iin == 2 then     ; PLUCK
aout      pluck     .8, ifr, ifr, 0, 1
          else                        ; GLASS
aenv      expon     1, 2.5, .005
a1        poscil    aenv, ifr
a2        poscil    aenv*aenv*.4, ifr*2.76
a3        poscil    aenv*aenv*aenv*.2, ifr*5.4
aout      =         (a1+a2+a3)*.6
          endif
aend      linseg    1, p3-.03, 1, .03, 0
aout      =         aout*aend*p4
gaL       =         gaL+aout*sqrt(1-p6)
gaR       =         gaR+aout*sqrt(p6)
          endin

; THE NOTE OF THE SCALE WITH THIS NUMBER, IN ANY OCTAVE
          opcode    Degree, k, k
kdeg      xin
knum      table     gkscale*16+8, 20
kdg       =         kdeg+knum*20
koct      =         int(kdg/knum)-20
kin       =         kdg%knum
kst       table     gkscale*16+kin, 20
knote     =         koct*12+kst
          xout      knote
          endop

; A PHRASE OF 16 NOTES THAT CAN COME BACK
          opcode    Memory, kkk, kk
kpos, kfresh xin
kdeg      init      3
          if        kfresh == 1 then  ; INVENT A NEW NOTE AND WRITE IT DOWN
kd1       random    0, 1
kd2       random    0, 1
kd3       random    0, 1
kd4       random    0, 1
kd5       random    0, 1
kstp      =         (kd1 < gkleap ? 2+int(kd2*4) : 1)
kdir      =         (kd3 < .5+(gkrange*.45-kdeg)/gkrange ? 1 : -1)
kdeg      limit     kdeg+kstp*kdir, 0, gkrange
klen      =         (kd4 > gkrhythm ? .5 : (kd2 < .4 ? .25 : (kd2 < .75 ? 1 : 1.5)))
          tablew    int(kdeg), kpos, 30
          tablew    klen, kpos, 31
          tablew    (kd5 > gkrest ? 1 : 0), kpos, 32
          endif
kout      table     kpos, 30
kol       table     kpos, 31
kon       table     kpos, 32
          xout      kout, kol, kon
          endop

; CHORUS, STEREO DELAY AND REVERB FOR THE WHOLE INSTRUMENT
          opcode    Space, aa, aakkkk
aL, aR, kcho, kdel, kms, krev xin
alfo      poscil    2.5, .4
alfo2     poscil    2.5, .53
ac1       vdelay3   aL, 14+alfo, 50
ac2       vdelay3   aR, 17+alfo2, 50
aL        =         aL+ac2*kcho       ; THE CHORUS CROSSES THE SIDES
aR        =         aR+ac1*kcho
adL       init      0
adR       init      0
ams       interp    kms
abL       delayr    1.1
atL       deltap3   ams/1000
          delayw    aL+adR*.45
abR       delayr    1.1
atR       deltap3   ams/1000
          delayw    aR+adL*.45
adL       tone      atL, 4500
adR       tone      atR, 4500
aL        =         aL+adL*kdel
aR        =         aR+adR*kdel
arL, arR  reverbsc  aL, aR, .85, 8000
aL        =         aL+arL*krev
aR        =         aR+arR*krev
          xout      aL, aR
          endop

          instr     1                 ; ONE NOTE OF THE KEYBOARD
icps      cpsmidi
iamp      ampmidi   .5
kbend     pchbend                     ; FROM -1 TO 1
kcps      =         icps*semitone(kbend*2) ; TWO SEMITONES UP OR DOWN
iroot     =         int(12*(octcps(icps)-8)+60.5)
kpos      init      0
kfresh    init      1
kway      init      0
kshift    init      0
kphr      init      0
kwait     init      0
kwait     =         kwait-ksmps/sr*gkbpm/60
          if        kwait <= 0 then
krd       =         (kway == 1 ? 7-kpos : kpos)
kd, klen, kon Memory krd, kfresh
kdg       =         (kway == 2 ? gkrange-kd : kd)+kshift
          if        kpos == 7 then    ; THE END OF A PHRASE: GO TO THE ROOT OR THE FIFTH, AND BREATHE
kdg       =         (kphr%2 == 1 ? 0 : 4)
klen      =         2
kon       =         1
          endif
kn        Degree    int(kdg)
kv        random    .65, 1
          if        kon == 1 then
          event     "i", 10, 0, klen*60/gkbpm*1.6+.15, iamp*kv, iroot+kn, .42
          endif
          if        kpos%4 == 0 && gkbass > .02 then ; THE SECOND VOICE MOVES AGAINST THE FIRST
kbd       =         (kphr%2 == 1 && kpos == 4 ? 4 : (kpos == 0 ? 0 : 3))-7
kbn       Degree    kbd+kshift
          event     "i", 10, 0, 180/gkbpm, iamp*gkbass*.8, iroot+kbn, .6
kbn       Degree    kbd+kshift+4
          event     "i", 10, 30/gkbpm, 150/gkbpm, iamp*gkbass*.5, iroot+kbn, .7
          endif
kwait     =         kwait+klen
kpos      =         kpos+1
          if        kpos > 7 then     ; WHAT COMES NEXT?
kpos      =         0
kphr      =         kphr+1
kr1       random    0, 1
kr2       random    0, 1
kr3       random    0, 1
kfresh    =         (kr1 < gkmemory ? 0 : 1)
kway      =         (gktrick == 3 ? (kr2 < .5 ? 0 : (kr2 < .75 ? 1 : 2)) : gktrick)
kway      =         (kfresh == 1 ? 0 : kway)
kshift    =         (kfresh == 1 ? 0 : int(kr3*4)-1) ; HIGHER OR LOWER
          endif
          endif
          endin

          instr     90                ; READS THE MIDI CONTROLLERS
kstatus, kchan, kdata1, kdata2 midiin
gknewcc   =         (kstatus == 176 ? 1 : 0)
gkcc      =         kdata1
gkccval   =         kdata2
kvolume   Control   "volume", 2
gkvolume  =         kvolume
kbpm      Control   "bpm", 3
gkbpm     =         40+kbpm*160
kscale    Control   "scale", 4
gkscale   =         int(kscale*4+.5)
krange    Control   "range", 5
gkrange   =         3+krange*18
kleap     Control   "leap", 6
gkleap    =         kleap
krest     Control   "rest", 7
gkrest    =         krest
krhythm   Control   "rhythm", 8
gkrhythm  =         krhythm
kmemory   Control   "memory", 9
gkmemory  =         kmemory
ktrick    Control   "trick", 10
gktrick   =         int(ktrick*3+.5)
kbass     Control   "bass", 11
gkbass    =         kbass
kinst     Control   "inst", 12
gkinst    =         int(kinst*3+.5)
kcho      Control   "cho", 13
gkcho     =         kcho
kdel      Control   "del", 14
gkdel     =         kdel
kdtime    Control   "dtime", 15
gkdtime   =         30+kdtime*870
krev      Control   "rev", 16
gkrev     =         krev
          endin

          instr     95                ; THE OUTPUT FOR ALL NOTES TOGETHER
aL        =         gaL*gkvolume*gkvolume*2
aR        =         gaR*gkvolume*gkvolume*2
aL, aR    Space     aL, aR, gkcho, gkdel, gkdtime, gkrev
          outs      tanh(aL), tanh(aR) ; TANH KEEPS A FULL CHORD FROM CLIPPING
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
