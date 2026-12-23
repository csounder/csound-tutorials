<Cabbage>
form caption("Build a sampler 2") size(742, 292), colour(20, 22, 42), pluginId("Qpnd")
label bounds(14, 12, 460, 20) text("Choose the sample, the start and the direction") align("left") fontColour(255, 210, 31)
combobox bounds(552, 10, 176, 24) channel("learn") value(1) text("MIDI learn off", "Output Volume", "Sample Sample", "Sample Start", "Sample Direction", "Loop Loop", "Loop Loop start", "Loop Loop length", "Loop Crossfade", "Time Speed", "Time Window", "Time Time", "Envelope Attack", "Envelope Release", "Tone Cutoff", "Tone Touch", "Old machine Bits", "Old machine Rate", "Space Chorus", "Space Delay", "Space Delay time", "Space Reverb")
rslider bounds(14, 46, 88, 88) channel("volume") range(0, 1, 0.7, 1, 0.001) text("Volume") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(36, 134, 44, 22) channel("cc_volume") range(0, 127, 1, 1, 1) fontColour(255, 210, 31)
rslider bounds(118, 46, 88, 88) channel("smp") range(0, 1, 0, 1, 0.001) text("Sample") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(140, 134, 44, 22) channel("cc_smp") range(0, 127, 21, 1, 1) fontColour(255, 210, 31)
rslider bounds(222, 46, 88, 88) channel("start") range(0, 1, 0, 1, 0.001) text("Start") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(244, 134, 44, 22) channel("cc_start") range(0, 127, 22, 1, 1) fontColour(255, 210, 31)
rslider bounds(326, 46, 88, 88) channel("rev") range(0, 1, 0, 1, 0.001) text("Direction") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(348, 134, 44, 22) channel("cc_rev") range(0, 127, 23, 1, 1) fontColour(255, 210, 31)
keyboard bounds(14, 184, 714, 96)
</Cabbage>
<CsoundSynthesizer>
<CsOptions>
-n -d -+rtmidi=NULL -M0
</CsOptions>
<CsInstruments>
; sampler-2.csd: Choose the sample, the start and the direction
; Step 2 of 6: Build a sampler. Classic style.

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
ismp      chnget    "smp"
gksmp     init      int(ismp*3+.5)
istart    chnget    "start"
gkstart   init      istart*0.9
irev      chnget    "rev"
gkrev     init      int(irev*1+.5)

; THE FUNCTION TABLES
gisam     ftgen     1, 0, 4, -2, 2, 3, 4, 5 ; THE NUMBERS OF THE SAMPLES
gimar     ftgen     2, 0, 0, 1, "marimba.aif", 0, 0, 0
gibas     ftgen     3, 0, 0, 1, "pluckbas.aif", 0, 0, 0
giflu     ftgen     4, 0, 0, 1, "stoneflute.aif", 0, 0, 0
gisan     ftgen     5, 0, 0, 1, "santur1.aiff", 0, 0, 0
gibase    ftgen     6, 0, 4, -2, 264, 65, 455, 221.6 ; THE PITCH OF EACH SAMPLE, IN HZ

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

; READS A SAMPLE ONCE, FROM ANY PLACE, IN BOTH DIRECTIONS
          opcode    Play, a, kii
kratio, ifn, istart xin
ilen      =         ftlen(ifn)
idir      =         1-2*i(gkrev)
iphs      =         (idir > 0 ? istart : 1-istart)
aphs      phasor    kratio*idir*ftsr(ifn)/ilen, iphs
kt        line      0, 1, 1
kleft     =         (kt*kratio*ftsr(ifn)/ilen < 1-istart ? 1 : 0) ; STOP AT THE END
kleft     port      kleft, .004, 1
aout      table3    aphs*ilen, ifn
aout      =         aout*kleft
          xout      aout
          endop

          instr     1                 ; ONE NOTE OF THE KEYBOARD
icps      cpsmidi
iamp      ampmidi   .5
kbend     pchbend                     ; FROM -1 TO 1
kcps      =         icps*semitone(kbend*2) ; TWO SEMITONES UP OR DOWN
ism       =         i(gksmp)
ifn       table     ism, 1
ibase     table     ism, 6
asig      Play      kcps/ibase, ifn, i(gkstart)
kenv      madsr     .001, .1, 1, .3
gaL       =         gaL+asig*kenv*iamp
gaR       =         gaR+asig*kenv*iamp
          endin

          instr     90                ; READS THE MIDI CONTROLLERS
kstatus, kchan, kdata1, kdata2 midiin
gknewcc   =         (kstatus == 176 ? 1 : 0)
gkcc      =         kdata1
gkccval   =         kdata2
kvolume   Control   "volume", 2
gkvolume  =         kvolume
ksmp      Control   "smp", 3
gksmp     =         int(ksmp*3+.5)
kstart    Control   "start", 4
gkstart   =         kstart*0.9
krev      Control   "rev", 5
gkrev     =         int(krev*1+.5)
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
