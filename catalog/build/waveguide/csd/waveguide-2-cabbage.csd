<Cabbage>
form caption("Build a waveguide synthesizer 2") size(742, 292), colour(20, 22, 42), pluginId("Rl5u")
label bounds(14, 12, 460, 20) text("The mean of two samples") align("left") fontColour(255, 210, 31)
combobox bounds(552, 10, 176, 24) channel("learn") value(1) text("MIDI learn off", "Output Volume", "Exciter Excited by", "Exciter Hardness", "Exciter Position", "String Decay", "String Darkness", "String Kind", "String Second string", "String Detune", "Body Body", "Body Size", "Envelope Release", "Space Chorus", "Space Delay", "Space Delay time", "Space Reverb")
rslider bounds(14, 46, 88, 88) channel("volume") range(0, 1, 0.7, 1, 0.001) text("Volume") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(36, 134, 44, 22) channel("cc_volume") range(0, 127, 1, 1, 1) fontColour(255, 210, 31)
rslider bounds(118, 46, 88, 88) channel("dec") range(0, 1, 0.738, 1, 0.001) text("Decay") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(140, 134, 44, 22) channel("cc_dec") range(0, 127, 24, 1, 1) fontColour(255, 210, 31)
rslider bounds(222, 46, 88, 88) channel("dark") range(0, 1, 0.6, 1, 0.001) text("Darkness") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(244, 134, 44, 22) channel("cc_dark") range(0, 127, 25, 1, 1) fontColour(255, 210, 31)
rslider bounds(326, 46, 88, 88) channel("rel") range(0, 1, 0.477, 1, 0.001) text("Release") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(348, 134, 44, 22) channel("cc_rel") range(0, 127, 16, 1, 1) fontColour(255, 210, 31)
keyboard bounds(14, 184, 714, 96)
</Cabbage>
<CsoundSynthesizer>
<CsOptions>
-n -d -+rtmidi=NULL -M0
</CsOptions>
<CsInstruments>
; waveguide-2.csd: The mean of two samples
; Step 2 of 5: Build a waveguide synthesizer. Classic style.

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
idec      chnget    "dec"
gkdec     init      0.1*200^idec
idark     chnget    "dark"
gkdark    init      idark*0.5
irel      chnget    "rel"
gkrel     init      0.02*200^irel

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

; A STRING: A DELAY LINE AS LONG AS ONE PERIOD, WITH A FILTER IN THE LOOP
          opcode    String, a, akkkk
aex, kcps, kdark, kdec, ksign xin
          setksmps  1                 ; THE LOOP MUST WORK SAMPLE BY SAMPLE
alast     init      0
kfb       =         .001^(1/(kcps*kdec)) ; WHAT IS LEFT AFTER ONE ROUND
abuf      delayr    .06
aend      deltap3   1/kcps-kdark/sr   ; THE FILTER TAKES A PART OF A SAMPLE TOO
aloop     =         aend*(1-kdark)+alast*kdark ; THE MEAN OF TWO SAMPLES
alast     =         aend
          delayw    aex+aloop*kfb*ksign
          xout      aend
          endop

          instr     1                 ; ONE NOTE OF THE KEYBOARD
icps      cpsmidi
iamp      ampmidi   .5
kbend     pchbend                     ; FROM -1 TO 1
kcps      =         icps*semitone(kbend*2) ; TWO SEMITONES UP OR DOWN
aburst    rand      1, 2
kburst    linseg    1, 1/icps, 1, .0001, 0, 1, 0
astr      String    aburst*kburst*.5, kcps, gkdark, gkdec, 1
kenv      madsr     .001, .1, 1, i(gkrel)
gaL       =         gaL+astr*kenv*iamp
gaR       =         gaR+astr*kenv*iamp
          endin

          instr     90                ; READS THE MIDI CONTROLLERS
kstatus, kchan, kdata1, kdata2 midiin
gknewcc   =         (kstatus == 176 ? 1 : 0)
gkcc      =         kdata1
gkccval   =         kdata2
kvolume   Control   "volume", 2
gkvolume  =         kvolume
kdec      Control   "dec", 6
gkdec     =         0.1*200^kdec
kdark     Control   "dark", 7
gkdark    =         kdark*0.5
krel      Control   "rel", 13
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
