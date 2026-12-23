<Cabbage>
form caption("Build an FM synthesizer 4") size(742, 410), colour(20, 22, 42), pluginId("Milz")
label bounds(14, 12, 460, 20) text("Feedback") align("left") fontColour(255, 210, 31)
combobox bounds(552, 10, 176, 24) channel("learn") value(1) text("MIDI learn off", "Output Volume", "Operator 2 Ratio", "Operator 2 Fine", "Operator 2 Index", "Operator 2 Decay", "Operator 2 Sustain", "Operator 2 Touch", "Operator 2 Feedback", "Four operators Algorithm", "Four operators Ratio 3", "Four operators Ratio 4", "Four operators Index 4", "Four operators Decay 4", "Envelope Attack", "Envelope Decay", "Envelope Sustain", "Envelope Release", "Life Vibrato", "Life Detune", "Space Chorus", "Space Delay", "Space Delay time", "Space Reverb")
rslider bounds(14, 46, 88, 88) channel("volume") range(0, 1, 0.7, 1, 0.001) text("Volume") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(36, 134, 44, 22) channel("cc_volume") range(0, 127, 1, 1, 1) fontColour(255, 210, 31)
rslider bounds(118, 46, 88, 88) channel("ratio") range(0, 1, 0.037, 1, 0.001) text("Ratio") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(140, 134, 44, 22) channel("cc_ratio") range(0, 127, 21, 1, 1) fontColour(255, 210, 31)
rslider bounds(222, 46, 88, 88) channel("fine") range(0, 1, 0.5, 1, 0.001) text("Fine") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(244, 134, 44, 22) channel("cc_fine") range(0, 127, 22, 1, 1) fontColour(255, 210, 31)
rslider bounds(326, 46, 88, 88) channel("index") range(0, 1, 0.333, 1, 0.001) text("Index") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(348, 134, 44, 22) channel("cc_index") range(0, 127, 23, 1, 1) fontColour(255, 210, 31)
rslider bounds(430, 46, 88, 88) channel("md") range(0, 1, 0.683, 1, 0.001) text("Decay") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(452, 134, 44, 22) channel("cc_md") range(0, 127, 24, 1, 1) fontColour(255, 210, 31)
rslider bounds(534, 46, 88, 88) channel("ms") range(0, 1, 0.2, 1, 0.001) text("Sustain") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(556, 134, 44, 22) channel("cc_ms") range(0, 127, 25, 1, 1) fontColour(255, 210, 31)
rslider bounds(638, 46, 88, 88) channel("touch") range(0, 1, 0.7, 1, 0.001) text("Touch") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(660, 134, 44, 22) channel("cc_touch") range(0, 127, 26, 1, 1) fontColour(255, 210, 31)
rslider bounds(14, 164, 88, 88) channel("fb") range(0, 1, 0, 1, 0.001) text("Feedback") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(36, 252, 44, 22) channel("cc_fb") range(0, 127, 27, 1, 1) fontColour(255, 210, 31)
rslider bounds(118, 164, 88, 88) channel("att") range(0, 1, 0.1, 1, 0.001) text("Attack") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(140, 252, 44, 22) channel("cc_att") range(0, 127, 18, 1, 1) fontColour(255, 210, 31)
rslider bounds(222, 164, 88, 88) channel("dec") range(0, 1, 0.827, 1, 0.001) text("Decay") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(244, 252, 44, 22) channel("cc_dec") range(0, 127, 19, 1, 1) fontColour(255, 210, 31)
rslider bounds(326, 164, 88, 88) channel("sus") range(0, 1, 0.3, 1, 0.001) text("Sustain") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(348, 252, 44, 22) channel("cc_sus") range(0, 127, 70, 1, 1) fontColour(255, 210, 31)
rslider bounds(430, 164, 88, 88) channel("rel") range(0, 1, 0.565, 1, 0.001) text("Release") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(452, 252, 44, 22) channel("cc_rel") range(0, 127, 71, 1, 1) fontColour(255, 210, 31)
keyboard bounds(14, 302, 714, 96)
</Cabbage>
<CsoundSynthesizer>
<CsOptions>
-n -d -+rtmidi=NULL -M0
</CsOptions>
<CsInstruments>
; fm-4.csd: Feedback
; Step 4 of 6: Build an FM synthesizer. Classic style.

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
iratio    chnget    "ratio"
gkratio   init      0.5+iratio*13.5
ifine     chnget    "fine"
gkfine    init      -0.05+ifine*0.1
iindex    chnget    "index"
gkindex   init      iindex*12
imd       chnget    "md"
gkmd      init      0.02*400^imd
ims       chnget    "ms"
gkms      init      ims
itouch    chnget    "touch"
gktouch   init      itouch
ifb       chnget    "fb"
gkfb      init      ifb
iatt      chnget    "att"
gkatt     init      0.002*1000^iatt
idec      chnget    "dec"
gkdec     init      0.05*200^idec
isus      chnget    "sus"
gksus     init      isus
irel      chnget    "rel"
gkrel     init      0.02*200^irel

