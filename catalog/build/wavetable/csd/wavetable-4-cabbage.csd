<Cabbage>
form caption("Build a wavetable and scanned synthesizer 4") size(742, 410), colour(20, 22, 42), pluginId("F3dh")
label bounds(14, 12, 460, 20) text("A string that is the wave") align("left") fontColour(255, 210, 31)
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
rslider bounds(638, 46, 88, 88) channel("kind") range(0, 1, 0, 1, 0.001) text("Kind") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(660, 134, 44, 22) channel("cc_kind") range(0, 127, 27, 1, 1) fontColour(255, 210, 31)
rslider bounds(14, 164, 88, 88) channel("stiff") range(0, 1, 0.4, 1, 0.001) text("Stiffness") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(36, 252, 44, 22) channel("cc_stiff") range(0, 127, 28, 1, 1) fontColour(255, 210, 31)
rslider bounds(118, 164, 88, 88) channel("damp") range(0, 1, 0.3, 1, 0.001) text("Damping") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(140, 252, 44, 22) channel("cc_damp") range(0, 127, 14, 1, 1) fontColour(255, 210, 31)
rslider bounds(222, 164, 88, 88) channel("hit") range(0, 1, 0.278, 1, 0.001) text("Hit at") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(244, 252, 44, 22) channel("cc_hit") range(0, 127, 15, 1, 1) fontColour(255, 210, 31)
rslider bounds(326, 164, 88, 88) channel("att") range(0, 1, 0.278, 1, 0.001) text("Attack") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(348, 252, 44, 22) channel("cc_att") range(0, 127, 18, 1, 1) fontColour(255, 210, 31)
rslider bounds(430, 164, 88, 88) channel("dec") range(0, 1, 0.596, 1, 0.001) text("Decay") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(452, 252, 44, 22) channel("cc_dec") range(0, 127, 19, 1, 1) fontColour(255, 210, 31)
rslider bounds(534, 164, 88, 88) channel("sus") range(0, 1, 0.6, 1, 0.001) text("Sustain") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(556, 252, 44, 22) channel("cc_sus") range(0, 127, 70, 1, 1) fontColour(255, 210, 31)
rslider bounds(638, 164, 88, 88) channel("rel") range(0, 1, 0.525, 1, 0.001) text("Release") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(660, 252, 44, 22) channel("cc_rel") range(0, 127, 71, 1, 1) fontColour(255, 210, 31)
keyboard bounds(14, 302, 714, 96)
</Cabbage>
<CsoundSynthesizer>
<CsOptions>
-n -d -+rtmidi=NULL -M0
</CsOptions>
<CsInstruments>
; wavetable-4.csd: A string that is the wave
; Step 4 of 5: Build a wavetable and scanned synthesizer. Classic style.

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
ikind     chnget    "kind"
gkkind    init      int(ikind*1+.5)
istiff    chnget    "stiff"
gkstiff   init      istiff
idamp     chnget    "damp"
gkdamp    init      idamp
ihit      chnget    "hit"
gkhit     init      0.05+ihit*0.9
iatt      chnget    "att"
gkatt     init      0.001*4000^iatt
idec      chnget    "dec"
gkdec     init      0.02*300^idec
isus      chnget    "sus"
gksus     init      isus
irel      chnget    "rel"
gkrel     init      0.02*300^irel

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

          instr     1                 ; ONE NOTE OF THE KEYBOARD
icps      cpsmidi
iamp      ampmidi   .35
kbend     pchbend                     ; FROM -1 TO 1
kcps      =         icps*semitone(kbend*2) ; TWO SEMITONES UP OR DOWN
          if        i(gkkind) == 1 then
ihit      =         int(i(gkhit)*127)
ipos      ftgentmp  0, 0, 128, -7, 0, ihit, 1, 128-ihit, 0 ; WHERE THE STRING IS PULLED
imass     ftgentmp  0, 0, 128, -7, 1, 128, 1
istif     ftgentmp  0, 0, 128, -7, 0, 64, .02+i(gkstiff)^2*.6, 64, 0
idamp     ftgentmp  0, 0, 128, -7, 1-i(gkdamp)^2*.02, 128, 1-i(gkdamp)^2*.02
ivel      ftgentmp  0, 0, 128, -7, 0, 128, 0
asig      scantable 1, kcps, ipos, imass, istif, idamp, ivel
asig      dcblock2  asig
          else
kpenv     expsegr   1, i(gketime), .01, .1, .01
klfo      poscil    gklamt*.5, gklrate
kpos      =         gkpos+gkeamt*kpenv+klfo ; KNOB, ENVELOPE AND LFO
kpos      mirror    kpos, 0, 1        ; TURN AROUND AT THE ENDS
asig      Frames    kcps, kpos
          endif
kenv      madsr     i(gkatt), i(gkdec), i(gksus), i(gkrel)
gaL       =         gaL+asig*kenv*iamp*.6
gaR       =         gaR+asig*kenv*iamp*.6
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
kkind     Control   "kind", 9
gkkind    =         int(kkind*1+.5)
kstiff    Control   "stiff", 10
gkstiff   =         kstiff
kdamp     Control   "damp", 11
gkdamp    =         kdamp
khit      Control   "hit", 12
gkhit     =         0.05+khit*0.9
katt      Control   "att", 15
gkatt     =         0.001*4000^katt
kdec      Control   "dec", 16
gkdec     =         0.02*300^kdec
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
