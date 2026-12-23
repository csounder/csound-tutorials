<Cabbage>
form caption("Build a wavetable and scanned synthesizer 2") size(742, 292), colour(20, 22, 42), pluginId("Y4wo")
label bounds(14, 12, 460, 20) text("Move through eight waves") align("left") fontColour(255, 210, 31)
combobox bounds(552, 10, 176, 24) channel("learn") value(1) text("MIDI learn off", "Output Volume", "Wavetable Position", "Wavetable Envelope", "Wavetable Time", "Wavetable LFO", "Wavetable Rate", "Voices Detune", "Voices Kind", "Scanned Stiffness", "Scanned Damping", "Scanned Hit at", "Filter Cutoff", "Filter Resonance", "Envelope Attack", "Envelope Decay", "Envelope Sustain", "Envelope Release", "Space Chorus", "Space Delay", "Space Delay time", "Space Reverb")
rslider bounds(14, 46, 88, 88) channel("volume") range(0, 1, 0.7, 1, 0.001) text("Volume") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(36, 134, 44, 22) channel("cc_volume") range(0, 127, 1, 1, 1) fontColour(255, 210, 31)
rslider bounds(118, 46, 88, 88) channel("pos") range(0, 1, 0.2, 1, 0.001) text("Position") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(140, 134, 44, 22) channel("cc_pos") range(0, 127, 21, 1, 1) fontColour(255, 210, 31)
keyboard bounds(14, 184, 714, 96)
</Cabbage>
<CsoundSynthesizer>
<CsOptions>
-n -d -+rtmidi=NULL -M0
</CsOptions>
<CsInstruments>
; wavetable-2.csd: Move through eight waves
; Step 2 of 5: Build a wavetable and scanned synthesizer. Classic style.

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
asig      Frames    kcps, gkpos
kenv      madsr     .01, .2, .8, .3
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
