<Cabbage>
form caption("Build a beat maker 5") size(742, 528), colour(20, 22, 42), pluginId("Zeuk")
label bounds(14, 12, 460, 20) text("Ghost notes and fills") align("left") fontColour(255, 210, 31)
combobox bounds(552, 10, 176, 24) channel("learn") value(1) text("MIDI learn off", "Output Volume", "Beat Clock", "Beat Tempo", "Beat Pattern", "Feel Swing", "Feel Loose timing", "Feel Loose touch", "Feel Snare behind", "Change Ghost notes", "Change Leave out", "Change Fill", "Kick Tune", "Kick Decay", "Kick Click", "Snare Tune", "Snare Decay", "Snare Snares", "Hats Tone", "Hats Decay", "Machine Drive", "Machine Room")
rslider bounds(14, 46, 88, 88) channel("volume") range(0, 1, 0.7, 1, 0.001) text("Volume") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(36, 134, 44, 22) channel("cc_volume") range(0, 127, 1, 1, 1) fontColour(255, 210, 31)
rslider bounds(118, 46, 88, 88) channel("run") range(0, 1, 1, 1, 0.001) text("Clock") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(140, 134, 44, 22) channel("cc_run") range(0, 127, 21, 1, 1) fontColour(255, 210, 31)
rslider bounds(222, 46, 88, 88) channel("bpm") range(0, 1, 0.413, 1, 0.001) text("Tempo") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(244, 134, 44, 22) channel("cc_bpm") range(0, 127, 22, 1, 1) fontColour(255, 210, 31)
rslider bounds(326, 46, 88, 88) channel("beat") range(0, 1, 0.2, 1, 0.001) text("Pattern") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(348, 134, 44, 22) channel("cc_beat") range(0, 127, 23, 1, 1) fontColour(255, 210, 31)
rslider bounds(430, 46, 88, 88) channel("swing") range(0, 1, 0, 1, 0.001) text("Swing") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(452, 134, 44, 22) channel("cc_swing") range(0, 127, 24, 1, 1) fontColour(255, 210, 31)
rslider bounds(534, 46, 88, 88) channel("late") range(0, 1, 0, 1, 0.001) text("Loose timing") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(556, 134, 44, 22) channel("cc_late") range(0, 127, 25, 1, 1) fontColour(255, 210, 31)
rslider bounds(638, 46, 88, 88) channel("touch") range(0, 1, 0, 1, 0.001) text("Loose touch") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(660, 134, 44, 22) channel("cc_touch") range(0, 127, 26, 1, 1) fontColour(255, 210, 31)
rslider bounds(14, 164, 88, 88) channel("back") range(0, 1, 0.4, 1, 0.001) text("Snare behind") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(36, 252, 44, 22) channel("cc_back") range(0, 127, 27, 1, 1) fontColour(255, 210, 31)
rslider bounds(118, 164, 88, 88) channel("ghost") range(0, 1, 0, 1, 0.001) text("Ghost notes") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(140, 252, 44, 22) channel("cc_ghost") range(0, 127, 28, 1, 1) fontColour(255, 210, 31)
rslider bounds(222, 164, 88, 88) channel("prob") range(0, 1, 0, 1, 0.001) text("Leave out") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(244, 252, 44, 22) channel("cc_prob") range(0, 127, 14, 1, 1) fontColour(255, 210, 31)
rslider bounds(326, 164, 88, 88) channel("fill") range(0, 1, 0, 1, 0.001) text("Fill") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(348, 252, 44, 22) channel("cc_fill") range(0, 127, 15, 1, 1) fontColour(255, 210, 31)
rslider bounds(430, 164, 88, 88) channel("ktune") range(0, 1, 0.428, 1, 0.001) text("Tune") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(452, 252, 44, 22) channel("cc_ktune") range(0, 127, 16, 1, 1) fontColour(255, 210, 31)
rslider bounds(534, 164, 88, 88) channel("kdec") range(0, 1, 0.572, 1, 0.001) text("Decay") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(556, 252, 44, 22) channel("cc_kdec") range(0, 127, 17, 1, 1) fontColour(255, 210, 31)
rslider bounds(638, 164, 88, 88) channel("kclk") range(0, 1, 0.4, 1, 0.001) text("Click") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(660, 252, 44, 22) channel("cc_kclk") range(0, 127, 18, 1, 1) fontColour(255, 210, 31)
rslider bounds(14, 282, 88, 88) channel("stune") range(0, 1, 0.404, 1, 0.001) text("Tune") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(36, 370, 44, 22) channel("cc_stune") range(0, 127, 19, 1, 1) fontColour(255, 210, 31)
rslider bounds(118, 282, 88, 88) channel("sdec") range(0, 1, 0.462, 1, 0.001) text("Decay") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(140, 370, 44, 22) channel("cc_sdec") range(0, 127, 70, 1, 1) fontColour(255, 210, 31)
rslider bounds(222, 282, 88, 88) channel("snap") range(0, 1, 0.6, 1, 0.001) text("Snares") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(244, 370, 44, 22) channel("cc_snap") range(0, 127, 71, 1, 1) fontColour(255, 210, 31)
rslider bounds(326, 282, 88, 88) channel("htone") range(0, 1, 0.661, 1, 0.001) text("Tone") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(348, 370, 44, 22) channel("cc_htone") range(0, 127, 72, 1, 1) fontColour(255, 210, 31)
rslider bounds(430, 282, 88, 88) channel("hdec") range(0, 1, 0.306, 1, 0.001) text("Decay") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(452, 370, 44, 22) channel("cc_hdec") range(0, 127, 73, 1, 1) fontColour(255, 210, 31)
rslider bounds(534, 282, 88, 88) channel("drive") range(0, 1, 0.25, 1, 0.001) text("Drive") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(556, 370, 44, 22) channel("cc_drive") range(0, 127, 74, 1, 1) fontColour(255, 210, 31)
rslider bounds(638, 282, 88, 88) channel("room") range(0, 1, 0.12, 1, 0.001) text("Room") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(660, 370, 44, 22) channel("cc_room") range(0, 127, 75, 1, 1) fontColour(255, 210, 31)
keyboard bounds(14, 420, 714, 96)
</Cabbage>
<CsoundSynthesizer>
<CsOptions>
-n -d -+rtmidi=NULL -M0
</CsOptions>
<CsInstruments>
; beats-5.csd: Ghost notes and fills
; Step 5 of 5: Build a beat maker. Classic style.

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
ilate     chnget    "late"
gklate    init      ilate*40
itouch    chnget    "touch"
gktouch   init      itouch
iback     chnget    "back"
gkback    init      -20+iback*50
ighost    chnget    "ghost"
gkghost   init      ighost
iprob     chnget    "prob"
gkprob    init      iprob
ifill     chnget    "fill"
gkfill    init      int(ifill*2+.5)
iktune    chnget    "ktune"
gkktune   init      30*3^iktune
ikdec     chnget    "kdec"
gkkdec    init      0.05*30^ikdec
ikclk     chnget    "kclk"
gkkclk    init      ikclk
istune    chnget    "stune"
gkstune   init      120*2.91667^istune
isdec     chnget    "sdec"
gksdec    init      0.05*16^isdec
isnap     chnget    "snap"
gksnap    init      isnap
ihtone    chnget    "htone"
gkhtone   init      3000*4^ihtone
ihdec     chnget    "hdec"
gkhdec    init      0.02*20^ihdec
idrive    chnget    "drive"
gkdrive   init      idrive
iroom     chnget    "room"
gkroom    init      iroom

