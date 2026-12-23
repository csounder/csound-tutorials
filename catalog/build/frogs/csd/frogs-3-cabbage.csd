<Cabbage>
form caption("Build a frog 3") size(742, 410), colour(20, 22, 42), pluginId("Mg87")
label bounds(14, 12, 460, 20) text("The pond") align("left") fontColour(255, 210, 31)
combobox bounds(552, 10, 176, 24) channel("learn") value(1) text("MIDI learn off", "Output Volume", "Frog Frog", "Throat Clicks", "Throat Rise", "Throat Balloon", "Throat Length", "Pond Calls", "Pond Answers", "Pond Water", "Place Distance", "Place Reverb")
rslider bounds(14, 46, 88, 88) channel("volume") range(0, 1, 0.7, 1, 0.001) text("Volume") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(36, 134, 44, 22) channel("cc_volume") range(0, 127, 1, 1, 1) fontColour(255, 210, 31)
rslider bounds(118, 46, 88, 88) channel("kind") range(0, 1, 0.333, 1, 0.001) text("Frog") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(140, 134, 44, 22) channel("cc_kind") range(0, 127, 21, 1, 1) fontColour(255, 210, 31)
rslider bounds(222, 46, 88, 88) channel("croak") range(0, 1, 0.569, 1, 0.001) text("Clicks") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(244, 134, 44, 22) channel("cc_croak") range(0, 127, 22, 1, 1) fontColour(255, 210, 31)
rslider bounds(326, 46, 88, 88) channel("rise") range(0, 1, 0.4, 1, 0.001) text("Rise") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(348, 134, 44, 22) channel("cc_rise") range(0, 127, 23, 1, 1) fontColour(255, 210, 31)
rslider bounds(430, 46, 88, 88) channel("size") range(0, 1, 0.286, 1, 0.001) text("Balloon") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(452, 134, 44, 22) channel("cc_size") range(0, 127, 24, 1, 1) fontColour(255, 210, 31)
rslider bounds(534, 46, 88, 88) channel("length") range(0, 1, 0.507, 1, 0.001) text("Length") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(556, 134, 44, 22) channel("cc_length") range(0, 127, 25, 1, 1) fontColour(255, 210, 31)
rslider bounds(638, 46, 88, 88) channel("rate") range(0, 1, 0.611, 1, 0.001) text("Calls") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(660, 134, 44, 22) channel("cc_rate") range(0, 127, 26, 1, 1) fontColour(255, 210, 31)
rslider bounds(14, 164, 88, 88) channel("answ") range(0, 1, 0.6, 1, 0.001) text("Answers") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(36, 252, 44, 22) channel("cc_answ") range(0, 127, 27, 1, 1) fontColour(255, 210, 31)
rslider bounds(118, 164, 88, 88) channel("wat") range(0, 1, 0.2, 1, 0.001) text("Water") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(140, 252, 44, 22) channel("cc_wat") range(0, 127, 28, 1, 1) fontColour(255, 210, 31)
rslider bounds(222, 164, 88, 88) channel("dist") range(0, 1, 0.15, 1, 0.001) text("Distance") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(244, 252, 44, 22) channel("cc_dist") range(0, 127, 14, 1, 1) fontColour(255, 210, 31)
rslider bounds(326, 164, 88, 88) channel("room") range(0, 1, 0.2, 1, 0.001) text("Reverb") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(348, 252, 44, 22) channel("cc_room") range(0, 127, 15, 1, 1) fontColour(255, 210, 31)
keyboard bounds(14, 302, 714, 96)
</Cabbage>
<CsoundSynthesizer>
<CsOptions>
-n -d -+rtmidi=NULL -M0
</CsOptions>
<CsInstruments>
; frogs-3.csd: The pond
; Step 3 of 3: Build a frog. Classic style.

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
gkkind    init      int(ikind*3+.5)
icroak    chnget    "croak"
gkcroak   init      10*20^icroak
irise     chnget    "rise"
gkrise    init      irise*2
isize     chnget    "size"
gksize    init      0.4+isize*2.1
ilength   chnget    "length"
gklength  init      0.05*30^ilength
irate     chnget    "rate"
gkrate    init      0.1*30^irate
iansw     chnget    "answ"
gkansw    init      iansw
iwat      chnget    "wat"
gkwat     init      iwat
idist     chnget    "dist"
gkdist    init      idist
iroom     chnget    "room"
gkroom    init      iroom

