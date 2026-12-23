<Cabbage>
form caption("Build a phase distortion synthesizer 2") size(742, 292), colour(20, 22, 42), pluginId("Jpr9")
label bounds(14, 12, 460, 20) text("An envelope for the bend") align("left") fontColour(255, 210, 31)
combobox bounds(552, 10, 176, 24) channel("learn") value(1) text("MIDI learn off", "Output Volume", "Line Wave", "Line Bend", "Line Time", "Line Stays at", "Line Peak", "Feedback Feedback", "Feedback By key", "Voices Detune", "Envelope Attack", "Envelope Decay", "Envelope Sustain", "Envelope Release", "Space Chorus", "Space Delay", "Space Delay time", "Space Reverb")
rslider bounds(14, 46, 88, 88) channel("volume") range(0, 1, 0.7, 1, 0.001) text("Volume") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(36, 134, 44, 22) channel("cc_volume") range(0, 127, 1, 1, 1) fontColour(255, 210, 31)
rslider bounds(118, 46, 88, 88) channel("bend") range(0, 1, 0.8, 1, 0.001) text("Bend") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(140, 134, 44, 22) channel("cc_bend") range(0, 127, 22, 1, 1) fontColour(255, 210, 31)
rslider bounds(222, 46, 88, 88) channel("btime") range(0, 1, 0.568, 1, 0.001) text("Time") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(244, 134, 44, 22) channel("cc_btime") range(0, 127, 23, 1, 1) fontColour(255, 210, 31)
rslider bounds(326, 46, 88, 88) channel("bsus") range(0, 1, 0.2, 1, 0.001) text("Stays at") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(348, 134, 44, 22) channel("cc_bsus") range(0, 127, 24, 1, 1) fontColour(255, 210, 31)
rslider bounds(430, 46, 88, 88) channel("peak") range(0, 1, 0.333, 1, 0.001) text("Peak") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(452, 134, 44, 22) channel("cc_peak") range(0, 127, 25, 1, 1) fontColour(255, 210, 31)
keyboard bounds(14, 184, 714, 96)
</Cabbage>
<CsoundSynthesizer>
<CsOptions>
-n -d -+rtmidi=NULL -M0
</CsOptions>
<CsInstruments>
; phase-2.csd: An envelope for the bend
; Step 2 of 5: Build a phase distortion synthesizer. Classic style.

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
ibend     chnget    "bend"
gkbend    init      ibend
ibtime    chnget    "btime"
gkbtime   init      0.02*400^ibtime
ibsus     chnget    "bsus"
gkbsus    init      ibsus
ipeak     chnget    "peak"
gkpeak    init      1+ipeak*15

; THE FUNCTION TABLES
gicos     ftgen     1, 0, 16384, 11, 1 ; ONE PERIOD OF A COSINE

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

; ONE LINE OF A PHASE DISTORTION SYNTHESIZER
          opcode    Line, a, kki
kcps, kbend, iwave xin
aph       phasor    kcps
          if        iwave == 0 then   ; SAW
abent     pdhalf    aph, -kbend*.96
aout      tablei    abent, 1, 1, 0, 1
          elseif    iwave == 1 then   ; PULSE: FAST, WAIT, FAST, WAIT
abent     pdclip    aph, kbend*.96, 0
aout      tablei    abent, 1, 1, 0, 1
          else                        ; RESONANT: A FASTER COSINE THAT FADES IN EVERY PERIOD
ares      =         cos(aph*6.28318*(1+kbend*(gkpeak-1)))
aout      =         1-(1-ares)*(1-aph)
          endif
aout      dcblock2  aout
          xout      aout
          endop

          instr     1                 ; ONE NOTE OF THE KEYBOARD
icps      cpsmidi
iamp      ampmidi   .3
kbend     pchbend                     ; FROM -1 TO 1
kcps      =         icps*semitone(kbend*2) ; TWO SEMITONES UP OR DOWN
kb        expsegr   1, i(gkbtime), .001, .1, .001
kbend     =         gkbend*(gkbsus+(1-gkbsus)*kb) ; THE BEND FALLS LIKE A FILTER ENVELOPE
asig      Line      kcps, kbend, 0
kenv      madsr     .01, .2, .8, .3
gaL       =         gaL+asig*kenv*iamp
gaR       =         gaR+asig*kenv*iamp
          endin

          instr     90                ; READS THE MIDI CONTROLLERS
kstatus, kchan, kdata1, kdata2 midiin
gknewcc   =         (kstatus == 176 ? 1 : 0)
gkcc      =         kdata1
gkccval   =         kdata2
kvolume   Control   "volume", 2
gkvolume  =         kvolume
kbend     Control   "bend", 4
gkbend    =         kbend
kbtime    Control   "btime", 5
gkbtime   =         0.02*400^kbtime
kbsus     Control   "bsus", 6
gkbsus    =         kbsus
kpeak     Control   "peak", 7
gkpeak    =         1+kpeak*15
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
