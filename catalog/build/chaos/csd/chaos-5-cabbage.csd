<Cabbage>
form caption("Build a chaotic synthesizer 5") size(742, 528), colour(20, 22, 42), pluginId("Gn3u")
label bounds(14, 12, 460, 20) text("Two orbits and space") align("left") fontColour(255, 210, 31)
combobox bounds(552, 10, 176, 24) channel("learn") value(1) text("MIDI learn off", "Output Volume", "Logistic map Rule", "Logistic map Smooth", "Oscillator Kind", "Lorenz Energy", "Stochastic Wildness", "Melody Speed", "Melody Range", "Filter Cutoff", "Filter Resonance", "Filter Chaos", "Filter Chaos speed", "Envelope Attack", "Envelope Decay", "Envelope Sustain", "Envelope Release", "Space Chorus", "Space Delay", "Space Delay time", "Space Reverb")
rslider bounds(14, 46, 88, 88) channel("volume") range(0, 1, 0.7, 1, 0.001) text("Volume") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(36, 134, 44, 22) channel("cc_volume") range(0, 127, 1, 1, 1) fontColour(255, 210, 31)
rslider bounds(118, 46, 88, 88) channel("rule") range(0, 1, 0.75, 1, 0.001) text("Rule") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(140, 134, 44, 22) channel("cc_rule") range(0, 127, 21, 1, 1) fontColour(255, 210, 31)
rslider bounds(222, 46, 88, 88) channel("smooth") range(0, 1, 1, 1, 0.001) text("Smooth") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(244, 134, 44, 22) channel("cc_smooth") range(0, 127, 22, 1, 1) fontColour(255, 210, 31)
rslider bounds(326, 46, 88, 88) channel("kind") range(0, 1, 0.5, 1, 0.001) text("Kind") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(348, 134, 44, 22) channel("cc_kind") range(0, 127, 23, 1, 1) fontColour(255, 210, 31)
rslider bounds(430, 46, 88, 88) channel("lx") range(0, 1, 0.2, 1, 0.001) text("Energy") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(452, 134, 44, 22) channel("cc_lx") range(0, 127, 24, 1, 1) fontColour(255, 210, 31)
rslider bounds(534, 46, 88, 88) channel("wild") range(0, 1, 0.3, 1, 0.001) text("Wildness") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(556, 134, 44, 22) channel("cc_wild") range(0, 127, 25, 1, 1) fontColour(255, 210, 31)
rslider bounds(638, 46, 88, 88) channel("mrate") range(0, 1, 0.717, 1, 0.001) text("Speed") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(660, 134, 44, 22) channel("cc_mrate") range(0, 127, 26, 1, 1) fontColour(255, 210, 31)
rslider bounds(14, 164, 88, 88) channel("mamt") range(0, 1, 0, 1, 0.001) text("Range") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(36, 252, 44, 22) channel("cc_mamt") range(0, 127, 27, 1, 1) fontColour(255, 210, 31)
rslider bounds(118, 164, 88, 88) channel("cut") range(0, 1, 0.67, 1, 0.001) text("Cutoff") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(140, 252, 44, 22) channel("cc_cut") range(0, 127, 28, 1, 1) fontColour(255, 210, 31)
rslider bounds(222, 164, 88, 88) channel("res") range(0, 1, 0.3, 1, 0.001) text("Resonance") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(244, 252, 44, 22) channel("cc_res") range(0, 127, 14, 1, 1) fontColour(255, 210, 31)
rslider bounds(326, 164, 88, 88) channel("cmod") range(0, 1, 0.375, 1, 0.001) text("Chaos") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(348, 252, 44, 22) channel("cc_cmod") range(0, 127, 15, 1, 1) fontColour(255, 210, 31)
rslider bounds(430, 164, 88, 88) channel("crate") range(0, 1, 0.435, 1, 0.001) text("Chaos speed") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(452, 252, 44, 22) channel("cc_crate") range(0, 127, 16, 1, 1) fontColour(255, 210, 31)
rslider bounds(534, 164, 88, 88) channel("att") range(0, 1, 0.278, 1, 0.001) text("Attack") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(556, 252, 44, 22) channel("cc_att") range(0, 127, 17, 1, 1) fontColour(255, 210, 31)
rslider bounds(638, 164, 88, 88) channel("dec") range(0, 1, 0.596, 1, 0.001) text("Decay") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(660, 252, 44, 22) channel("cc_dec") range(0, 127, 18, 1, 1) fontColour(255, 210, 31)
rslider bounds(14, 282, 88, 88) channel("sus") range(0, 1, 0.6, 1, 0.001) text("Sustain") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(36, 370, 44, 22) channel("cc_sus") range(0, 127, 19, 1, 1) fontColour(255, 210, 31)
rslider bounds(118, 282, 88, 88) channel("rel") range(0, 1, 0.525, 1, 0.001) text("Release") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(140, 370, 44, 22) channel("cc_rel") range(0, 127, 70, 1, 1) fontColour(255, 210, 31)
rslider bounds(222, 282, 88, 88) channel("cho") range(0, 1, 0.3, 1, 0.001) text("Chorus") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(244, 370, 44, 22) channel("cc_cho") range(0, 127, 71, 1, 1) fontColour(255, 210, 31)
rslider bounds(326, 282, 88, 88) channel("del") range(0, 1, 0.15, 1, 0.001) text("Delay") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(348, 370, 44, 22) channel("cc_del") range(0, 127, 72, 1, 1) fontColour(255, 210, 31)
rslider bounds(430, 282, 88, 88) channel("dtime") range(0, 1, 0.368, 1, 0.001) text("Delay time") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(452, 370, 44, 22) channel("cc_dtime") range(0, 127, 73, 1, 1) fontColour(255, 210, 31)
rslider bounds(534, 282, 88, 88) channel("rev") range(0, 1, 0.25, 1, 0.001) text("Reverb") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(556, 370, 44, 22) channel("cc_rev") range(0, 127, 74, 1, 1) fontColour(255, 210, 31)
keyboard bounds(14, 420, 714, 96)
</Cabbage>
<CsoundSynthesizer>
<CsOptions>
-n -d -+rtmidi=NULL -M0
</CsOptions>
<CsInstruments>
; chaos-5.csd: Two orbits and space
; Step 5 of 5: Build a chaotic synthesizer. Classic style.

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
irule     chnget    "rule"
gkrule    init      2.8+irule*1.2
ismooth   chnget    "smooth"
gksmooth  init      ismooth
ikind     chnget    "kind"
gkkind    init      int(ikind*2+.5)
ilx       chnget    "lx"
gklx      init      20+ilx*40
iwild     chnget    "wild"
gkwild    init      iwild
imrate    chnget    "mrate"
gkmrate   init      0.5*32^imrate
imamt     chnget    "mamt"
gkmamt    init      imamt*36
icut      chnget    "cut"
gkcut     init      100*160^icut
ires      chnget    "res"
gkres     init      ires
icmod     chnget    "cmod"
gkcmod    init      icmod*4
icrate    chnget    "crate"
gkcrate   init      0.05*200^icrate
iatt      chnget    "att"
gkatt     init      0.001*4000^iatt
idec      chnget    "dec"
gkdec     init      0.02*300^idec
isus      chnget    "sus"
gksus     init      isus
irel      chnget    "rel"
gkrel     init      0.02*300^irel
icho      chnget    "cho"
gkcho     init      icho
idel      chnget    "del"
gkdel     init      idel
idtime    chnget    "dtime"
gkdtime   init      30+idtime*870
irev      chnget    "rev"
gkrev     init      irev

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