; THE FUNCTION TABLES
gisine    ftgen     1, 0, 16384, 10, 1  ; SINE
giratio   ftgen     2, 0, 8, -2, 1, 2, 3, 4, 5, 7, 9, 14 ; THE RATIOS OF OPERATORS 3 AND 4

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

; ONE OPERATOR: A SINE WHOSE PHASE IS MOVED BY ANOTHER SOUND, AND BY ITSELF
          opcode    Oper, a, kak
kcps, apm, kfb xin
          setksmps  1
aprev     init      0
aprev2    init      0
aphs      phasor    kcps
aout      tablei    aphs+(apm+(aprev+aprev2)*.5*kfb)/6.28319, 1, 1, 0, 1
aprev2    =         aprev             ; THE FEEDBACK USES THE MEAN OF THE LAST TWO SAMPLES
aprev     =         aout
          xout      aout
          endop

          instr     1                 ; ONE NOTE OF THE KEYBOARD
icps      cpsmidi
iamp      ampmidi   .3
kbend     pchbend                     ; FROM -1 TO 1
kcps      =         icps*semitone(kbend*2) ; TWO SEMITONES UP OR DOWN
ivel      =         iamp/.3
kmod      =         kcps*(gkratio+gkfine)
kidx      madsr     .002, i(gkmd), i(gkms), .3
kidx      =         kidx*gkindex*(1-gktouch*(1-ivel))
anone     =         0
amod      Oper      kmod, anone, gkfb*1.5
acar      Oper      kcps, amod*kidx, 0
kenv      madsr     i(gkatt), i(gkdec), i(gksus), i(gkrel)
gaL       =         gaL+acar*kenv*iamp
gaR       =         gaR+acar*kenv*iamp
          endin

          instr     90                ; READS THE MIDI CONTROLLERS
kstatus, kchan, kdata1, kdata2 midiin
gknewcc   =         (kstatus == 176 ? 1 : 0)
gkcc      =         kdata1
gkccval   =         kdata2
kvolume   Control   "volume", 2
gkvolume  =         kvolume
kratio    Control   "ratio", 3
gkratio   =         0.5+kratio*13.5
kfine     Control   "fine", 4
gkfine    =         -0.05+kfine*0.1
kindex    Control   "index", 5
gkindex   =         kindex*12
kmd       Control   "md", 6
gkmd      =         0.02*400^kmd
kms       Control   "ms", 7
gkms      =         kms
ktouch    Control   "touch", 8
gktouch   =         ktouch
kfb       Control   "fb", 9
gkfb      =         kfb
katt      Control   "att", 15
gkatt     =         0.002*1000^katt
kdec      Control   "dec", 16
gkdec     =         0.05*200^kdec
ksus      Control   "sus", 17
gksus     =         ksus
krel      Control   "rel", 18
gkrel     =         0.02*200^krel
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
