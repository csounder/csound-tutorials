<Cabbage>
form caption("Build a wavetable and scanned synthesizer 5") size(742, 528), colour(20, 22, 42), pluginId("Exyy")
label bounds(14, 12, 460, 20) text("Three voices, a filter and space") align("left") fontColour(255, 210, 31)
combobox bounds(552, 10, 176, 24) channel("learn") value(1) text("MIDI learn off", "Output Volume", "Wavetable Position", "Wavetable Envelope", "Wavetable Time", "Wavetable LFO", "Wavetable Rate", "Voices Detune", "Voices Kind", "Scanned Stiffness", "Scanned Damping", "Scanned Hit at", "Filter Cutoff", "Filter Resonance", "Envelope Attack", "Envelope Decay", "Envelope Sustain", "Envelope Release", "Space Chorus", "Space Delay", "Space Delay time", "Space Reverb")
rslider bounds(14, 46, 88, 88) channel("volume") range(0, 1, 0.7, 1, 0.001) text("Volume") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(36, 134, 44, 22) channel("cc_volume") range(0, 127, 1, 1, 1) fontColour(255, 210, 31)
rslider bounds(118, 46, 88, 88) channel("pos") range(0, 1, 0.2, 1, 0.001) text("Position") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(140, 134, 44, 22) channel("cc_pos") range(0, 127, 21, 1, 1) fontColour(255, 210, 31)
rslider bounds(222, 46, 88, 88) channel("eamt") range(0, 1, 0.8, 1, 0.001) text("Envelope") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(244, 134, 44, 22) channel("cc_eamt") range(0, 127, 22, 1, 1) fontColour(255, 210, 31)
rslider bounds(326, 46, 88, 88) channel("etime") range(0, 1, 0.659, 1, 0.001) text("Time") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(348, 134, 44, 22) channel("cc_etime") range(0, 127, 23, 1, 1) fontColour(255, 210, 31)
rslider bounds(430, 46, 88, 88) channel("lamt") range(0, 1, 0.15, 1, 0.001) text("LFO") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(452, 134, 44, 22) channel("cc_lamt") range(0, 127, 24, 1, 1) fontColour(255, 210, 31)
rslider bounds(534, 46, 88, 88) channel("lrate") range(0, 1, 0.379, 1, 0.001) text("Rate") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(556, 134, 44, 22) channel("cc_lrate") range(0, 127, 25, 1, 1) fontColour(255, 210, 31)
rslider bounds(638, 46, 88, 88) channel("uni") range(0, 1, 0.3, 1, 0.001) text("Detune") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(660, 134, 44, 22) channel("cc_uni") range(0, 127, 26, 1, 1) fontColour(255, 210, 31)
rslider bounds(14, 164, 88, 88) channel("kind") range(0, 1, 0, 1, 0.001) text("Kind") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(36, 252, 44, 22) channel("cc_kind") range(0, 127, 27, 1, 1) fontColour(255, 210, 31)
rslider bounds(118, 164, 88, 88) channel("stiff") range(0, 1, 0.4, 1, 0.001) text("Stiffness") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(140, 252, 44, 22) channel("cc_stiff") range(0, 127, 28, 1, 1) fontColour(255, 210, 31)
rslider bounds(222, 164, 88, 88) channel("damp") range(0, 1, 0.3, 1, 0.001) text("Damping") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(244, 252, 44, 22) channel("cc_damp") range(0, 127, 14, 1, 1) fontColour(255, 210, 31)
rslider bounds(326, 164, 88, 88) channel("hit") range(0, 1, 0.278, 1, 0.001) text("Hit at") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(348, 252, 44, 22) channel("cc_hit") range(0, 127, 15, 1, 1) fontColour(255, 210, 31)
rslider bounds(430, 164, 88, 88) channel("cut") range(0, 1, 0.837, 1, 0.001) text("Cutoff") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(452, 252, 44, 22) channel("cc_cut") range(0, 127, 16, 1, 1) fontColour(255, 210, 31)
rslider bounds(534, 164, 88, 88) channel("res") range(0, 1, 0.2, 1, 0.001) text("Resonance") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(556, 252, 44, 22) channel("cc_res") range(0, 127, 17, 1, 1) fontColour(255, 210, 31)
rslider bounds(638, 164, 88, 88) channel("att") range(0, 1, 0.278, 1, 0.001) text("Attack") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(660, 252, 44, 22) channel("cc_att") range(0, 127, 18, 1, 1) fontColour(255, 210, 31)
rslider bounds(14, 282, 88, 88) channel("dec") range(0, 1, 0.596, 1, 0.001) text("Decay") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(36, 370, 44, 22) channel("cc_dec") range(0, 127, 19, 1, 1) fontColour(255, 210, 31)
rslider bounds(118, 282, 88, 88) channel("sus") range(0, 1, 0.6, 1, 0.001) text("Sustain") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(140, 370, 44, 22) channel("cc_sus") range(0, 127, 70, 1, 1) fontColour(255, 210, 31)
rslider bounds(222, 282, 88, 88) channel("rel") range(0, 1, 0.525, 1, 0.001) text("Release") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(244, 370, 44, 22) channel("cc_rel") range(0, 127, 71, 1, 1) fontColour(255, 210, 31)
rslider bounds(326, 282, 88, 88) channel("cho") range(0, 1, 0.3, 1, 0.001) text("Chorus") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(348, 370, 44, 22) channel("cc_cho") range(0, 127, 72, 1, 1) fontColour(255, 210, 31)
rslider bounds(430, 282, 88, 88) channel("del") range(0, 1, 0.15, 1, 0.001) text("Delay") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(452, 370, 44, 22) channel("cc_del") range(0, 127, 73, 1, 1) fontColour(255, 210, 31)
rslider bounds(534, 282, 88, 88) channel("dtime") range(0, 1, 0.368, 1, 0.001) text("Delay time") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(556, 370, 44, 22) channel("cc_dtime") range(0, 127, 74, 1, 1) fontColour(255, 210, 31)
rslider bounds(638, 282, 88, 88) channel("rev") range(0, 1, 0.25, 1, 0.001) text("Reverb") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(660, 370, 44, 22) channel("cc_rev") range(0, 127, 75, 1, 1) fontColour(255, 210, 31)
keyboard bounds(14, 420, 714, 96)
</Cabbage>
<CsoundSynthesizer>
<CsOptions>
-n -d -+rtmidi=NULL -M0
</CsOptions>
<CsInstruments>
; wavetable-5.csd: Three voices, a filter and space
; Step 5 of 5: Build a wavetable and scanned synthesizer. Classic style.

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
ipos      chnget    "pos"
gkpos     init      ipos
ieamt     chnget    "eamt"
gkeamt    init      -1+ieamt*2
ietime    chnget    "etime"
gketime   init      0.02*500^ietime
ilamt     chnget    "lamt"
gklamt    init      ilamt
ilrate    chnget    "lrate"
gklrate   init      0.05*240^ilrate
iuni      chnget    "uni"
gkuni     init      iuni*40
ikind     chnget    "kind"
gkkind    init      int(ikind*1+.5)
istiff    chnget    "stiff"
gkstiff   init      istiff
idamp     chnget    "damp"
gkdamp    init      idamp
ihit      chnget    "hit"
gkhit     init      0.05+ihit*0.9
icut      chnget    "cut"
gkcut     init      100*160^icut
ires      chnget    "res"
gkres     init      ires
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