; THE FUNCTION TABLES
; FOUR FROGS: CLICKS, BALLOON IN HZ, WHISTLE
gifrog    ftgen     20, 0, 16, -2, 38, 260, 0, 0, 62, 1150, 0, 0, 120, 2900, 1, 0, 95, 1500, .35, 0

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

; ONE CROAK. P4 LEVEL, P5 SIZE OF THE FROG, P6 PLACE, P7 KIND
          instr     10
iclick    table     p7*4, 20          ; CLICKS IN A SECOND
ifor      table     p7*4+1, 20        ; THE RESONANCE OF THE BALLOON
ipure     table     p7*4+2, 20        ; HOW MUCH OF A WHISTLE IT IS
ktime     linseg    0, p3, 1
kfast     =         iclick*i(gkcroak)/55*(1+i(gkrise)*ktime)*p5
aclick    mpulse    1, 1/kfast
aclick    butterlp  aclick, 5000
kfor      =         ifor*p5*(1+.25*i(gkrise)*ktime)/i(gksize)
a1        reson     aclick, kfor, 70+kfor*.08, 1
a2        reson     aclick, kfor*2.3, 160, 1
a3        poscil    ipure*.4, kfor
aenv      linseg    0, .015, 1, p3-.055, .8, .04, 0
aout      =         ((a1*26+a2*12)*(1-ipure)+a3)*aenv*p4
aout      dcblock2  aout
gaL       =         gaL+aout*sqrt(1-p6)
gaR       =         gaR+aout*sqrt(p6)
          endin

; A FROG THAT WAITS FOR ITS TURN
          opcode    Caller, 0, kkii
klev, ksize, iseat, iwait xin
kwait     init      iwait
kwait     =         kwait-ksmps/sr
          if        kwait <= 0 then
kv        random    .6, 1
ksz       random    .97, 1.03
klen      =         gklength*(gkkind == 3 ? 6 : 1)
          event     "i", 10, 0, klen*.6, klev*kv, ksize*ksz*.88, iseat, gkkind
          if        gkkind < 2 then
          event     "i", 10, klen*.75, klen*.55, klev*kv, ksize*ksz*1.08, iseat, gkkind
          endif
krest     random    .6, 1.7
kwait     =         krest/gkrate+klen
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
iamp      ampmidi   .6
kbend     pchbend                     ; FROM -1 TO 1
kcps      =         icps*semitone(kbend*2) ; TWO SEMITONES UP OR DOWN
isize     =         icps/261.626
          Caller    iamp, isize, .5, 0
          Caller    iamp*.7*gkansw, isize*1.12, .12, .55
          Caller    iamp*.55*gkansw, isize*.9, .88, .9
          Caller    iamp*.4*gkansw, isize*1.25, .3, 1.5
ablub     dust      1, 4*gkwat+.001
abub      reson     ablub, randomh:k(400, 1300, 5), 25, 1
kenv      madsr     .01, .1, 1, .1
gaL       =         gaL+abub*14*gkwat*kenv*iamp
gaR       =         gaR+abub*14*gkwat*kenv*iamp
          endin

          instr     90                ; READS THE MIDI CONTROLLERS
kstatus, kchan, kdata1, kdata2 midiin
gknewcc   =         (kstatus == 176 ? 1 : 0)
gkcc      =         kdata1
gkccval   =         kdata2
kvolume   Control   "volume", 2
gkvolume  =         kvolume
kkind     Control   "kind", 3
gkkind    =         int(kkind*3+.5)
kcroak    Control   "croak", 4
gkcroak   =         10*20^kcroak
krise     Control   "rise", 5
gkrise    =         krise*2
ksize     Control   "size", 6
gksize    =         0.4+ksize*2.1
klength   Control   "length", 7
gklength  =         0.05*30^klength
krate     Control   "rate", 8
gkrate    =         0.1*30^krate
kansw     Control   "answ", 9
gkansw    =         kansw
kwat      Control   "wat", 10
gkwat     =         kwat
kdist     Control   "dist", 11
gkdist    =         kdist
kroom     Control   "room", 12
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