; THE FUNCTION TABLES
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
p3        =         i(gkkdec)*3
kfall     expon     1, .045, .01
kfrq      =         i(gkktune)*(1+4*kfall)
aamp      expon     1, i(gkkdec), .05
askin     poscil    aamp, kfrq
aclick    expon     1, .004, .001
anoise    rand      aclick, 2
aout      =         tanh((askin+anoise*i(gkkclk)*.5)*1.6)*p4*.8
aend      linseg    1, p3-.02, 1, .02, 0
gaL       =         gaL+aout*aend
gaR       =         gaR+aout*aend
          endin

; SNARE: TWO MODES OF THE SKIN, AND THE NOISE OF THE WIRES
          instr     12
p3        =         i(gksdec)*3
aenv      expon     1, i(gksdec), .05
abody     expon     1, .06, .05
a1        poscil    abody, i(gkstune)
a2        poscil    abody*.6, i(gkstune)*1.78
anoise    rand      1, 2
anoise    butterhp  anoise, 1400
anoise    butterlp  anoise, 9000
aout      =         ((a1+a2)*(1-i(gksnap)*.6)+anoise*aenv*i(gksnap)*1.1)*p4*.55
aend      linseg    1, p3-.02, 1, .02, 0
gaL       =         gaL+aout*aend
gaR       =         gaR+aout*aend
          endin

