<Cabbage>
form caption("Build explosions and bombs 3") size(742, 410), colour(20, 22, 42), pluginId("Jwrn")
label bounds(14, 12, 460, 20) text("It falls, and the ears ring") align("left") fontColour(255, 210, 31)
combobox bounds(552, 10, 176, 24) channel("learn") value(1) text("MIDI learn off", "Output Volume", "Blast Size", "Blast Deep", "Blast Fire", "Blast Breath before", "After Stones", "After Your ears ring", "Before Bomb falls", "Place Distance", "Place Rolls")
rslider bounds(14, 46, 88, 88) channel("volume") range(0, 1, 0.7, 1, 0.001) text("Volume") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(36, 134, 44, 22) channel("cc_volume") range(0, 127, 1, 1, 1) fontColour(255, 210, 31)
rslider bounds(118, 46, 88, 88) channel("size") range(0, 1, 0.5, 1, 0.001) text("Size") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(140, 134, 44, 22) channel("cc_size") range(0, 127, 21, 1, 1) fontColour(255, 210, 31)
rslider bounds(222, 46, 88, 88) channel("sub") range(0, 1, 0.7, 1, 0.001) text("Deep") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(244, 134, 44, 22) channel("cc_sub") range(0, 127, 22, 1, 1) fontColour(255, 210, 31)
rslider bounds(326, 46, 88, 88) channel("fire") range(0, 1, 0.5, 1, 0.001) text("Fire") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(348, 134, 44, 22) channel("cc_fire") range(0, 127, 23, 1, 1) fontColour(255, 210, 31)
rslider bounds(430, 46, 88, 88) channel("suck") range(0, 1, 0, 1, 0.001) text("Breath before") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(452, 134, 44, 22) channel("cc_suck") range(0, 127, 24, 1, 1) fontColour(255, 210, 31)
rslider bounds(534, 46, 88, 88) channel("debris") range(0, 1, 0.5, 1, 0.001) text("Stones") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(556, 134, 44, 22) channel("cc_debris") range(0, 127, 25, 1, 1) fontColour(255, 210, 31)
rslider bounds(638, 46, 88, 88) channel("ring") range(0, 1, 0, 1, 0.001) text("Your ears ring") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(660, 134, 44, 22) channel("cc_ring") range(0, 127, 26, 1, 1) fontColour(255, 210, 31)
rslider bounds(14, 164, 88, 88) channel("fall") range(0, 1, 0, 1, 0.001) text("Bomb falls") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(36, 252, 44, 22) channel("cc_fall") range(0, 127, 27, 1, 1) fontColour(255, 210, 31)
rslider bounds(118, 164, 88, 88) channel("km") range(0, 1, 0.291, 1, 0.001) text("Distance") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(140, 252, 44, 22) channel("cc_km") range(0, 127, 28, 1, 1) fontColour(255, 210, 31)
rslider bounds(222, 164, 88, 88) channel("room") range(0, 1, 0.5, 1, 0.001) text("Rolls") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(244, 252, 44, 22) channel("cc_room") range(0, 127, 14, 1, 1) fontColour(255, 210, 31)
keyboard bounds(14, 302, 714, 96)
</Cabbage>
<CsoundSynthesizer>
<CsOptions>
-n -d -+rtmidi=NULL -M0
</CsOptions>
<CsInstruments>
; explosions-3.csd: It falls, and the ears ring
; Step 3 of 3: Build explosions and bombs. Classic style.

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
isize     chnget    "size"
gksize    init      0.2*25^isize
isub      chnget    "sub"
gksub     init      isub
ifire     chnget    "fire"
gkfire    init      ifire
isuck     chnget    "suck"
gksuck    init      isuck
idebris   chnget    "debris"
gkdebris  init      idebris
iring     chnget    "ring"
gkring    init      iring
ifall     chnget    "fall"
gkfall    init      ifall*4
ikm       chnget    "km"
gkkm      init      0.02*250^ikm
iroom     chnget    "room"
gkroom    init      iroom

; THE FUNCTION TABLES
gaE       init      0                 ; WHAT ONLY YOU HEAR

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

; THE BLAST. P4 LEVEL, P5 SIZE
          instr     10
ilen      =         1.1*p5^.7
anoi      rand      1, 2
ano2      rand      1, 2
ahit      linseg    0, .001, 1, .02*p5^.5, .35, .1, .3, 1, .3
aenv      expon     1, ilen, .002
kcf       expseg    9000, .06, 2200/p5^.3, ilen, 90
a1        butterlp  anoi, kcf
a2        butterlp  ano2, kcf
kfs       expon     95/p5^.35, ilen*.8, 20
asub      poscil    1, kfs
aeS       expon     1, ilen*1.1, .002
acr       dust2     1, 700
afr       butterbp  anoi*.5+acr*2.5, 1300, 1700
kfl       randomi   .2, 1, 14, 3
aefr      linseg    0, .08, 1, ilen*.5, .5, ilen*.5, 0, 1, 0
afr       =         afr*kfl*aefr*gkfire
aL        =         tanh((a1*ahit*3.4*aenv+asub*aeS*gksub*1.5+afr)*1.6)*p4
aR        =         tanh((a2*ahit*3.4*aenv+asub*aeS*gksub*1.5+afr)*1.6)*p4
aend      linseg    1, p3-.05, 1, .05, 0
gaL       =         gaL+aL*aend
gaR       =         gaR+aR*aend
          endin

; IT BREATHES IN. P4 LEVEL, P5 SIZE
          instr     11
