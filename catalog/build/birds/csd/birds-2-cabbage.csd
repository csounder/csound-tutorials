<Cabbage>
form caption("Build a bird 2") size(742, 292), colour(20, 22, 42), pluginId("Addq")
label bounds(14, 12, 460, 20) text("A trill and a second voice") align("left") fontColour(255, 210, 31)
combobox bounds(552, 10, 176, 24) channel("learn") value(1) text("MIDI learn off", "Output Volume", "Bird Bird", "Chirp Sweep", "Chirp Length", "Chirp Trill", "Chirp Trill speed", "Chirp Second voice", "Song Talkative", "Song Pauses", "Song Birds", "Place Distance", "Place Reverb")
rslider bounds(14, 46, 88, 88) channel("volume") range(0, 1, 0.7, 1, 0.001) text("Volume") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(36, 134, 44, 22) channel("cc_volume") range(0, 127, 1, 1, 1) fontColour(255, 210, 31)
rslider bounds(118, 46, 88, 88) channel("sweep") range(0, 1, 0.7, 1, 0.001) text("Sweep") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(140, 134, 44, 22) channel("cc_sweep") range(0, 127, 22, 1, 1) fontColour(255, 210, 31)
rslider bounds(222, 46, 88, 88) channel("len") range(0, 1, 0.501, 1, 0.001) text("Length") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(244, 134, 44, 22) channel("cc_len") range(0, 127, 23, 1, 1) fontColour(255, 210, 31)
rslider bounds(326, 46, 88, 88) channel("trill") range(0, 1, 0.3, 1, 0.001) text("Trill") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(348, 134, 44, 22) channel("cc_trill") range(0, 127, 24, 1, 1) fontColour(255, 210, 31)
rslider bounds(430, 46, 88, 88) channel("trate") range(0, 1, 0.573, 1, 0.001) text("Trill speed") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(452, 134, 44, 22) channel("cc_trate") range(0, 127, 25, 1, 1) fontColour(255, 210, 31)
rslider bounds(534, 46, 88, 88) channel("two") range(0, 1, 0.2, 1, 0.001) text("Second voice") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(556, 134, 44, 22) channel("cc_two") range(0, 127, 26, 1, 1) fontColour(255, 210, 31)
keyboard bounds(14, 184, 714, 96)
</Cabbage>
<CsoundSynthesizer>
<CsOptions>
-n -d -+rtmidi=NULL -M0
</CsOptions>
<CsInstruments>
; birds-2.csd: A trill and a second voice
; Step 2 of 4: Build a bird. Classic style.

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
isweep    chnget    "sweep"
gksweep   init      -2+isweep*4
ilen      chnget    "len"
gklen     init      20*30^ilen
itrill    chnget    "trill"
gktrill   init      itrill
itrate    chnget    "trate"
gktrate   init      8*11.25^itrate
itwo      chnget    "two"
gktwo     init      itwo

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

; ONE CHIRP. P4 LEVEL, P5 PITCH, P6 SWEEP IN OCTAVES, P7 PLACE, P8 TRILL
          instr     10
kmove     expon     1, p3, .03
klfo      poscil    p8, i(gktrate)*(.8+.4*p7)
kfrq      =         p5*powoftwo(p6*(kmove-.5)+klfo*.16)
kfrq      limit     kfrq, 200, 12000
aenv      linseg    0, p3*.12, 1, p3*.58, .7, p3*.3, 0
atwitter  =         1-p8*.5+p8*.5*a(klfo)
a1        poscil    aenv*atwitter, kfrq
a2        poscil    aenv*gktwo*.7, kfrq*1.335 ; THE OTHER LUNG
a3        poscil    aenv*.12, kfrq*2
aout      =         (a1+a2+a3)*p4
gaL       =         gaL+aout*sqrt(1-p7)
gaR       =         gaR+aout*sqrt(p7)
          endin

          instr     1                 ; ONE NOTE OF THE KEYBOARD
icps      cpsmidi
iamp      ampmidi   .5
kbend     pchbend                     ; FROM -1 TO 1
kcps      =         icps*semitone(kbend*2) ; TWO SEMITONES UP OR DOWN
          event_i   "i", 10, 0, i(gklen)/1000, iamp, 3200*icps/261.626, i(gksweep), .5, i(gktrill)
          endin

          instr     90                ; READS THE MIDI CONTROLLERS
kstatus, kchan, kdata1, kdata2 midiin
gknewcc   =         (kstatus == 176 ? 1 : 0)
gkcc      =         kdata1
gkccval   =         kdata2
kvolume   Control   "volume", 2
gkvolume  =         kvolume
ksweep    Control   "sweep", 4
gksweep   =         -2+ksweep*4
klen      Control   "len", 5
gklen     =         20*30^klen
ktrill    Control   "trill", 6
gktrill   =         ktrill
ktrate    Control   "trate", 7
gktrate   =         8*11.25^ktrate
ktwo      Control   "two", 8
gktwo     =         ktwo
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
