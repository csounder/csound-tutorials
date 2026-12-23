<Cabbage>
form caption("Build a frog 2") size(742, 292), colour(20, 22, 42), pluginId("Mf8k")
label bounds(14, 12, 460, 20) text("Four frogs") align("left") fontColour(255, 210, 31)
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
keyboard bounds(14, 184, 714, 96)
</Cabbage>
<CsoundSynthesizer>
<CsOptions>
-n -d -+rtmidi=NULL -M0
</CsOptions>
<CsInstruments>
; frogs-2.csd: Four frogs
; Step 2 of 3: Build a frog. Classic style.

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

          instr     1                 ; ONE NOTE OF THE KEYBOARD
icps      cpsmidi
iamp      ampmidi   .6
kbend     pchbend                     ; FROM -1 TO 1
kcps      =         icps*semitone(kbend*2) ; TWO SEMITONES UP OR DOWN
ikind     =         i(gkkind)
isize     =         icps/261.626
          if        ikind == 1 then   ; THE TREE FROG SAYS "RIB-BIT"
          event_i   "i", 10, 0, i(gklength)*.6, iamp*.8, isize*.85, .5, ikind
          event_i   "i", 10, i(gklength)*.75, i(gklength)*.5, iamp, isize*1.1, .5, ikind
          elseif    ikind == 0 then   ; THE BULLFROG SAYS "JUG-O-RUM"
          event_i   "i", 10, 0, i(gklength)*1.5, iamp, isize, .5, ikind
          event_i   "i", 10, i(gklength)*1.7, i(gklength)*.7, iamp*.8, isize*.9, .5, ikind
          event_i   "i", 10, i(gklength)*2.6, i(gklength)*2, iamp, isize*.95, .5, ikind
          elseif    ikind == 2 then   ; THE PEEPER IS THREE CENTIMETERS LONG AND VERY LOUD
          event_i   "i", 10, 0, i(gklength)*.55, iamp*.6, isize, .5, ikind
          else                        ; THE TOAD HAS ONE LONG TRILL
          event_i   "i", 10, 0, i(gklength)*8, iamp*.7, isize, .5, ikind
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
gkkind    =         int(kkind*3+.5)
kcroak    Control   "croak", 4
gkcroak   =         10*20^kcroak
krise     Control   "rise", 5
gkrise    =         krise*2
ksize     Control   "size", 6
gksize    =         0.4+ksize*2.1
klength   Control   "length", 7
gklength  =         0.05*30^klength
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
