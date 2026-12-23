<Cabbage>
form caption("Build applause and a roaring crowd 1") size(742, 292), colour(20, 22, 42), pluginId("Amm8")
label bounds(14, 12, 460, 20) text("Eight people") align("left") fontColour(255, 210, 31)
combobox bounds(552, 10, 176, 24) channel("learn") value(1) text("MIDI learn off", "Output Volume", "Crowd People", "Crowd Claps", "Crowd Voices", "Crowd Excited", "Crowd Together", "Crowd Whistles", "Crowd Mood", "Time Rises", "Time Ends", "Place Distance", "Place Reverb")
rslider bounds(14, 46, 88, 88) channel("volume") range(0, 1, 0.7, 1, 0.001) text("Volume") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(36, 134, 44, 22) channel("cc_volume") range(0, 127, 1, 1, 1) fontColour(255, 210, 31)
rslider bounds(118, 46, 88, 88) channel("people") range(0, 1, 0.67, 1, 0.001) text("People") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(140, 134, 44, 22) channel("cc_people") range(0, 127, 21, 1, 1) fontColour(255, 210, 31)
rslider bounds(222, 46, 88, 88) channel("clap") range(0, 1, 0.8, 1, 0.001) text("Claps") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(244, 134, 44, 22) channel("cc_clap") range(0, 127, 22, 1, 1) fontColour(255, 210, 31)
rslider bounds(326, 46, 88, 88) channel("joy") range(0, 1, 0.5, 1, 0.001) text("Excited") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(348, 134, 44, 22) channel("cc_joy") range(0, 127, 24, 1, 1) fontColour(255, 210, 31)
rslider bounds(430, 46, 88, 88) channel("sync") range(0, 1, 0, 1, 0.001) text("Together") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(452, 134, 44, 22) channel("cc_sync") range(0, 127, 25, 1, 1) fontColour(255, 210, 31)
rslider bounds(534, 46, 88, 88) channel("att") range(0, 1, 0.602, 1, 0.001) text("Rises") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(556, 134, 44, 22) channel("cc_att") range(0, 127, 28, 1, 1) fontColour(255, 210, 31)
rslider bounds(638, 46, 88, 88) channel("rel") range(0, 1, 0.685, 1, 0.001) text("Ends") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(660, 134, 44, 22) channel("cc_rel") range(0, 127, 14, 1, 1) fontColour(255, 210, 31)
keyboard bounds(14, 184, 714, 96)
</Cabbage>
<CsoundSynthesizer>
<CsOptions>
-n -d -+rtmidi=NULL -M0
</CsOptions>
<CsInstruments>
; crowds-1.csd: Eight people
; Step 1 of 3: Build applause and a roaring crowd. Classic style.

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
ipeople   chnget    "people"
gkpeople  init      1*5000^ipeople
iclap     chnget    "clap"
gkclap    init      iclap
ijoy      chnget    "joy"
gkjoy     init      ijoy
isync     chnget    "sync"
gksync    init      isync
iatt      chnget    "att"
gkatt     init      0.05*100^iatt
irel      chnget    "rel"
gkrel     init      0.2*40^irel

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

; ONE PERSON CLAPS. P4 LEVEL, P5 PITCH, P6 PLACE
          instr     10
acl       linseg    0, .0006, 1, .004, 0, 1, 0
aen       expon     1, .05, .001
anoi      rand      1, 2
aex       =         acl*anoi+anoi*aen*.2
a1        reson     aex, 1150*p5, 450, 1
a2        reson     aex, 2350*p5, 900, 1
aout      =         (a1*2+a2*1.3+aex*.3)*p4
gaL       =         gaL+aout*sqrt(1-p6)
gaR       =         gaR+aout*sqrt(p6)
          endin

; THE PEOPLE CLOSE TO YOU: EIGHT OF THEM, EACH WITH A TEMPO AND TWO HANDS
          opcode    Person, 0, kki
klev, kjoy, inum xin
ipt       =         .8+frac(inum*.618)*.5
ipl       =         .08+frac(inum*.382+.2)*.84
kwt       init      frac(inum*.77)*.4
kwt       =         kwt-ksmps/sr
kon       =         (gkpeople > inum ? 1 : 0)
          if        kwt <= 0 then
kv        random    .5, 1
          event     "i", 10, 0, .12, klev*kv*kon, ipt, ipl
krn       random    .88, 1.12
kfr       =         2.4+kjoy*2.2+frac(inum*.29)*.9
kwt       =         krn/kfr
          if        gksync > .01 then ; THEY LISTEN TO EACH OTHER
know      times
kbt       =         2.15
knx       =         (1-frac(know*kbt))/kbt
kwt       =         kwt*(1-gksync)+(knx < .12 ? knx+1/kbt : knx)*gksync+(krn-1)*(1-gksync)*.2
          endif
          endif
          if        inum < 7 then
          Person    klev, kjoy, inum+1
          endif
          endop

          instr     1                 ; ONE NOTE OF THE KEYBOARD
icps      cpsmidi
iamp      ampmidi   .7
kbend     pchbend                     ; FROM -1 TO 1
kcps      =         icps*semitone(kbend*2) ; TWO SEMITONES UP OR DOWN
kenv      linsegr   0, i(gkatt), 1, 1, 1, i(gkrel), 0
          Person    iamp*.55*kenv*gkclap, gkjoy, 0
          endin

          instr     90                ; READS THE MIDI CONTROLLERS
kstatus, kchan, kdata1, kdata2 midiin
gknewcc   =         (kstatus == 176 ? 1 : 0)
gkcc      =         kdata1
gkccval   =         kdata2
kvolume   Control   "volume", 2
gkvolume  =         kvolume
kpeople   Control   "people", 3
gkpeople  =         1*5000^kpeople
kclap     Control   "clap", 4
gkclap    =         kclap
kjoy      Control   "joy", 6
gkjoy     =         kjoy
ksync     Control   "sync", 7
gksync    =         ksync
katt      Control   "att", 10
gkatt     =         0.05*100^katt
krel      Control   "rel", 11
gkrel     =         0.2*40^krel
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
