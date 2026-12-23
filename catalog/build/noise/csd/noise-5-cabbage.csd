<Cabbage>
form caption("Build a noise synthesizer 5") size(742, 528), colour(20, 22, 42), pluginId("W2ci")
label bounds(14, 12, 460, 20) text("Ring modulation and weather") align("left") fontColour(255, 210, 31)
combobox bounds(552, 10, 176, 24) channel("learn") value(1) text("MIDI learn off", "Output Volume", "Source Noise", "Source Density", "Source Digital rate", "Filter Width", "Filter Filter", "Filter Key", "Filter Sweep", "Filter Sweep time", "Ring modulation Ring", "Ring modulation Ratio", "Weather Gusts", "Weather Speed", "Envelope Attack", "Envelope Decay", "Envelope Sustain", "Envelope Release", "Space Chorus", "Space Delay", "Space Delay time", "Space Reverb")
rslider bounds(14, 46, 88, 88) channel("volume") range(0, 1, 0.7, 1, 0.001) text("Volume") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(36, 134, 44, 22) channel("cc_volume") range(0, 127, 1, 1, 1) fontColour(255, 210, 31)
rslider bounds(118, 46, 88, 88) channel("kind") range(0, 1, 0, 1, 0.001) text("Noise") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(140, 134, 44, 22) channel("cc_kind") range(0, 127, 21, 1, 1) fontColour(255, 210, 31)
rslider bounds(222, 46, 88, 88) channel("dens") range(0, 1, 0.593, 1, 0.001) text("Density") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(244, 134, 44, 22) channel("cc_dens") range(0, 127, 22, 1, 1) fontColour(255, 210, 31)
rslider bounds(326, 46, 88, 88) channel("nrate") range(0, 1, 0.647, 1, 0.001) text("Digital rate") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(348, 134, 44, 22) channel("cc_nrate") range(0, 127, 23, 1, 1) fontColour(255, 210, 31)
rslider bounds(430, 46, 88, 88) channel("width") range(0, 1, 0.515, 1, 0.001) text("Width") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(452, 134, 44, 22) channel("cc_width") range(0, 127, 24, 1, 1) fontColour(255, 210, 31)
rslider bounds(534, 46, 88, 88) channel("ftype") range(0, 1, 0, 1, 0.001) text("Filter") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(556, 134, 44, 22) channel("cc_ftype") range(0, 127, 25, 1, 1) fontColour(255, 210, 31)
rslider bounds(638, 46, 88, 88) channel("follow") range(0, 1, 1, 1, 0.001) text("Key") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(660, 134, 44, 22) channel("cc_follow") range(0, 127, 26, 1, 1) fontColour(255, 210, 31)
rslider bounds(14, 164, 88, 88) channel("sweep") range(0, 1, 0.5, 1, 0.001) text("Sweep") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(36, 252, 44, 22) channel("cc_sweep") range(0, 127, 27, 1, 1) fontColour(255, 210, 31)
rslider bounds(118, 164, 88, 88) channel("stime") range(0, 1, 0.537, 1, 0.001) text("Sweep time") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(140, 252, 44, 22) channel("cc_stime") range(0, 127, 28, 1, 1) fontColour(255, 210, 31)
rslider bounds(222, 164, 88, 88) channel("ring") range(0, 1, 0, 1, 0.001) text("Ring") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(244, 252, 44, 22) channel("cc_ring") range(0, 127, 14, 1, 1) fontColour(255, 210, 31)
rslider bounds(326, 164, 88, 88) channel("rfreq") range(0, 1, 0.286, 1, 0.001) text("Ratio") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(348, 252, 44, 22) channel("cc_rfreq") range(0, 127, 15, 1, 1) fontColour(255, 210, 31)
rslider bounds(430, 164, 88, 88) channel("gust") range(0, 1, 0.3, 1, 0.001) text("Gusts") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(452, 252, 44, 22) channel("cc_gust") range(0, 127, 16, 1, 1) fontColour(255, 210, 31)
rslider bounds(534, 164, 88, 88) channel("grate") range(0, 1, 0.41, 1, 0.001) text("Speed") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(556, 252, 44, 22) channel("cc_grate") range(0, 127, 17, 1, 1) fontColour(255, 210, 31)
rslider bounds(638, 164, 88, 88) channel("att") range(0, 1, 0.361, 1, 0.001) text("Attack") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(660, 252, 44, 22) channel("cc_att") range(0, 127, 18, 1, 1) fontColour(255, 210, 31)
rslider bounds(14, 282, 88, 88) channel("dec") range(0, 1, 0.653, 1, 0.001) text("Decay") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(36, 370, 44, 22) channel("cc_dec") range(0, 127, 19, 1, 1) fontColour(255, 210, 31)
rslider bounds(118, 282, 88, 88) channel("sus") range(0, 1, 0.8, 1, 0.001) text("Sustain") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(140, 370, 44, 22) channel("cc_sus") range(0, 127, 70, 1, 1) fontColour(255, 210, 31)
rslider bounds(222, 282, 88, 88) channel("rel") range(0, 1, 0.564, 1, 0.001) text("Release") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(244, 370, 44, 22) channel("cc_rel") range(0, 127, 71, 1, 1) fontColour(255, 210, 31)
keyboard bounds(14, 420, 714, 96)
</Cabbage>
<CsoundSynthesizer>
<CsOptions>
-n -d -+rtmidi=NULL -M0
</CsOptions>
<CsInstruments>
; noise-5.csd: Ring modulation and weather
; Step 5 of 6: Build a noise synthesizer. Classic style.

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
ikind     chnget    "kind"
gkkind    init      int(ikind*4+.5)
idens     chnget    "dens"
gkdens    init      5*1000^idens
inrate    chnget    "nrate"
gknrate   init      100*300^inrate
iwidth    chnget    "width"
gkwidth   init      0.002*2000^iwidth
iftype    chnget    "ftype"
gkftype   init      int(iftype*3+.5)
ifollow   chnget    "follow"
gkfollow  init      int(ifollow*1+.5)
isweep    chnget    "sweep"
gksweep   init      -4+isweep*8
istime    chnget    "stime"
gkstime   init      0.02*400^istime
iring     chnget    "ring"
gkring    init      iring
irfreq    chnget    "rfreq"
gkrfreq   init      0.1+irfreq*4.9
igust     chnget    "gust"
gkgust    init      igust
igrate    chnget    "grate"
gkgrate   init      0.05*160^igrate
iatt      chnget    "att"
gkatt     init      0.001*4000^iatt
idec      chnget    "dec"
gkdec     init      0.02*400^idec
isus      chnget    "sus"
gksus     init      isus
irel      chnget    "rel"
gkrel     init      0.02*300^irel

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