; THE LOGISTIC MAP: X = R * X * (1 - X)
          opcode    Logistic, k, kk
kclock, krule xin
kx        init      .37
          if        kclock > 0 then
kx        =         krule*kx*(1-kx)
          endif
kx        limit     kx, .0001, .9999
          xout      kx
          endop

; THE SAME RULE AS AN OSCILLATOR: ONE NEW NUMBER FOR EACH HALF PERIOD
          opcode    LogOsc, a, kk
kcps, krule xin
          setksmps  1
kx        init      .37
kold      init      .37
kph       init      0
kph       =         kph+2*kcps/sr
          if        kph >= 1 then
kph       =         kph-1
kold      =         kx
kx        =         krule*kx*(1-kx)
kx        limit     kx, .0001, .9999
          endif
kstep     =         kx
kline     =         kold+(kx-kold)*kph
aout      =         a((kstep+(kline-kstep)*gksmooth)*2-1)
aout      dcblock2  aout
          xout      aout
          endop

; THREE CHAOTIC OSCILLATORS
          opcode    Chaos, a, k
kcps      xin
          if        i(gkkind) == 0 then
aout      LogOsc    kcps, gkrule
aout      =         aout*1.3
          elseif    i(gkkind) == 1 then ; THE WEATHER OF EDWARD LORENZ, 1963
