<Cabbage>
form caption("Build a groove box 5") size(742, 528), colour(20, 22, 42), pluginId("Loyd")
label bounds(14, 12, 460, 20) text("Hands on") align("left") fontColour(255, 210, 31)
combobox bounds(552, 10, 176, 24) channel("learn") value(1) text("MIDI learn off", "Output Volume", "Beat Clock", "Beat Tempo", "Beat Pattern", "Beat Swing", "Beat Human", "Mix Drums", "Mix Bass", "Mix Chords", "Bass Line", "Bass Cutoff", "Bass Resonance", "Bass Envelope", "Bass Slide", "Harmony Chords", "Harmony Rhythm", "Harmony Cutoff", "Mix Pump", "Hands Filter", "Hands Echo", "Hands Mute the drums")
rslider bounds(14, 46, 88, 88) channel("volume") range(0, 1, 0.7, 1, 0.001) text("Volume") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(36, 134, 44, 22) channel("cc_volume") range(0, 127, 1, 1, 1) fontColour(255, 210, 31)
rslider bounds(118, 46, 88, 88) channel("run") range(0, 1, 1, 1, 0.001) text("Clock") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(140, 134, 44, 22) channel("cc_run") range(0, 127, 21, 1, 1) fontColour(255, 210, 31)
rslider bounds(222, 46, 88, 88) channel("bpm") range(0, 1, 0.467, 1, 0.001) text("Tempo") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(244, 134, 44, 22) channel("cc_bpm") range(0, 127, 22, 1, 1) fontColour(255, 210, 31)
rslider bounds(326, 46, 88, 88) channel("beat") range(0, 1, 0.4, 1, 0.001) text("Pattern") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(348, 134, 44, 22) channel("cc_beat") range(0, 127, 23, 1, 1) fontColour(255, 210, 31)
rslider bounds(430, 46, 88, 88) channel("swing") range(0, 1, 0.15, 1, 0.001) text("Swing") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(452, 134, 44, 22) channel("cc_swing") range(0, 127, 24, 1, 1) fontColour(255, 210, 31)
rslider bounds(534, 46, 88, 88) channel("human") range(0, 1, 0.3, 1, 0.001) text("Human") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(556, 134, 44, 22) channel("cc_human") range(0, 127, 25, 1, 1) fontColour(255, 210, 31)
rslider bounds(638, 46, 88, 88) channel("dlev") range(0, 1, 0.8, 1, 0.001) text("Drums") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(660, 134, 44, 22) channel("cc_dlev") range(0, 127, 26, 1, 1) fontColour(255, 210, 31)
rslider bounds(14, 164, 88, 88) channel("blev") range(0, 1, 0.7, 1, 0.001) text("Bass") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(36, 252, 44, 22) channel("cc_blev") range(0, 127, 27, 1, 1) fontColour(255, 210, 31)
rslider bounds(118, 164, 88, 88) channel("clev") range(0, 1, 0.5, 1, 0.001) text("Chords") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(140, 252, 44, 22) channel("cc_clev") range(0, 127, 28, 1, 1) fontColour(255, 210, 31)
rslider bounds(222, 164, 88, 88) channel("line") range(0, 1, 0.5, 1, 0.001) text("Line") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(244, 252, 44, 22) channel("cc_line") range(0, 127, 14, 1, 1) fontColour(255, 210, 31)
rslider bounds(326, 164, 88, 88) channel("bcut") range(0, 1, 0.373, 1, 0.001) text("Cutoff") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(348, 252, 44, 22) channel("cc_bcut") range(0, 127, 15, 1, 1) fontColour(255, 210, 31)
rslider bounds(430, 164, 88, 88) channel("bres") range(0, 1, 0.65, 1, 0.001) text("Resonance") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(452, 252, 44, 22) channel("cc_bres") range(0, 127, 16, 1, 1) fontColour(255, 210, 31)
rslider bounds(534, 164, 88, 88) channel("benv") range(0, 1, 0.5, 1, 0.001) text("Envelope") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(556, 252, 44, 22) channel("cc_benv") range(0, 127, 17, 1, 1) fontColour(255, 210, 31)
rslider bounds(638, 164, 88, 88) channel("bslide") range(0, 1, 0.3, 1, 0.001) text("Slide") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(660, 252, 44, 22) channel("cc_bslide") range(0, 127, 18, 1, 1) fontColour(255, 210, 31)
rslider bounds(14, 282, 88, 88) channel("prog") range(0, 1, 0.25, 1, 0.001) text("Chords") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(36, 370, 44, 22) channel("cc_prog") range(0, 127, 19, 1, 1) fontColour(255, 210, 31)
rslider bounds(118, 282, 88, 88) channel("rhy") range(0, 1, 1, 1, 0.001) text("Rhythm") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(140, 370, 44, 22) channel("cc_rhy") range(0, 127, 70, 1, 1) fontColour(255, 210, 31)
rslider bounds(222, 282, 88, 88) channel("ccut") range(0, 1, 0.617, 1, 0.001) text("Cutoff") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(244, 370, 44, 22) channel("cc_ccut") range(0, 127, 71, 1, 1) fontColour(255, 210, 31)
rslider bounds(326, 282, 88, 88) channel("duck") range(0, 1, 0, 1, 0.001) text("Pump") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(348, 370, 44, 22) channel("cc_duck") range(0, 127, 72, 1, 1) fontColour(255, 210, 31)
rslider bounds(430, 282, 88, 88) channel("filt") range(0, 1, 0.5, 1, 0.001) text("Filter") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(452, 370, 44, 22) channel("cc_filt") range(0, 127, 73, 1, 1) fontColour(255, 210, 31)
rslider bounds(534, 282, 88, 88) channel("echo") range(0, 1, 0.15, 1, 0.001) text("Echo") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(556, 370, 44, 22) channel("cc_echo") range(0, 127, 74, 1, 1) fontColour(255, 210, 31)
rslider bounds(638, 282, 88, 88) channel("drop") range(0, 1, 0, 1, 0.001) text("Mute the drums") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(660, 370, 44, 22) channel("cc_drop") range(0, 127, 75, 1, 1) fontColour(255, 210, 31)
keyboard bounds(14, 420, 714, 96)
</Cabbage>
<CsoundSynthesizer>
<CsOptions>
-n -d -+rtmidi=NULL -M0
</CsOptions>
<CsInstruments>
; groovebox-5.csd: Hands on
; Step 5 of 5: Build a groove box. Classic style.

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
irun      chnget    "run"
gkrun     init      int(irun*1+.5)
ibpm      chnget    "bpm"
gkbpm     init      50+ibpm*150
ibeat     chnget    "beat"
gkbeat    init      int(ibeat*5+.5)
iswing    chnget    "swing"
gkswing   init      iswing
ihuman    chnget    "human"
gkhuman   init      ihuman
idlev     chnget    "dlev"
gkdlev    init      idlev
iblev     chnget    "blev"
gkblev    init      iblev
iclev     chnget    "clev"
gkclev    init      iclev
iline     chnget    "line"
gkline    init      int(iline*4+.5)
ibcut     chnget    "bcut"
gkbcut    init      80*75^ibcut
ibres     chnget    "bres"
gkbres    init      ibres
ibenv     chnget    "benv"
gkbenv    init      ibenv*6
ibslide   chnget    "bslide"
gkbslide  init      ibslide
iprog     chnget    "prog"
gkprog    init      int(iprog*4+.5)
irhy      chnget    "rhy"
gkrhy     init      int(irhy*2+.5)
iccut     chnget    "ccut"
gkccut    init      200*60^iccut
iduck     chnget    "duck"
gkduck    init      iduck
ifilt     chnget    "filt"
gkfilt    init      -1+ifilt*2
iecho     chnget    "echo"
gkecho    init      iecho
idrop     chnget    "drop"
gkdrop    init      int(idrop*1+.5)

