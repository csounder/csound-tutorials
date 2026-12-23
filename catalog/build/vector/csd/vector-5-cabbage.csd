<Cabbage>
form caption("Build a vector synthesizer 5") size(742, 646), colour(20, 22, 42), pluginId("G98g")
label bounds(14, 12, 460, 20) text("Two walkers, a filter and space") align("left") fontColour(255, 210, 31)
combobox bounds(552, 10, 176, 24) channel("learn") value(1) text("MIDI learn off", "Output Volume", "Joystick X", "Joystick Y", "Waves A, left front", "Waves B, right front", "Waves C, left back", "Waves D, right back", "Waves Detune", "Walk Path", "Walk Speed", "Walk Size", "Walk envelope Start X", "Walk envelope Start Y", "Walk envelope Time", "Filter Cutoff", "Filter Resonance", "Envelope Attack", "Envelope Release", "Space Chorus", "Space Delay", "Space Delay time", "Space Reverb")
rslider bounds(14, 46, 88, 88) channel("volume") range(0, 1, 0.7, 1, 0.001) text("Volume") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(36, 134, 44, 22) channel("cc_volume") range(0, 127, 1, 1, 1) fontColour(255, 210, 31)
rslider bounds(118, 46, 88, 88) channel("x") range(0, 1, 0.5, 1, 0.001) text("X") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(140, 134, 44, 22) channel("cc_x") range(0, 127, 21, 1, 1) fontColour(255, 210, 31)
rslider bounds(222, 46, 88, 88) channel("y") range(0, 1, 0.5, 1, 0.001) text("Y") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(244, 134, 44, 22) channel("cc_y") range(0, 127, 22, 1, 1) fontColour(255, 210, 31)
rslider bounds(326, 46, 88, 88) channel("wa") range(0, 1, 0, 1, 0.001) text("A, left front") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(348, 134, 44, 22) channel("cc_wa") range(0, 127, 23, 1, 1) fontColour(255, 210, 31)
rslider bounds(430, 46, 88, 88) channel("wb") range(0, 1, 0.143, 1, 0.001) text("B, right front") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(452, 134, 44, 22) channel("cc_wb") range(0, 127, 24, 1, 1) fontColour(255, 210, 31)
rslider bounds(534, 46, 88, 88) channel("wc") range(0, 1, 0.714, 1, 0.001) text("C, left back") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(556, 134, 44, 22) channel("cc_wc") range(0, 127, 25, 1, 1) fontColour(255, 210, 31)
rslider bounds(638, 46, 88, 88) channel("wd") range(0, 1, 0.571, 1, 0.001) text("D, right back") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(660, 134, 44, 22) channel("cc_wd") range(0, 127, 26, 1, 1) fontColour(255, 210, 31)
rslider bounds(14, 164, 88, 88) channel("det") range(0, 1, 0.28, 1, 0.001) text("Detune") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(36, 252, 44, 22) channel("cc_det") range(0, 127, 27, 1, 1) fontColour(255, 210, 31)
rslider bounds(118, 164, 88, 88) channel("path") range(0, 1, 0, 1, 0.001) text("Path") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(140, 252, 44, 22) channel("cc_path") range(0, 127, 28, 1, 1) fontColour(255, 210, 31)
rslider bounds(222, 164, 88, 88) channel("lrate") range(0, 1, 0.384, 1, 0.001) text("Speed") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(244, 252, 44, 22) channel("cc_lrate") range(0, 127, 14, 1, 1) fontColour(255, 210, 31)
rslider bounds(326, 164, 88, 88) channel("lsize") range(0, 1, 0.6, 1, 0.001) text("Size") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(348, 252, 44, 22) channel("cc_lsize") range(0, 127, 15, 1, 1) fontColour(255, 210, 31)
rslider bounds(430, 164, 88, 88) channel("x0") range(0, 1, 1, 1, 0.001) text("Start X") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(452, 252, 44, 22) channel("cc_x0") range(0, 127, 16, 1, 1) fontColour(255, 210, 31)
rslider bounds(534, 164, 88, 88) channel("y0") range(0, 1, 0, 1, 0.001) text("Start Y") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(556, 252, 44, 22) channel("cc_y0") range(0, 127, 17, 1, 1) fontColour(255, 210, 31)
rslider bounds(638, 164, 88, 88) channel("wtime") range(0, 1, 0.629, 1, 0.001) text("Time") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(660, 252, 44, 22) channel("cc_wtime") range(0, 127, 18, 1, 1) fontColour(255, 210, 31)
rslider bounds(14, 282, 88, 88) channel("cut") range(0, 1, 0.807, 1, 0.001) text("Cutoff") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(36, 370, 44, 22) channel("cc_cut") range(0, 127, 19, 1, 1) fontColour(255, 210, 31)
rslider bounds(118, 282, 88, 88) channel("res") range(0, 1, 0.2, 1, 0.001) text("Resonance") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(140, 370, 44, 22) channel("cc_res") range(0, 127, 70, 1, 1) fontColour(255, 210, 31)
rslider bounds(222, 282, 88, 88) channel("att") range(0, 1, 0.423, 1, 0.001) text("Attack") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(244, 370, 44, 22) channel("cc_att") range(0, 127, 71, 1, 1) fontColour(255, 210, 31)
rslider bounds(326, 282, 88, 88) channel("rel") range(0, 1, 0.647, 1, 0.001) text("Release") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(348, 370, 44, 22) channel("cc_rel") range(0, 127, 72, 1, 1) fontColour(255, 210, 31)
rslider bounds(430, 282, 88, 88) channel("cho") range(0, 1, 0.3, 1, 0.001) text("Chorus") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(452, 370, 44, 22) channel("cc_cho") range(0, 127, 73, 1, 1) fontColour(255, 210, 31)
rslider bounds(534, 282, 88, 88) channel("del") range(0, 1, 0.15, 1, 0.001) text("Delay") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(556, 370, 44, 22) channel("cc_del") range(0, 127, 74, 1, 1) fontColour(255, 210, 31)
rslider bounds(638, 282, 88, 88) channel("dtime") range(0, 1, 0.368, 1, 0.001) text("Delay time") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(660, 370, 44, 22) channel("cc_dtime") range(0, 127, 75, 1, 1) fontColour(255, 210, 31)
rslider bounds(14, 400, 88, 88) channel("rev") range(0, 1, 0.25, 1, 0.001) text("Reverb") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(36, 488, 44, 22) channel("cc_rev") range(0, 127, 76, 1, 1) fontColour(255, 210, 31)
keyboard bounds(14, 538, 714, 96)
</Cabbage>
<CsoundSynthesizer>
<CsOptions>
-n -d -+rtmidi=NULL -M0
</CsOptions>
<CsInstruments>
; vector-5.csd: Two walkers, a filter and space
; Step 5 of 5: Build a vector synthesizer. Classic style.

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
ix        chnget    "x"
gkx       init      ix
iy        chnget    "y"
gky       init      iy
iwa       chnget    "wa"
gkwa      init      int(iwa*7+.5)
iwb       chnget    "wb"
gkwb      init      int(iwb*7+.5)
iwc       chnget    "wc"
gkwc      init      int(iwc*7+.5)
iwd       chnget    "wd"
gkwd      init      int(iwd*7+.5)
idet      chnget    "det"
gkdet     init      idet*25
ipath     chnget    "path"
gkpath    init      int(ipath*3+.5)
ilrate    chnget    "lrate"
gklrate   init      0.02*400^ilrate
ilsize    chnget    "lsize"
gklsize   init      ilsize
ix0       chnget    "x0"
gkx0      init      ix0
iy0       chnget    "y0"
gky0      init      iy0
iwtime    chnget    "wtime"
gkwtime   init      0.02*500^iwtime
icut      chnget    "cut"
gkcut     init      100*160^icut
ires      chnget    "res"
gkres     init      ires
iatt      chnget    "att"
gkatt     init      0.002*2000^iatt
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