; THE FUNCTION TABLES
; EIGHT FRAMES OF ONE WAVETABLE, FROM SOFT TO WILD
giw1      ftgen     1, 0, 4096, 10, 1
giw2      ftgen     2, 0, 4096, 10, 1, .5, .2, .1
giw3      ftgen     3, 0, 4096, 10, 1, .6, .5, .4, .3, .2, .1
giw4      ftgen     4, 0, 4096, 10, 1, .2, .8, .1, .6, .1, .4, .1, .3
giw5      ftgen     5, 0, 4096, 10, .8, .1, .2, .9, .7, .2, .1, .3, .5, .3
giw6      ftgen     6, 0, 4096, 10, .6, 0, 0, .3, .2, .8, .9, .6, .2, .1, .3, .4
giw7      ftgen     7, 0, 4096, 10, .5, 0, .2, 0, 0, .1, .3, .5, .8, .9, .7, .4, .2
giw8      ftgen     8, 0, 4096, 10, .4, 0, 0, .3, 0, 0, 0, .4, 0, 0, .5, .6, .7, .8, .7, .6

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

; READS BETWEEN TWO FRAMES OF THE WAVETABLE
          opcode    Frames, a, kk
kcps, kpos xin
kf        limit     kpos*7, 0, 6.999
keven     =         2*int((kf+1)/2)   ; THE NEAREST FRAME WITH AN EVEN NUMBER
kodd      =         2*int(kf/2)+1     ; AND THE NEAREST ODD ONE
kmix      =         abs(kf-keven)     ; HOW FAR WE ARE FROM THE EVEN ONE
aeven     oscilikt  1, kcps, keven+1
aodd      oscilikt  1, kcps, kodd+1
aout      =         aeven*(1-kmix)+aodd*kmix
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
          if        i(gkkind) == 1 then