kx        line      0, p3, 1
anoi      rand      1, 2
a1        butterbp  anoi, 300+3500*kx^3, 200+1200*kx
aout      =         a1*kx^4*p4*.9
gaL       =         gaL+aout
gaR       =         gaR+aout*.9
          endin

; ONE STONE COMES DOWN. P4 LEVEL, P5 PITCH, P6 PLACE
          instr     12
aclk      mpulse    1, 0
a1        mode      aclk, p5, 13
a2        mode      aclk, p5*2.71, 11
anoi      rand      1, 2
asn       expon     1, .02, .001
aout      =         ((a1+a2*.6)*p5/sr*6+anoi*asn*.25)*p4
gaL       =         gaL+aout*sqrt(1-p6)
gaR       =         gaR+aout*sqrt(p6)
          endin

; A BOMB FALLS: THE WHISTLE GOES DOWN, BECAUSE IT FALLS AWAY FROM THE PLANE, NOT TOWARD YOU
          instr     13
kf        expseg    2300, p3, 650
kvb       poscil    12, 6
aw        poscil    .35, kf+kvb
anoi      rand      1, 2
awn       reson     anoi, kf, 90, 2
aenv      linseg    0, p3*.15, .3, p3*.84, 1, .01, 0
aout      =         (aw+awn*.5)*aenv*p4*.5
gaL       =         gaL+aout
gaR       =         gaR+aout
          endin

; YOUR EARS AFTERWARD
          instr     14
aenv      linseg    0, .3, 1, p3-2.3, .5, 2, 0
a1        poscil    aenv*.06, 3950
a2        poscil    aenv*.04, 4010
gaE       =         gaE+(a1+a2)*p4
          endin

; THE LANDSCAPE
          opcode    World, aa, aa
aiL, aiR  xin
kcf       =         18000/(1+gkkm*8)
aL        butterlp  aiL, kcf
aR        butterlp  aiR, kcf
adL       vdelay3   aL, 170+gkkm*120, 1500
adR       vdelay3   aR, 260+gkkm*170, 1500
arL, arR  reverbsc  aL+adR*.4, aR+adL*.4, .93, 2600
aoL       =         aL+arL*gkroom*.8+adL*gkroom*.35
aoR       =         aR+arR*gkroom*.8+adR*gkroom*.35
          xout      aoL, aoR
          endop

          instr     1                 ; ONE NOTE OF THE KEYBOARD
icps      cpsmidi
iamp      ampmidi   .9
kbend     pchbend                     ; FROM -1 TO 1
kcps      =         icps*semitone(kbend*2) ; TWO SEMITONES UP OR DOWN
isz       =         i(gksize)*261.626/icps
ibeg      =         i(gkfall)
          if        i(gksuck) > .03 then
          event_i   "i", 11, ibeg, i(gksuck), iamp, isz
          endif
ibeg      =         ibeg+i(gksuck)
          event_i   "i", 10, ibeg, 1.4*isz^.7, iamp, isz
inum      =         int(i(gkdebris)*45*isz^.4)
ik        =         0
          while     ik < inum do      ; THE STONES
iwhen     random    .25, 1
iwhen     =         ibeg+.3+iwhen^2*2.6*isz^.5
ifr       random    300, 2600
ipan      random    0, 1
ilv       random    .05, .5
          event_i   "i", 12, iwhen, .15, iamp*ilv, ifr/isz^.25, ipan
ik        =         ik+1
          od
          if        i(gkfall) > .1 then
          event_i   "i", 13, 0, i(gkfall), iamp*.7, 0
          endif
          if        i(gkring) > .02 then
          event_i   "i", 14, ibeg+.05, 6, i(gkring)*iamp, 0
          endif
          endin

          instr     90                ; READS THE MIDI CONTROLLERS
kstatus, kchan, kdata1, kdata2 midiin
gknewcc   =         (kstatus == 176 ? 1 : 0)
gkcc      =         kdata1
gkccval   =         kdata2
kvolume   Control   "volume", 2
gkvolume  =         kvolume
ksize     Control   "size", 3
gksize    =         0.2*25^ksize
ksub      Control   "sub", 4
gksub     =         ksub
kfire     Control   "fire", 5
gkfire    =         kfire
ksuck     Control   "suck", 6
gksuck    =         ksuck
kdebris   Control   "debris", 7
gkdebris  =         kdebris
kring     Control   "ring", 8
gkring    =         kring
kfall     Control   "fall", 9
gkfall    =         kfall*4
kkm       Control   "km", 10
gkkm      =         0.02*250^kkm
kroom     Control   "room", 11
gkroom    =         kroom
          endin

          instr     95                ; THE OUTPUT FOR ALL NOTES TOGETHER
aL        =         gaL*gkvolume*gkvolume*2
aR        =         gaR*gkvolume*gkvolume*2
aL, aR    World     aL, aR
kear      rms       gaE, 5
kdull     portk     (kear > .004 ? 1-gkring*.9 : 1), .3
aL        butterlp  aL, 200+17000*kdull*kdull
aR        butterlp  aR, 200+17000*kdull*kdull
          outs      tanh(aL)+gaE, tanh(aR)+gaE
gaL       =         0
gaR       =         0
gaE       =         0
          endin

</CsInstruments>
<CsScore>
; THE CONTROLS AND THE OUTPUT ARE ALWAYS ON
i 90 0 z
i 95 0 z
</CsScore>
</CsoundSynthesizer>