; THE FUNCTION TABLES
gaDL      init      0                 ; THE DRUMS
gaDR      init      0
gkkey     init      0                 ; THE KEY: 0 IS C
; SIX BEATS. IN EACH TABLE: 16 STEPS FOR ONE BEAT, THEN 16 FOR THE NEXT
gikik     ftgen     21, 0, 128, -2, \
          1, 0, 0, 0, 0, 0, 1, 0, 1, 0, 1, 0, 0, 0, 0, 0, \
          1, 0, 0, 1, 0, 0, 1, 0, 0, 0, 1, 0, 0, 1, 0, 0, \
          1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, \
          1, 0, 0, 0, 0, 0, 0, 1, 0, 0, 1, 0, 0, 0, 0, 0, \
          1, 0, 0, .6, 1, 0, 0, .6, 1, 0, 0, .6, 1, 0, 0, .6, \
          1, 0, 1, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 1, 0, 0 ; KICK
gisna     ftgen     22, 0, 128, -2, \
          0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, \
          0, .3, 0, 0, 1, 0, 0, .3, 0, .3, 0, 0, 1, 0, 0, .3, \
          0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, \
          0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, .3, \
          1, 0, 0, 1, 0, 0, 1, 0, 0, 0, 1, 0, 0, 1, 0, 0, \
          0, 0, 0, 0, 1, 0, 0, .3, 0, .3, 0, 0, 1, 0, 0, .3 ; SNARE