; HATS: SIX SQUARE WAVES THAT DO NOT FIT TOGETHER. P5 IS THE LENGTH
          instr     13
idec      =         i(gkhdec)*p5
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
asum      butterhp  asum, i(gkhtone)
asum      butterhp  asum, i(gkhtone)
aenv      expon     1, idec, .05
aend      linseg    1, p3-.01, 1, .01, 0
aout      =         asum*aenv*aend*p4*.9
gaL       =         gaL+aout*.8
gaR       =         gaR+aout
          endin

; CLAP: NOISE, FOUR TIMES, VERY FAST
          instr     14
p3        =         .35
anoise    rand      1, 2
anoise    butterbp  anoise, 1300, 1100
aenv      linseg    1, .010, .1, 0, 1, .011, .1, 0, 1, .010, .1, 0, 1, .02, .5, .16, 0, 1, 0
aout      =         anoise*aenv*p4*1.5
gaL       =         gaL+aout
gaR       =         gaR+aout*.8
          endin

; COWBELL: TWO SQUARE WAVES, 540 AND 800 HZ
          instr     15
p3        =         .4
a1        vco2      .4, 540, 10
a2        vco2      .4, 800, 10
aenv      expon     1, .4, .01
aout      butterbp  a1+a2, 900, 700
aout      =         aout*aenv*p4*1.1
gaL       =         gaL+aout*.6
gaR       =         gaR+aout
          endin

; TOM: A KICK THAT CAN SING. P5 IS ITS PITCH
          instr     16
p3        =         .6
kfall     expon     1, .08, .05
atom      poscil    1, p5*(1+kfall*.6)
aenv      expon     1, .5, .01
aout      =         atom*aenv*p4*.6
gaL       =         gaL+aout
gaR       =         gaR+aout*.7
          endin

          instr     1                 ; ONE NOTE OF THE KEYBOARD
icps      cpsmidi
iamp      ampmidi   1
kbend     pchbend                     ; FROM -1 TO 1
kcps      =         icps*semitone(kbend*2) ; TWO SEMITONES UP OR DOWN
inote     =         int(12*(octcps(icps)-8)+60.5) ; THE NUMBER OF THE KEY
ikey      =         inote%12          ; C IS 0
ivel      =         iamp
          if        ikey == 0 then
          event_i   "i", 11, 0, 1, ivel
          elseif    ikey == 2 || ikey == 1 then
          event_i   "i", 12, 0, 1, ivel
          elseif    ikey == 5 || ikey == 6 then
          event_i   "i", 13.1, 0, 1, ivel, 1
          elseif    ikey == 7 || ikey == 8 then
          event_i   "i", 13.2, 0, 1, ivel, 7
          elseif    ikey == 4 || ikey == 3 then
          event_i   "i", 14, 0, 1, ivel
          elseif    ikey == 9 || ikey == 10 then
          event_i   "i", 15, 0, 1, ivel
          elseif    ikey == 11 then
          event_i   "i", 16, 0, 1, ivel, 90*powoftwo((int(inote/12)-5)*.4)
          endif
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
klate     Control   "late", 7
gklate    =         klate*40
ktouch    Control   "touch", 8
gktouch   =         ktouch
kback     Control   "back", 9
gkback    =         -20+kback*50
kghost    Control   "ghost", 10
gkghost   =         kghost
kprob     Control   "prob", 11
gkprob    =         kprob
kfill     Control   "fill", 12
gkfill    =         int(kfill*2+.5)
kktune    Control   "ktune", 13
gkktune   =         30*3^kktune
kkdec     Control   "kdec", 14
gkkdec    =         0.05*30^kkdec
kkclk     Control   "kclk", 15
gkkclk    =         kkclk
kstune    Control   "stune", 16
gkstune   =         120*2.91667^kstune
ksdec     Control   "sdec", 17
gksdec    =         0.05*16^ksdec
ksnap     Control   "snap", 18
gksnap    =         ksnap
khtone    Control   "htone", 19
gkhtone   =         3000*4^khtone
khdec     Control   "hdec", 20
gkhdec    =         0.02*20^khdec
kdrive    Control   "drive", 21
gkdrive   =         kdrive
kroom     Control   "room", 22
gkroom    =         kroom
          endin

          instr     95                ; THE OUTPUT FOR ALL NOTES TOGETHER