ihit      =         int(i(gkhit)*127)
ipos      ftgentmp  0, 0, 128, -7, 0, ihit, 1, 128-ihit, 0
imass     ftgentmp  0, 0, 128, -7, 1, 128, 1
istif     ftgentmp  0, 0, 128, -7, 0, 64, .02+i(gkstiff)^2*.6, 64, 0
idamp     ftgentmp  0, 0, 128, -7, 1-i(gkdamp)^2*.02, 128, 1-i(gkdamp)^2*.02
ivel      ftgentmp  0, 0, 128, -7, 0, 128, 0
aL        scantable 1, kcps, ipos, imass, istif, idamp, ivel
aL        dcblock2  aL
aR        delay     aL, .009
          else
kpenv     expsegr   1, i(gketime), .01, .1, .01
klfo      poscil    gklamt*.5, gklrate
kpos      =         gkpos+gkeamt*kpenv+klfo ; KNOB, ENVELOPE AND LFO
kpos      mirror    kpos, 0, 1        ; TURN AROUND AT THE ENDS
a1        Frames    kcps, kpos
a2        Frames    kcps*cent(gkuni), kpos*.93
a3        Frames    kcps*cent(-gkuni), 1-(1-kpos)*.93
aL        =         a1+a2*.9
aR        =         a1+a3*.9
          endif
aL        moogladder aL, gkcut, gkres*.9
aR        moogladder aR, gkcut, gkres*.9
kenv      madsr     i(gkatt), i(gkdec), i(gksus), i(gkrel)
gaL       =         gaL+aL*kenv*iamp*.8
gaR       =         gaR+aR*kenv*iamp*.8
          endin

          instr     90                ; READS THE MIDI CONTROLLERS
kstatus, kchan, kdata1, kdata2 midiin
gknewcc   =         (kstatus == 176 ? 1 : 0)
gkcc      =         kdata1
gkccval   =         kdata2
kvolume   Control   "volume", 2
gkvolume  =         kvolume
kpos      Control   "pos", 3
gkpos     =         kpos
keamt     Control   "eamt", 4
gkeamt    =         -1+keamt*2
ketime    Control   "etime", 5
gketime   =         0.02*500^ketime
klamt     Control   "lamt", 6
gklamt    =         klamt
klrate    Control   "lrate", 7
gklrate   =         0.05*240^klrate
kuni      Control   "uni", 8
gkuni     =         kuni*40
kkind     Control   "kind", 9
gkkind    =         int(kkind*1+.5)
kstiff    Control   "stiff", 10
gkstiff   =         kstiff
kdamp     Control   "damp", 11
gkdamp    =         kdamp
khit      Control   "hit", 12
gkhit     =         0.05+khit*0.9
kcut      Control   "cut", 13
gkcut     =         100*160^kcut
kres      Control   "res", 14
gkres     =         kres
katt      Control   "att", 15
gkatt     =         0.001*4000^katt
kdec      Control   "dec", 16
gkdec     =         0.02*300^kdec
ksus      Control   "sus", 17
gksus     =         ksus
krel      Control   "rel", 18
gkrel     =         0.02*300^krel
kcho      Control   "cho", 19
gkcho     =         kcho
kdel      Control   "del", 20
gkdel     =         kdel
kdtime    Control   "dtime", 21
gkdtime   =         30+kdtime*870
krev      Control   "rev", 22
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