gihat     ftgen     23, 0, 128, -2, \
          1, 0, .6, 0, 1, 0, .6, 0, 1, 0, .6, 0, 1, 0, .6, 0, \
          1, .6, 1, .6, 1, .6, 1, .6, 1, .6, 1, .6, 1, .6, 1, .6, \
          0, .3, 1, .3, 0, .3, 1, .3, 0, .3, 1, .3, 0, .3, 1, .3, \
          1, 0, .6, 0, 1, 0, .6, .6, 1, 0, .6, 0, 1, 0, .6, .3, \
          1, .3, .6, .3, 1, .3, .6, .3, 1, .3, .6, .3, 1, .3, .6, .3, \
          1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0 ; CLOSED HAT
giopn     ftgen     24, 0, 128, -2, \
          0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, \
          0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, \
          0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1, 0, \
          0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, \
          0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, \
          0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0 ; OPEN HAT
; FIVE BASS LINES IN SEMITONES. 99 IS A REST, AND 50 OR MORE ABOVE A NOTE MEANS A SLIDE
gilin     ftgen     31, 0, 128, -2, \
          0, 99, 99, 99, 0, 99, 99, 99, 0, 99, 99, 99, 0, 99, 99, 99, \
          0, 99, 12, 99, 0, 99, 12, 99, 0, 99, 12, 99, 0, 12, 0, 12, \
          0, 0, 12, 0, 53, 0, 99, 0, 60, 0, 3, 99, 0, 65, 10, 12, \
          0, 99, 99, 0, 3, 99, 5, 99, 7, 99, 99, 7, 5, 99, 3, 99, \
          0, 99, 99, 99, 99, 99, 0, 99, 99, 99, 7, 99, 5, 99, 3, 99
gaB       init      0
gkbfrq    init      65
; FIVE HARMONIES. FOUR BARS EACH: ROOT AND THREE MORE NOTES
gihar     ftgen     32, 0, 128, -2, \
          0, 3, 7, 10, 0, 3, 7, 10, 0, 3, 7, 10, 0, 3, 7, 10, \
          0, 3, 7, 10, 0, 3, 7, 10, 5, 8, 12, 15, 5, 8, 12, 15, \
          0, 3, 7, 12, 8, 12, 15, 19, 3, 7, 10, 15, 10, 14, 17, 22, \
          2, 5, 9, 12, 7, 11, 14, 17, 0, 4, 7, 11, 0, 4, 7, 9, \
          0, 3, 7, 14, 0, 3, 7, 14, -2, 2, 5, 12, 5, 8, 12, 19
girhy     ftgen     33, 0, 64, -2, \
          1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, \
          0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1, 0, \
          1, 0, 0, 1, 0, 0, 1, 0, 0, 0, 0, 1, 0, 0, 1, 0 ; LONG, OFFBEAT, STABS
gaCL      init      0
gaCR      init      0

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

; KICK: A SINE THAT FALLS, AND A CLICK
          instr     11
p3        =         .3*3
kfall     expon     1, .045, .01
kfrq      =         48*(1+4*kfall)
aamp      expon     1, .3, .05
askin     poscil    aamp, kfrq
aclick    expon     1, .004, .001
anoise    rand      aclick, 2
aout      =         tanh((askin+anoise*.4*.5)*1.6)*p4*.8
aend      linseg    1, p3-.02, 1, .02, 0
gaDL       =         gaDL+aout*aend
gaDR       =         gaDR+aout*aend
          endin

; SNARE: TWO MODES OF THE SKIN, AND THE NOISE OF THE WIRES
          instr     12
p3        =         .17*3
aenv      expon     1, .17, .05
abody     expon     1, .06, .05
a1        poscil    abody, 185
a2        poscil    abody*.6, 185*1.78
anoise    rand      1, 2
anoise    butterhp  anoise, 1400
anoise    butterlp  anoise, 9000
aout      =         ((a1+a2)*(1-.65*.6)+anoise*aenv*.65*1.1)*p4*.55
aend      linseg    1, p3-.02, 1, .02, 0
gaDL       =         gaDL+aout*aend
gaDR       =         gaDR+aout*aend
          endin