kpos      init      0                 ; THE PLACE IN THE BAR, FROM 0 TO 1
kold      init      -1
kbar      init      0
          if        gkrun == 1 then
kstep     =         int(kpos*16)
          if        kstep != kold then ; A NEW SIXTEENTH NOTE
kat       =         gkbeat*16+kstep   ; WHERE TO LOOK IN THE TABLES
kk        table     kat, 21
ks        table     kat, 22
kh        table     kat, 23
ko        table     kat, 24
kdur      =         15/gkbpm          ; LENGTH OF ONE STEP IN SECONDS
kswing    =         (kstep%2 == 1 ? gkswing*kdur*.5 : 0) ; EVERY SECOND STEP COMES LATE
kr1       random    0, 1
kr2       random    0, 1
kr3       random    0, 1
kloose    =         gklate/1000
klk       =         kswing+kr1*kloose*.6 ; THE FOOT IS STEADY
klh       =         kswing+kr2*kloose ; THE RIGHT HAND LESS SO
kls       =         kswing+kr3*kloose+gkback/1000 ; AND THE SNARE HAS ITS OWN IDEA OF TIME
kls       =         (kls < 0 ? 0 : kls)
kv1       random    1-gktouch*.35, 1
kv2       random    1-gktouch*.6, 1
kv3       random    1-gktouch*.3, 1
kaccent   =         (kstep%4 == 0 ? 1 : 1-gktouch*.3) ; THE STRONG BEATS
kk        =         kk*kv1
ks        =         ks*kv3
kh        =         kh*kv2*kaccent
; A DRUMMER FILLS THE HOLES WITH VERY SOFT STROKES, AND SOMETIMES LEAVES ONE OUT
kd1       random    0, 1
kd2       random    0, 1
          if        ks == 0 && kstep%2 == 1 && kd1 < gkghost*.6 then
ks        random    .08, .22
          endif
          if        kd2 < gkprob*.5 && kstep > 0 then
kh        =         0
kk        =         (kstep%4 == 0 ? kk : 0) ; THE STRONG BEATS STAY
          endif
klen      =         (gkfill == 1 ? 4 : 8)
          if        gkfill > 0 && kbar%klen == klen-1 && kstep >= 10 then ; THE FILL
kh        =         0
kk        =         (kstep == 12 ? 1 : 0)
kpick     random    0, 3
          event     "i", 16, klh, 1, .5+.03*kstep, 150-(kstep-10)*13
          if        kpick < 1.2 then
ks        random    .5, .9
          endif
          endif
          if        kstep == 0 && kbar > 0 && kbar%klen == 0 && gkfill > 0 then
ko        =         1                 ; AND A CRASH AFTER IT
          endif
          if        kk > 0 then
          event     "i", 11, klk, 1, kk
          endif
          if        ks > 0 then
          event     "i", 12, kls, 1, ks
          endif
          if        kh > 0 then
          event     "i", 13.1, klh, 1, kh*.6, 1
          endif
          if        ko > 0 then
          event     "i", 13.2, klh, 1, ko*.6, 7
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
aL        =         gaL*gkvolume*gkvolume*2
aR        =         gaR*gkvolume*gkvolume*2
kdr       =         1+gkdrive*5
aL        =         tanh(aL*kdr)/sqrt(kdr) ; THE DRUMS PUSH ONE ANOTHER
aR        =         tanh(aR*kdr)/sqrt(kdr)
asL       butterhp  aL, 300           ; NO KICK IN THE ROOM
asR       butterhp  aR, 300
arL, arR  reverbsc  asL, asR, .6, 7000
aL        =         aL+arL*gkroom
aR        =         aR+arR*gkroom
          outs      tanh(aL), tanh(aR)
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
