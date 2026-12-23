<Cabbage>
form caption("Build a West Coast synthesizer 4") size(742, 410), colour(20, 22, 42), pluginId("Ld4o")
label bounds(14, 12, 460, 20) text("A complex oscillator") align("left") fontColour(255, 210, 31)
combobox bounds(552, 10, 176, 24) channel("learn") value(1) text("MIDI learn off", "Output Volume", "Timbre Fold", "Timbre Symmetry", "Timbre Envelope", "Modulation Ratio", "Modulation FM", "Modulation Ring", "Gate Strike", "Gate Decay", "Gate Hold", "Chance Uncertainty", "Chance Speed", "Gate Release", "Space Chorus", "Space Delay", "Space Delay time", "Space Reverb")
rslider bounds(14, 46, 88, 88) channel("volume") range(0, 1, 0.7, 1, 0.001) text("Volume") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(36, 134, 44, 22) channel("cc_volume") range(0, 127, 1, 1, 1) fontColour(255, 210, 31)
rslider bounds(118, 46, 88, 88) channel("fold") range(0, 1, 0.4, 1, 0.001) text("Fold") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(140, 134, 44, 22) channel("cc_fold") range(0, 127, 21, 1, 1) fontColour(255, 210, 31)
rslider bounds(222, 46, 88, 88) channel("sym") range(0, 1, 0.575, 1, 0.001) text("Symmetry") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(244, 134, 44, 22) channel("cc_sym") range(0, 127, 22, 1, 1) fontColour(255, 210, 31)
rslider bounds(326, 46, 88, 88) channel("fenv") range(0, 1, 0.4, 1, 0.001) text("Envelope") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(348, 134, 44, 22) channel("cc_fenv") range(0, 127, 23, 1, 1) fontColour(255, 210, 31)
rslider bounds(430, 46, 88, 88) channel("ratio") range(0, 1, 0.161, 1, 0.001) text("Ratio") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(452, 134, 44, 22) channel("cc_ratio") range(0, 127, 24, 1, 1) fontColour(255, 210, 31)
rslider bounds(534, 46, 88, 88) channel("fmi") range(0, 1, 0.1, 1, 0.001) text("FM") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(556, 134, 44, 22) channel("cc_fmi") range(0, 127, 25, 1, 1) fontColour(255, 210, 31)
rslider bounds(638, 46, 88, 88) channel("ami") range(0, 1, 0, 1, 0.001) text("Ring") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(660, 134, 44, 22) channel("cc_ami") range(0, 127, 26, 1, 1) fontColour(255, 210, 31)
rslider bounds(14, 164, 88, 88) channel("strike") range(0, 1, 0.889, 1, 0.001) text("Strike") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(36, 252, 44, 22) channel("cc_strike") range(0, 127, 27, 1, 1) fontColour(255, 210, 31)
rslider bounds(118, 164, 88, 88) channel("ldec") range(0, 1, 0.54, 1, 0.001) text("Decay") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(140, 252, 44, 22) channel("cc_ldec") range(0, 127, 28, 1, 1) fontColour(255, 210, 31)
rslider bounds(222, 164, 88, 88) channel("held") range(0, 1, 0.1, 1, 0.001) text("Hold") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(244, 252, 44, 22) channel("cc_held") range(0, 127, 14, 1, 1) fontColour(255, 210, 31)
rslider bounds(326, 164, 88, 88) channel("rel") range(0, 1, 0.5, 1, 0.001) text("Release") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(348, 252, 44, 22) channel("cc_rel") range(0, 127, 17, 1, 1) fontColour(255, 210, 31)
keyboard bounds(14, 302, 714, 96)
</Cabbage>
<CsoundSynthesizer>
<CsOptions>
-n -d -+rtmidi=NULL -M0
</CsOptions>
<CsInstruments>
; westcoast-4.csd: A complex oscillator
; Step 4 of 5: Build a West Coast synthesizer. Classic style.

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
ifold     chnget    "fold"
gkfold    init      ifold
isym      chnget    "sym"
gksym     init      -1+isym*2
ifenv     chnget    "fenv"
gkfenv    init      ifenv
iratio    chnget    "ratio"
gkratio   init      0.25+iratio*7.75
ifmi      chnget    "fmi"
gkfmi     init      ifmi
iami      chnget    "ami"
gkami     init      iami
istrike   chnget    "strike"
gkstrike  init      0.1+istrike*0.9
ildec     chnget    "ldec"
gkldec    init      0.05*100^ildec
iheld     chnget    "held"
gkheld    init      iheld
irel      chnget    "rel"
gkrel     init      0.05*100^irel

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

; A SMOOTH FOLDER: THE SINE OF A SINE
          opcode    Folder, a, akk
ain, kfold, ksym xin
aout      =         sin((ain+ksym)*(1.57+kfold*9))
aout      dcblock2  aout
          xout      aout
          endop

; A LOW-PASS GATE: LOUDNESS AND BRIGHTNESS FALL TOGETHER
          opcode    Gate, a, aki
ain, kctl, ivel xin
klag      portk     kctl, .004        ; THE LAMP IN THE VACTROL IS NOT FAST
kcf       =         60+11000*(klag^2.2)*(.4+.6*ivel)
a1        tone      ain, kcf
aout      tone      a1, kcf*1.5
aout      =         aout*sqrt(klag)
          xout      aout
          endop

          instr     1                 ; ONE NOTE OF THE KEYBOARD
icps      cpsmidi
iamp      ampmidi   .4
kbend     pchbend                     ; FROM -1 TO 1
kcps      =         icps*semitone(kbend*2) ; TWO SEMITONES UP OR DOWN
ivel      =         iamp/.4
kstr      expsegr   1, i(gkldec), .02, i(gkrel), .001
kgate     linsegr   1, 1, 1, i(gkrel), 0
kctl      =         gkstrike*(gkheld*kgate+(1-gkheld)*kstr)
amod      poscil    1, kcps*gkratio   ; THE MODULATION OSCILLATOR
asine     poscil    1, kcps*(1+a(gkfmi)*2*amod)
asine     =         asine*(1-gkami)+asine*amod*gkami
kfold     =         gkfold*(1-gkfenv)+gkfold*gkfenv*kctl ; THE STRIKE FOLDS IT TOO
asig      Folder    asine, kfold, gksym
aout      Gate      asig, kctl, ivel
gaL       =         gaL+aout*iamp*1.4
gaR       =         gaR+aout*iamp*1.4
          endin

          instr     90                ; READS THE MIDI CONTROLLERS
kstatus, kchan, kdata1, kdata2 midiin
gknewcc   =         (kstatus == 176 ? 1 : 0)
gkcc      =         kdata1
gkccval   =         kdata2
kvolume   Control   "volume", 2
gkvolume  =         kvolume
kfold     Control   "fold", 3
gkfold    =         kfold
ksym      Control   "sym", 4
gksym     =         -1+ksym*2
kfenv     Control   "fenv", 5
gkfenv    =         kfenv
kratio    Control   "ratio", 6
gkratio   =         0.25+kratio*7.75
kfmi      Control   "fmi", 7
gkfmi     =         kfmi
kami      Control   "ami", 8
gkami     =         kami
kstrike   Control   "strike", 9
gkstrike  =         0.1+kstrike*0.9
kldec     Control   "ldec", 10
gkldec    =         0.05*100^kldec
kheld     Control   "held", 11
gkheld    =         kheld
krel      Control   "rel", 14
gkrel     =         0.05*100^krel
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