; HATS: SIX SQUARE WAVES THAT DO NOT FIT TOGETHER. P5 IS THE LENGTH
          instr     13
idec      =         .045*p5
p3        =         idec*3
          if        p5 < 2 then       ; A CLOSED HAT STOPS THE OPEN ONE
          turnoff2_i 13.2, 4, 0
          endif
a1        vco2      .2, 205.3, 10
a2        vco2      .2, 304.4, 10
a3        vco2      .2, 369.6, 10
a4        vco2      .2, 522.7, 10
a5        vco2      .2, 540, 10
a6        vco2      .2, 800, 10
anoise    rand      .3, 2
asum      =         a1+a2+a3+a4+a5+a6+anoise
asum      butterhp  asum, 7500
asum      butterhp  asum, 7500
aenv      expon     1, idec, .05
aend      linseg    1, p3-.01, 1, .01, 0
aout      =         asum*aenv*aend*p4*.9
gaDL       =         gaDL+aout*.8
gaDR       =         gaDR+aout
          endin

; THE BASS: ONE SAWTOOTH, ONE FILTER, ONE NOTE AT A TIME
          instr     20
ifrq      =         cpsmidinn(p4)
kfrq      linseg    i(gkbfrq), .001+.06*p5, ifrq, 1, ifrq ; THE SLIDE COMES FROM THE LAST NOTE
gkbfrq    init      ifrq
aosc      vco2      1, kfrq
kenv      expon     1, .22, .02
kcf       limit     gkbcut*powoftwo(kenv*gkbenv), 50, 14000
aflt      diode_ladder aosc, kcf, gkbres*15, 1, 1.5
aenv      linseg    0, .003, 1, p3-.013, .8, .01, 0
gaB       =         gaB+aflt*aenv*.7
          endin

; ONE NOTE OF A CHORD
          instr     21
ifrq      =         cpsmidinn(p4)
a1        vco2      .5, ifrq*1.004
a2        vco2      .5, ifrq*.996
kenv      expsegr   1, .35, .15, .1, .05
aL        moogladder a1, gkccut*(.3+kenv), .2
aR        moogladder a2, gkccut*(.3+kenv), .2
aenv      linseg    0, .006, 1, p3-.056, .6, .05, 0
gaCL      =         gaCL+aL*aenv*.3
gaCR      =         gaCR+aR*aenv*.3
          endin

          instr     1                 ; ONE NOTE OF THE KEYBOARD
icps      cpsmidi
iamp      ampmidi   1
kbend     pchbend                     ; FROM -1 TO 1
kcps      =         icps*semitone(kbend*2) ; TWO SEMITONES UP OR DOWN
gkkey     init      int(12*(octcps(icps)-8)+.5)%12 ; A KEY CHANGES THE KEY
          endin

          instr     90                ; READS THE MIDI CONTROLLERS
kstatus, kchan, kdata1, kdata2 midiin
gknewcc   =         (kstatus == 176 ? 1 : 0)
gkcc      =         kdata1
gkccval   =         kdata2
kvolume   Control   "volume", 2
gkvolume  =         kvolume
krun      Control   "run", 3
gkrun     =         int(krun*1+.5)
kbpm      Control   "bpm", 4
gkbpm     =         50+kbpm*150
kbeat     Control   "beat", 5
gkbeat    =         int(kbeat*5+.5)
kswing    Control   "swing", 6
gkswing   =         kswing
khuman    Control   "human", 7
gkhuman   =         khuman
kdlev     Control   "dlev", 8
gkdlev    =         kdlev
kblev     Control   "blev", 9
gkblev    =         kblev
kclev     Control   "clev", 10
gkclev    =         kclev
kline     Control   "line", 11
gkline    =         int(kline*4+.5)
kbcut     Control   "bcut", 12
gkbcut    =         80*75^kbcut
kbres     Control   "bres", 13
gkbres    =         kbres
kbenv     Control   "benv", 14
gkbenv    =         kbenv*6
kbslide   Control   "bslide", 15
gkbslide  =         kbslide
kprog     Control   "prog", 16
gkprog    =         int(kprog*4+.5)
krhy      Control   "rhy", 17
gkrhy     =         int(krhy*2+.5)
kccut     Control   "ccut", 18
gkccut    =         200*60^kccut
kduck     Control   "duck", 19
gkduck    =         kduck
kfilt     Control   "filt", 20
gkfilt    =         -1+kfilt*2
kecho     Control   "echo", 21
gkecho    =         kecho
kdrop     Control   "drop", 22
gkdrop    =         int(kdrop*1+.5)
          endin

          instr     95                ; THE OUTPUT FOR ALL NOTES TOGETHER
