<Cabbage>
form caption("Build an additive synthesizer 2") size(742, 292), colour(20, 22, 42), pluginId("Qq9a")
label bounds(14, 12, 460, 20) text("A stack of harmonics") align("left") fontColour(255, 210, 31)
combobox bounds(552, 10, 176, 24) channel("learn") value(1) text("MIDI learn off", "Output Volume", "Spectrum Partials", "Spectrum Slope", "Spectrum Even ones", "Spectrum Stretch", "Envelope Attack", "Envelope Decay", "Envelope High decay", "Envelope Release", "Envelope Touch", "Life Drift", "Life Spread", "Space Chorus", "Space Delay", "Space Delay time", "Space Reverb")
rslider bounds(14, 46, 88, 88) channel("volume") range(0, 1, 0.7, 1, 0.001) text("Volume") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(36, 134, 44, 22) channel("cc_volume") range(0, 127, 1, 1, 1) fontColour(255, 210, 31)
rslider bounds(118, 46, 88, 88) channel("num") range(0, 1, 0.652, 1, 0.001) text("Partials") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(140, 134, 44, 22) channel("cc_num") range(0, 127, 21, 1, 1) fontColour(255, 210, 31)
rslider bounds(222, 46, 88, 88) channel("slope") range(0, 1, 0.4, 1, 0.001) text("Slope") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(244, 134, 44, 22) channel("cc_slope") range(0, 127, 22, 1, 1) fontColour(255, 210, 31)
rslider bounds(326, 46, 88, 88) channel("even") range(0, 1, 1, 1, 0.001) text("Even ones") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(348, 134, 44, 22) channel("cc_even") range(0, 127, 23, 1, 1) fontColour(255, 210, 31)
keyboard bounds(14, 184, 714, 96)
</Cabbage>
<CsoundSynthesizer>
<CsOptions>
-n -d -+rtmidi=NULL -M0
</CsOptions>
<CsInstruments>
; additive-2.csd: A stack of harmonics
; Step 2 of 6: Build an additive synthesizer. Classic style.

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
inum      chnget    "num"
gknum     init      1+inum*23
islope    chnget    "slope"
gkslope   init      islope*3
ieven     chnget    "even"
gkeven    init      ieven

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

; ONE PARTIAL, WHICH CALLS THE NEXT ONE UNTIL ALL ARE PLAYING
          opcode    Partials, a, kii
kcps, inum, imax xin
kamp      =         inum^(-gkslope)   ; THE HIGHER, THE SOFTER
kamp      =         (int(inum) % 2 == 0 ? kamp*gkeven : kamp) ; EVEN HARMONICS HAVE THEIR OWN LEVEL
kfrq      =         kcps*inum
kamp      =         (kfrq > 17000 ? 0 : kamp) ; NOTHING ABOVE THE RANGE
asig      poscil    kamp, kfrq
anext     init      0
          if        inum < imax then
anext     Partials  kcps, inum+1, imax
          endif
asum      =         asig+anext
          xout      asum
          endop

          instr     1                 ; ONE NOTE OF THE KEYBOARD
icps      cpsmidi
iamp      ampmidi   .25
kbend     pchbend                     ; FROM -1 TO 1
kcps      =         icps*semitone(kbend*2) ; TWO SEMITONES UP OR DOWN
asig      Partials  kcps, 1, int(i(gknum))
kenv      madsr     .01, .1, .8, .4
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
knum      Control   "num", 3
gknum     =         1+knum*23
kslope    Control   "slope", 4
gkslope   =         kslope*3
keven     Control   "even", 5
gkeven    =         keven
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