kh        =         kcps*.0000165
ax, ay, az lorenz   10, gklx, 2.667, kh, .6, .6, 20, 1
aout      =         ax*.05
aout      dcblock2  aout
          else                        ; THE BROKEN LINES OF IANNIS XENAKIS
aout      gendy     .9, 1, 1, 1, 1, kcps*(1-gkwild*.04), kcps*(1+gkwild*.04), .1+gkwild*.8, .1+gkwild*.8, 12, 12
          endif
          xout      aout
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
iamp      ampmidi   .35
kbend     pchbend                     ; FROM -1 TO 1
kcps      =         icps*semitone(kbend*2) ; TWO SEMITONES UP OR DOWN
ktick     metro     gkmrate
kstep     Logistic  ktick, gkrule
kp        =         kcps*semitone(int(kstep*gkmamt))
aL        Chaos     kp
aR        Chaos     kp*1.0005         ; A VERY SMALL DIFFERENCE
kslow     Logistic  metro(gkcrate), 3.9
kslow     lineto    kslow, 1/gkcrate
kcf       limit     gkcut*powoftwo((kslow*2-1)*gkcmod), 40, 16000
aL        moogladder aL, kcf, gkres*.9
aR        moogladder aR, kcf*1.02, gkres*.9
kenv      madsr     i(gkatt), i(gkdec), i(gksus), i(gkrel)
gaL       =         gaL+aL*kenv*iamp
gaR       =         gaR+aR*kenv*iamp
          endin

          instr     90                ; READS THE MIDI CONTROLLERS
kstatus, kchan, kdata1, kdata2 midiin
gknewcc   =         (kstatus == 176 ? 1 : 0)
gkcc      =         kdata1
gkccval   =         kdata2
kvolume   Control   "volume", 2
gkvolume  =         kvolume
krule     Control   "rule", 3
gkrule    =         2.8+krule*1.2
ksmooth   Control   "smooth", 4
gksmooth  =         ksmooth
kkind     Control   "kind", 5
gkkind    =         int(kkind*2+.5)
klx       Control   "lx", 6
gklx      =         20+klx*40
kwild     Control   "wild", 7
gkwild    =         kwild
kmrate    Control   "mrate", 8
gkmrate   =         0.5*32^kmrate
kmamt     Control   "mamt", 9
gkmamt    =         kmamt*36
kcut      Control   "cut", 10
gkcut     =         100*160^kcut
kres      Control   "res", 11
gkres     =         kres
kcmod     Control   "cmod", 12
gkcmod    =         kcmod*4
kcrate    Control   "crate", 13
gkcrate   =         0.05*200^kcrate
katt      Control   "att", 14
gkatt     =         0.001*4000^katt
kdec      Control   "dec", 15
gkdec     =         0.02*300^kdec
ksus      Control   "sus", 16
gksus     =         ksus
krel      Control   "rel", 17
gkrel     =         0.02*300^krel
kcho      Control   "cho", 18
gkcho     =         kcho
kdel      Control   "del", 19
gkdel     =         kdel
kdtime    Control   "dtime", 20
gkdtime   =         30+kdtime*870
krev      Control   "rev", 21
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
