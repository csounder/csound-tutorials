<Cabbage>
form caption("Build a phase distortion synthesizer 5") size(742, 528), colour(20, 22, 42), pluginId("Jpge")
label bounds(14, 12, 460, 20) text("Two lines and space") align("left") fontColour(255, 210, 31)
combobox bounds(552, 10, 176, 24) channel("learn") value(1) text("MIDI learn off", "Output Volume", "Line Wave", "Line Bend", "Line Time", "Line Stays at", "Line Peak", "Feedback Feedback", "Feedback By key", "Voices Detune", "Envelope Attack", "Envelope Decay", "Envelope Sustain", "Envelope Release", "Space Chorus", "Space Delay", "Space Delay time", "Space Reverb")
rslider bounds(14, 46, 88, 88) channel("volume") range(0, 1, 0.7, 1, 0.001) text("Volume") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(36, 134, 44, 22) channel("cc_volume") range(0, 127, 1, 1, 1) fontColour(255, 210, 31)
rslider bounds(118, 46, 88, 88) channel("wave") range(0, 1, 0, 1, 0.001) text("Wave") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(140, 134, 44, 22) channel("cc_wave") range(0, 127, 21, 1, 1) fontColour(255, 210, 31)
rslider bounds(222, 46, 88, 88) channel("bend") range(0, 1, 0.8, 1, 0.001) text("Bend") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(244, 134, 44, 22) channel("cc_bend") range(0, 127, 22, 1, 1) fontColour(255, 210, 31)
rslider bounds(326, 46, 88, 88) channel("btime") range(0, 1, 0.568, 1, 0.001) text("Time") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(348, 134, 44, 22) channel("cc_btime") range(0, 127, 23, 1, 1) fontColour(255, 210, 31)
rslider bounds(430, 46, 88, 88) channel("bsus") range(0, 1, 0.2, 1, 0.001) text("Stays at") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(452, 134, 44, 22) channel("cc_bsus") range(0, 127, 24, 1, 1) fontColour(255, 210, 31)
rslider bounds(534, 46, 88, 88) channel("peak") range(0, 1, 0.333, 1, 0.001) text("Peak") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(556, 134, 44, 22) channel("cc_peak") range(0, 127, 25, 1, 1) fontColour(255, 210, 31)
rslider bounds(638, 46, 88, 88) channel("fb") range(0, 1, 0, 1, 0.001) text("Feedback") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(660, 134, 44, 22) channel("cc_fb") range(0, 127, 26, 1, 1) fontColour(255, 210, 31)
rslider bounds(14, 164, 88, 88) channel("fbkey") range(0, 1, 0.6, 1, 0.001) text("By key") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(36, 252, 44, 22) channel("cc_fbkey") range(0, 127, 27, 1, 1) fontColour(255, 210, 31)
rslider bounds(118, 164, 88, 88) channel("det") range(0, 1, 0.267, 1, 0.001) text("Detune") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(140, 252, 44, 22) channel("cc_det") range(0, 127, 28, 1, 1) fontColour(255, 210, 31)
rslider bounds(222, 164, 88, 88) channel("att") range(0, 1, 0.278, 1, 0.001) text("Attack") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(244, 252, 44, 22) channel("cc_att") range(0, 127, 14, 1, 1) fontColour(255, 210, 31)
rslider bounds(326, 164, 88, 88) channel("dec") range(0, 1, 0.596, 1, 0.001) text("Decay") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(348, 252, 44, 22) channel("cc_dec") range(0, 127, 15, 1, 1) fontColour(255, 210, 31)
rslider bounds(430, 164, 88, 88) channel("sus") range(0, 1, 0.6, 1, 0.001) text("Sustain") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(452, 252, 44, 22) channel("cc_sus") range(0, 127, 16, 1, 1) fontColour(255, 210, 31)
rslider bounds(534, 164, 88, 88) channel("rel") range(0, 1, 0.525, 1, 0.001) text("Release") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(556, 252, 44, 22) channel("cc_rel") range(0, 127, 17, 1, 1) fontColour(255, 210, 31)
rslider bounds(638, 164, 88, 88) channel("cho") range(0, 1, 0.3, 1, 0.001) text("Chorus") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(660, 252, 44, 22) channel("cc_cho") range(0, 127, 18, 1, 1) fontColour(255, 210, 31)
rslider bounds(14, 282, 88, 88) channel("del") range(0, 1, 0.15, 1, 0.001) text("Delay") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(36, 370, 44, 22) channel("cc_del") range(0, 127, 19, 1, 1) fontColour(255, 210, 31)
rslider bounds(118, 282, 88, 88) channel("dtime") range(0, 1, 0.368, 1, 0.001) text("Delay time") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(140, 370, 44, 22) channel("cc_dtime") range(0, 127, 70, 1, 1) fontColour(255, 210, 31)
rslider bounds(222, 282, 88, 88) channel("rev") range(0, 1, 0.25, 1, 0.001) text("Reverb") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(244, 370, 44, 22) channel("cc_rev") range(0, 127, 71, 1, 1) fontColour(255, 210, 31)
keyboard bounds(14, 420, 714, 96)
</Cabbage>
<CsoundSynthesizer>
<CsOptions>
-n -d -+rtmidi=NULL -M0
</CsOptions>
<CsInstruments>
; phase-5.csd: Two lines and space
; Step 5 of 5: Build a phase distortion synthesizer. Classic style.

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
iwave     chnget    "wave"
gkwave    init      int(iwave*2+.5)
ibend     chnget    "bend"
gkbend    init      ibend
ibtime    chnget    "btime"
gkbtime   init      0.02*400^ibtime
ibsus     chnget    "bsus"
gkbsus    init      ibsus
ipeak     chnget    "peak"
gkpeak    init      1+ipeak*15
ifb       chnget    "fb"
gkfb      init      ifb*1.5
ifbkey    chnget    "fbkey"
gkfbkey   init      ifbkey
idet      chnget    "det"
gkdet     init      idet*30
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

