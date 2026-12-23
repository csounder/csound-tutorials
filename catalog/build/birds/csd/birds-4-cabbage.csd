<Cabbage>
form caption("Build a bird 4") size(742, 410), colour(20, 22, 42), pluginId("Lacz")
label bounds(14, 12, 460, 20) text("Early in the morning") align("left") fontColour(255, 210, 31)
combobox bounds(552, 10, 176, 24) channel("learn") value(1) text("MIDI learn off", "Output Volume", "Bird Bird", "Chirp Sweep", "Chirp Length", "Chirp Trill", "Chirp Trill speed", "Chirp Second voice", "Song Talkative", "Song Pauses", "Song Birds", "Place Distance", "Place Reverb")
rslider bounds(14, 46, 88, 88) channel("volume") range(0, 1, 0.7, 1, 0.001) text("Volume") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(36, 134, 44, 22) channel("cc_volume") range(0, 127, 1, 1, 1) fontColour(255, 210, 31)
rslider bounds(118, 46, 88, 88) channel("kind") range(0, 1, 0.25, 1, 0.001) text("Bird") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(140, 134, 44, 22) channel("cc_kind") range(0, 127, 21, 1, 1) fontColour(255, 210, 31)
rslider bounds(222, 46, 88, 88) channel("sweep") range(0, 1, 0.7, 1, 0.001) text("Sweep") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(244, 134, 44, 22) channel("cc_sweep") range(0, 127, 22, 1, 1) fontColour(255, 210, 31)
rslider bounds(326, 46, 88, 88) channel("trill") range(0, 1, 0.3, 1, 0.001) text("Trill") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(348, 134, 44, 22) channel("cc_trill") range(0, 127, 24, 1, 1) fontColour(255, 210, 31)
rslider bounds(430, 46, 88, 88) channel("trate") range(0, 1, 0.573, 1, 0.001) text("Trill speed") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(452, 134, 44, 22) channel("cc_trate") range(0, 127, 25, 1, 1) fontColour(255, 210, 31)
rslider bounds(534, 46, 88, 88) channel("two") range(0, 1, 0.2, 1, 0.001) text("Second voice") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(556, 134, 44, 22) channel("cc_two") range(0, 127, 26, 1, 1) fontColour(255, 210, 31)
rslider bounds(638, 46, 88, 88) channel("rate") range(0, 1, 0.691, 1, 0.001) text("Talkative") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(660, 134, 44, 22) channel("cc_rate") range(0, 127, 27, 1, 1) fontColour(255, 210, 31)
rslider bounds(14, 164, 88, 88) channel("pause") range(0, 1, 0.45, 1, 0.001) text("Pauses") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(36, 252, 44, 22) channel("cc_pause") range(0, 127, 28, 1, 1) fontColour(255, 210, 31)
rslider bounds(118, 164, 88, 88) channel("flock") range(0, 1, 0.4, 1, 0.001) text("Birds") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(140, 252, 44, 22) channel("cc_flock") range(0, 127, 14, 1, 1) fontColour(255, 210, 31)
rslider bounds(222, 164, 88, 88) channel("dist") range(0, 1, 0.15, 1, 0.001) text("Distance") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(244, 252, 44, 22) channel("cc_dist") range(0, 127, 15, 1, 1) fontColour(255, 210, 31)
rslider bounds(326, 164, 88, 88) channel("room") range(0, 1, 0.2, 1, 0.001) text("Reverb") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(348, 252, 44, 22) channel("cc_room") range(0, 127, 16, 1, 1) fontColour(255, 210, 31)
keyboard bounds(14, 302, 714, 96)
</Cabbage>
<CsoundSynthesizer>
<CsOptions>
-n -d -+rtmidi=NULL -M0
</CsOptions>
<CsInstruments>
; birds-4.csd: Early in the morning
; Step 4 of 4: Build a bird. Classic style.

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
ikind     chnget    "kind"
gkkind    init      int(ikind*4+.5)
isweep    chnget    "sweep"
gksweep   init      -2+isweep*4
itrill    chnget    "trill"
gktrill   init      itrill
itrate    chnget    "trate"
gktrate   init      8*11.25^itrate
itwo      chnget    "two"
gktwo     init      itwo
irate     chnget    "rate"
gkrate    init      0.5*28^irate
ipause    chnget    "pause"
gkpause   init      ipause
iflock    chnget    "flock"
gkflock   init      1+iflock*5
idist     chnget    "dist"
gkdist    init      idist
iroom     chnget    "room"
gkroom    init      iroom

; THE FUNCTION TABLES
; FIVE SPECIES: PITCH, SWEEP, LENGTH, TRILL, AND HOW FAR THE PITCH JUMPS
gibird    ftgen     20, 0, 64, -2, \
          4200, .7, .06, .2, .35, 0, 0, 0, 2600, .5, .16, .25, .7, 0, 0, 0, \
          700, -.12, .28, 0, 0, 0, 0, 0, 3600, .3, .07, .9, .5, 0, 0, 0, \
          1500, -.7, .38, .5, .15, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, \
          0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0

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