kpos      init      0                 ; THE PLACE IN THE BAR, FROM 0 TO 1
kold      init      -1
kbar      init      0
          if        gkrun == 1 then
kstep     =         int(kpos*16)
          if        kstep != kold then ; A NEW SIXTEENTH NOTE
kat       =         gkbeat*16+kstep
kk        table     kat, 21
ks        table     kat, 22
kh        table     kat, 23
ko        table     kat, 24
kdur      =         15/gkbpm
kr1       random    0, gkhuman*.012
kr2       random    1-gkhuman*.5, 1
klate     =         (kstep%2 == 1 ? gkswing*kdur*.5 : 0)+kr1
kon       =         (gkdrop == 1 ? 0 : 1)
          if        kk*kon > 0 then
          event     "i", 11, klate, 1, kk
          endif
          if        ks*kon > 0 then
          event     "i", 12, klate, 1, ks*kr2
          endif
          if        kh > 0 then
          event     "i", 13.1, klate, 1, kh*.55*kr2, 1
          endif
          if        ko*kon > 0 then
          event     "i", 13.2, klate, 1, ko*.55, 7
          endif
khit      table     gkrhy*16+kstep, 33
kplace    =         gkprog*16+(kbar%4)*4 ; THE CHORD OF THIS BAR
          if        khit > 0 then
klong     =         (gkrhy == 0 ? kdur*15.5 : kdur*1.6)
kn        =         0
          while     kn < 4 do
kint      table     kplace+kn, 32
          event     "i", 21, klate, klong, 60+gkkey+kint-(kint > 11 ? 12 : 0)
kn        =         kn+1
          od
          endif
kroot     table     kplace, 32
kline     table     gkline*16+kstep, 31
          if        kline < 99 then
kslide    =         (kline >= 50 ? 1 : 0)
knote     =         36+gkkey+kroot+(kslide == 1 ? kline-50 : kline)
          event     "i", 20, klate, kdur*(kslide == 1 ? 1.05 : .8), knote, (kslide == 1 ? 1 : gkbslide*.4)
          endif
          endif
kold      =         kstep
kpos      =         kpos+gkbpm/240/kr
          if        kpos >= 1 then
kpos      =         kpos-1
kbar      =         kbar+1
          endif
          else
kpos      =         0
kold      =         -1
          endif
kduck     init      1
kkick     rms       gaDL, 20
kpush     =         1-limit(kkick*6, 0, 1)*gkduck*.95
kduck     =         (kpush < kduck ? kpush : kduck+(1-kduck)*.0045) ; DOWN AT ONCE, UP SLOWLY
aL        =         (gaDL*gkdlev+gaB*gkblev*2.2*kduck+gaCL*gkclev*2.5*kduck)*gkvolume*gkvolume*2
aR        =         (gaDR*gkdlev+gaB*gkblev*2.2*kduck+gaCR*gkclev*2.5*kduck)*gkvolume*gkvolume*2
aeL       init      0
aeR       init      0
kback     =         45/gkbpm          ; THREE SIXTEENTH NOTES
abuf      delayr    2
aeL       deltap3   kback
          delayw    gaCL*2.5*kduck*gkecho+gaDR*gkecho*.25+aeR*.6
abuf      delayr    2
aeR       deltap3   kback
          delayw    aeL*.6
aL        =         aL+aeL*.8
aR        =         aR+aeR*.8
klow      =         18000*(.008^limit(-gkfilt, 0, 1)) ; LEFT OF THE MIDDLE: LOW-PASS
khigh     =         20*(200^limit(gkfilt, 0, 1)) ; RIGHT: HIGH-PASS
aL        moogladder aL, klow, .25
aR        moogladder aR, klow, .25
aL        butterhp  aL, khigh
aR        butterhp  aR, khigh
gaDL      =         0
gaDR      =         0
gaB       =         0
gaCL      =         0
gaCR      =         0
          outs      tanh(aL*1.2), tanh(aR*1.2)
          endin

</CsInstruments>
<CsScore>
; THE CONTROLS AND THE OUTPUT ARE ALWAYS ON
i 90 0 z
i 95 0 z
</CsScore>
</CsoundSynthesizer>