; A SINE THAT LISTENS TO ITSELF
          opcode    Selfish, a, kk
kcps, kfb xin
          setksmps  1
alast     init      0
aold      init      0
aph       phasor    kcps
aout      =         sin(6.28318*aph+kfb*(alast+aold)*.5) ; THE MEAN OF THE LAST TWO SAMPLES KEEPS IT CALM
aold      =         alast
alast     =         aout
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
iamp      ampmidi   .3
kbend     pchbend                     ; FROM -1 TO 1
kcps      =         icps*semitone(kbend*2) ; TWO SEMITONES UP OR DOWN
kb        expsegr   1, i(gkbtime), .001, .1, .001
kbend     =         gkbend*(gkbsus+(1-gkbsus)*kb) ; THE BEND FALLS LIKE A FILTER ENVELOPE
kfb       =         gkfb*(1-gkfbkey*limit((octcps(kcps)-7)*.25, 0, .9))
aself     Selfish   kcps, kfb*(.4+.6*kb)
aone      Line      kcps*cent(-gkdet), kbend, i(gkwave)
atwo      Line      kcps*cent(gkdet), kbend, i(gkwave)
athr      Line      kcps, kbend*.7, 2
aself     =         aself*limit(gkfb*4, 0, 1)*.6
aL        =         aone*.55+atwo*.2+athr*.25+aself
aR        =         atwo*.55+aone*.2+athr*.25+aself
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
kwave     Control   "wave", 3
gkwave    =         int(kwave*2+.5)
kbend     Control   "bend", 4
gkbend    =         kbend
kbtime    Control   "btime", 5
gkbtime   =         0.02*400^kbtime
kbsus     Control   "bsus", 6
gkbsus    =         kbsus
kpeak     Control   "peak", 7
gkpeak    =         1+kpeak*15
kfb       Control   "fb", 8
gkfb      =         kfb*1.5
kfbkey    Control   "fbkey", 9
gkfbkey   =         kfbkey
kdet      Control   "det", 10
gkdet     =         kdet*30
katt      Control   "att", 11
gkatt     =         0.001*4000^katt
kdec      Control   "dec", 12
gkdec     =         0.02*300^kdec
ksus      Control   "sus", 13
gksus     =         ksus
krel      Control   "rel", 14
gkrel     =         0.02*300^krel
kcho      Control   "cho", 15
gkcho     =         kcho
kdel      Control   "del", 16
gkdel     =         kdel
kdtime    Control   "dtime", 17
gkdtime   =         30+kdtime*870
krev      Control   "rev", 18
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