; ONE BIRD: IT DECIDES WHAT TO SING NEXT
          opcode    Bird, 0, kkii
krel, klev, iseat, istart xin
kbase     =         gkkind*8
kwait     init      istart
kphrase   init      0
kcuck     init      0
kfr       init      1
kwait     =         kwait-ksmps/sr
          if        kwait <= 0 then
kpitch    table     kbase, 20
ksw       table     kbase+1, 20
klen      table     kbase+2, 20
ktr       table     kbase+3, 20
kjump     table     kbase+4, 20
kd        random    0, 1
          if        kd > .45 then     ; OFTEN IT REPEATS THE LAST SYLLABLE
kfr       random    -1, 1
          endif
ksign     random    0, 1
kln       random    .7, 1.3
          if        gkkind == 2 then  ; THE CUCKOO KNOWS ONLY TWO NOTES
kcuck     =         1-kcuck
kfr       =         0
kpitch    =         kpitch*(kcuck == 1 ? 1 : .8)
          endif
          event     "i", 10, 0, klen*kln, klev, kpitch*krel*powoftwo(kfr*kjump), ksw*(ksign < .7 ? 1 : -1)*(gksweep+1), iseat, ktr*(gktrill+.4)
kphrase   =         kphrase+1
kend      random    0, 1
kgap      random    .7, 1.3
kwait     =         klen*kln+kgap/gkrate*.6
          if        kend < .1+gkpause*.25 && kphrase > 2 || gkkind == 2 && kcuck == 0 then
krest     random    .3, 1+gkpause*5
kwait     =         kwait+krest
kphrase   =         0
          endif
          endif
          endop

; FAR AWAY MEANS SOFTER, DARKER, AND MORE ECHO THAN SOUND
          opcode    Place, aa, aa
aL, aR    xin
kcf       =         18000*(.06^gkdist)
adL       butterlp  aL, kcf
adR       butterlp  aR, kcf
klev      =         1-gkdist*.75
arL, arR  reverbsc  aL, aR, .7+gkroom*.24, 9000-gkdist*5000
aoL       =         adL*klev+arL*gkroom*(.4+gkdist*.6)
aoR       =         adR*klev+arR*gkroom*(.4+gkdist*.6)
          xout      aoL, aoR
          endop

          instr     1                 ; ONE NOTE OF THE KEYBOARD
icps      cpsmidi
iamp      ampmidi   .5
kbend     pchbend                     ; FROM -1 TO 1
kcps      =         icps*semitone(kbend*2) ; TWO SEMITONES UP OR DOWN
krel      =         kcps/261.626      ; MIDDLE C IS THE NORMAL SIZE
          Bird      krel, iamp, .5, 0
          if        gkflock > 1.5 then
          Bird      krel*1.13, iamp*.7, .1, .7
          endif
          if        gkflock > 2.5 then
          Bird      krel*.88, iamp*.55, .9, 1.4
          endif
          if        gkflock > 3.5 then
          Bird      krel*1.31, iamp*.4, .3, 2.2
          endif
          if        gkflock > 4.5 then
          Bird      krel*.97, iamp*.35, .75, 2.9
          endif
          if        gkflock > 5.5 then
          Bird      krel*1.22, iamp*.3, .02, 3.5
          endif
          endin

          instr     90                ; READS THE MIDI CONTROLLERS
kstatus, kchan, kdata1, kdata2 midiin
gknewcc   =         (kstatus == 176 ? 1 : 0)
gkcc      =         kdata1
gkccval   =         kdata2
kvolume   Control   "volume", 2
gkvolume  =         kvolume
kkind     Control   "kind", 3
gkkind    =         int(kkind*4+.5)
ksweep    Control   "sweep", 4
gksweep   =         -2+ksweep*4
ktrill    Control   "trill", 6
gktrill   =         ktrill
ktrate    Control   "trate", 7
gktrate   =         8*11.25^ktrate
ktwo      Control   "two", 8
gktwo     =         ktwo
krate     Control   "rate", 9
gkrate    =         0.5*28^krate
kpause    Control   "pause", 10
gkpause   =         kpause
kflock    Control   "flock", 11
gkflock   =         1+kflock*5
kdist     Control   "dist", 12
gkdist    =         kdist
kroom     Control   "room", 13
gkroom    =         kroom
          endin

          instr     95                ; THE OUTPUT FOR ALL NOTES TOGETHER
aL        =         gaL*gkvolume*gkvolume*2
aR        =         gaR*gkvolume*gkvolume*2
aL, aR    Place     aL, aR
          outs      tanh(aL), tanh(aR)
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