; THE FUNCTION TABLES
; EIGHT WAVES
giw1      ftgen     1, 0, 8192, 10, 1 ; SINE
giw2      ftgen     2, 0, 8192, 10, 1, .5, .333, .25, .2, .167, .143, .125, .111, .1, .09, .083 ; SAWTOOTH
giw3      ftgen     3, 0, 8192, 10, 1, 0, .333, 0, .2, 0, .143, 0, .111, 0, .09 ; SQUARE
giw4      ftgen     4, 0, 8192, 10, 1, .8, 0, .6, 0, 0, 0, .5 ; ORGAN
giw5      ftgen     5, 0, 8192, 10, .3, .5, 1, .6, .2, .1, .1, .3, .4, .2 ; VOICE
giw6      ftgen     6, 0, 8192, 10, 1, 0, 0, .4, 0, 0, .3, 0, 0, 0, 0, .3, 0, 0, 0, .15 ; GLASS
giw7      ftgen     7, 0, 8192, 10, .6, .1, .2, .1, .5, .1, .1, .6, .1, .1, .5, .1, .1, .3 ; DIGITAL
giw8      ftgen     8, 0, 8192, 10, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1 ; PULSE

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

; FOUR WAVES IN THE CORNERS OF A SQUARE
          opcode    Square, a, kkk