; FIVE KINDS OF NOISE
          opcode    Noise, a, 0
          if        gkkind == 0 then
aout      rand      .6, 2, 1          ; WHITE
          elseif    gkkind == 1 then
aout      pinker                      ; PINK: EACH OCTAVE HAS THE SAME ENERGY
aout      =         aout*1.5
          elseif    gkkind == 2 then
awh       rand      1, 2, 1
aout      tone      awh, 60           ; BROWN: A LOW RUMBLE
aout      =         aout*12
          elseif    gkkind == 3 then
aout      dust2     1, gkdens         ; CRACKLE: SINGLE CLICKS AT RANDOM TIMES
aout      =         aout*1.5
          else
aout      randh     .6, gknrate, 2, 1 ; DIGITAL: EACH NUMBER STAYS FOR A WHILE
          endif
          xout      aout
          endop

; THE FILTERS FOR THE NOISE
          opcode    Band, a, ak
ain, kfc xin
kfc       limit     kfc, 30, 16000
kbw       =         kfc*gkwidth
klev      =         sqrt(1+.8/gkwidth)*4
          if        gkftype == 0 then
aout      butterbp  ain, kfc, kbw
aout      butterbp  aout, kfc, kbw
aout      =         aout*klev
          elseif    gkftype == 1 then ; A SECOND BAND, ONE FIFTH ABOVE
a1        butterbp  ain, kfc, kbw
a2        butterbp  ain, kfc*1.5, kbw*1.5
aout      =         (a1+a2)*klev*.7
          elseif    gkftype == 2 then
aout      moogladder ain, kfc, .3
aout      =         aout*2
          else
aout      butterhp  ain, kfc
          endif
          xout      aout
          endop

          instr     1                 ; ONE NOTE OF THE KEYBOARD
icps      cpsmidi
iamp      ampmidi   .5
kbend     pchbend                     ; FROM -1 TO 1
kcps      =         icps*semitone(kbend*2) ; TWO SEMITONES UP OR DOWN
anoise    Noise
kgst      randi     1, gkgrate, 2     ; THE WEATHER
ksw       expsegr   1, i(gkstime), .001, .1, .001
kfc       =         (gkfollow == 1 ? kcps : 1000)*powoftwo(ksw*gksweep+kgst*gkgust*.5)
aflt      Band      anoise, kfc
amod      poscil    1, kfc*gkrfreq
aflt      =         aflt*(1-gkring)+aflt*amod*gkring*1.4
aflt      =         aflt*(1-gkgust*.6*(1-kgst)*.5)
kenv      madsr     i(gkatt), i(gkdec), i(gksus), i(gkrel)
gaL       =         gaL+aflt*kenv*iamp
gaR       =         gaR+aflt*kenv*iamp
          endin

          instr     90                ; READS THE MIDI CONTROLLERS
kstatus, kchan, kdata1, kdata2 midiin
gknewcc   =         (kstatus == 176 ? 1 : 0)
gkcc      =         kdata1
gkccval   =         kdata2
kvolume   Control   "volume", 2
gkvolume  =         kvolume
kkind     Control   "kind", 3
gkkind    =         int(kkind*4+.5)
kdens     Control   "dens", 4
gkdens    =         5*1000^kdens
knrate    Control   "nrate", 5
gknrate   =         100*300^knrate
kwidth    Control   "width", 6
gkwidth   =         0.002*2000^kwidth
kftype    Control   "ftype", 7
gkftype   =         int(kftype*3+.5)
kfollow   Control   "follow", 8
gkfollow  =         int(kfollow*1+.5)
ksweep    Control   "sweep", 9
gksweep   =         -4+ksweep*8
kstime    Control   "stime", 10
gkstime   =         0.02*400^kstime
kring     Control   "ring", 11
gkring    =         kring
krfreq    Control   "rfreq", 12
gkrfreq   =         0.1+krfreq*4.9
kgust     Control   "gust", 13
gkgust    =         kgust
kgrate    Control   "grate", 14
gkgrate   =         0.05*160^kgrate
katt      Control   "att", 15
gkatt     =         0.001*4000^katt
kdec      Control   "dec", 16
gkdec     =         0.02*400^kdec
ksus      Control   "sus", 17
gksus     =         ksus
krel      Control   "rel", 18
gkrel     =         0.02*300^krel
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