kcps, kx, ky xin
kx        limit     kx, 0, 1
ky        limit     ky, 0, 1
aA        poscil    1, kcps*cent(-gkdet), i(gkwa)+1
aB        poscil    1, kcps*cent(gkdet*.4), i(gkwb)+1
aC        poscil    1, kcps*cent(-gkdet*.3), i(gkwc)+1
aD        poscil    1, kcps*cent(gkdet), i(gkwd)+1
aout      =         aA*sqrt((1-kx)*(1-ky))+aB*sqrt(kx*(1-ky))+aC*sqrt((1-kx)*ky)+aD*sqrt(kx*ky)
          xout      aout
          endop

; A WALK AROUND THE POINT THAT YOU CHOSE
          opcode    Walk, kk, i
iph       xin
kph       phasor    gklrate, iph
ka        =         kph*6.2832
          if        gkpath == 0 then  ; CIRCLE
kx        =         cos(ka)
ky        =         sin(ka)
          elseif    gkpath == 1 then  ; FIGURE EIGHT
kx        =         sin(ka)
ky        =         sin(ka*2)
          elseif    gkpath == 2 then  ; LEFT AND RIGHT
kx        =         sin(ka)
ky        =         0
          else                        ; RANDOM
kx        randi     1, gklrate*4, 2
ky        randi     1, gklrate*3.3, 2
          endif
kx        =         gkx+kx*gklsize*.5
ky        =         gky+ky*gklsize*.5
          xout      kx, ky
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
iamp      ampmidi   .25
kbend     pchbend                     ; FROM -1 TO 1
kcps      =         icps*semitone(kbend*2) ; TWO SEMITONES UP OR DOWN
iph       random    0, 1
kxL, kyL  Walk      iph
kxR, kyR  Walk      frac(iph+.5)
khome     linseg    0, i(gkwtime), 1, 1, 1
aL        Square    kcps*cent(3), gkx0+(kxL-gkx0)*khome, gky0+(kyL-gky0)*khome
aR        Square    kcps*cent(-3), gkx0+(kxR-gkx0)*khome, gky0+(kyR-gky0)*khome
aL        moogladder aL, gkcut, gkres*.9
aR        moogladder aR, gkcut, gkres*.9
kenv      madsr     i(gkatt), .1, .9, i(gkrel)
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
kx        Control   "x", 3
gkx       =         kx
ky        Control   "y", 4
gky       =         ky
kwa       Control   "wa", 5
gkwa      =         int(kwa*7+.5)
kwb       Control   "wb", 6
gkwb      =         int(kwb*7+.5)
kwc       Control   "wc", 7
gkwc      =         int(kwc*7+.5)
kwd       Control   "wd", 8
gkwd      =         int(kwd*7+.5)
kdet      Control   "det", 9
gkdet     =         kdet*25
kpath     Control   "path", 10
gkpath    =         int(kpath*3+.5)
klrate    Control   "lrate", 11
gklrate   =         0.02*400^klrate
klsize    Control   "lsize", 12
gklsize   =         klsize
kx0       Control   "x0", 13
gkx0      =         kx0
ky0       Control   "y0", 14
gky0      =         ky0
kwtime    Control   "wtime", 15
gkwtime   =         0.02*500^kwtime
kcut      Control   "cut", 16
gkcut     =         100*160^kcut
kres      Control   "res", 17
gkres     =         kres
katt      Control   "att", 18
gkatt     =         0.002*2000^katt
krel      Control   "rel", 19
gkrel     =         0.02*300^krel
kcho      Control   "cho", 20
gkcho     =         kcho
kdel      Control   "del", 21
gkdel     =         kdel
kdtime    Control   "dtime", 22
gkdtime   =         30+kdtime*870
krev      Control   "rev", 23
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
