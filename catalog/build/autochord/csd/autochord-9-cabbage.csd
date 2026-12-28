<Cabbage>
form caption("Build an AutoChord 9") size(742, 410), colour(20, 22, 42), pluginId("Npx6")
label bounds(14, 12, 460, 20) text("Four players on a stage") align("left") fontColour(255, 210, 31)
combobox bounds(552, 10, 176, 24) channel("learn") value(1) text("MIDI learn off", "Output Volume", "Key Key", "Key Mode", "Key Steps below", "Voices Voicing", "Voices Bass", "Choice New chord", "Choice Color", "Choice You play", "Outward How far out", "Sound Players", "Sound Strum", "Space Chorus", "Space Delay", "Space Delay time", "Space Reverb")
rslider bounds(14, 46, 88, 88) channel("volume") range(0, 1, 0.7, 1, 0.001) text("Volume") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(36, 134, 44, 22) channel("cc_volume") range(0, 127, 1, 1, 1) fontColour(255, 210, 31)
rslider bounds(118, 46, 88, 88) channel("home") range(0, 1, 0, 1, 0.001) text("Key") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(140, 134, 44, 22) channel("cc_home") range(0, 127, 21, 1, 1) fontColour(255, 210, 31)
rslider bounds(222, 46, 88, 88) channel("mode") range(0, 1, 0, 1, 0.001) text("Mode") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(244, 134, 44, 22) channel("cc_mode") range(0, 127, 22, 1, 1) fontColour(255, 210, 31)
rslider bounds(326, 46, 88, 88) channel("drop") range(0, 1, 0.333, 1, 0.001) text("Voicing") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(348, 134, 44, 22) channel("cc_drop") range(0, 127, 24, 1, 1) fontColour(255, 210, 31)
rslider bounds(430, 46, 88, 88) channel("bass") range(0, 1, 0.7, 1, 0.001) text("Bass") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(452, 134, 44, 22) channel("cc_bass") range(0, 127, 25, 1, 1) fontColour(255, 210, 31)
rslider bounds(534, 46, 88, 88) channel("stay") range(0, 1, 0, 1, 0.001) text("New chord") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(556, 134, 44, 22) channel("cc_stay") range(0, 127, 26, 1, 1) fontColour(255, 210, 31)
rslider bounds(638, 46, 88, 88) channel("color") range(0, 1, 0.5, 1, 0.001) text("Color") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(660, 134, 44, 22) channel("cc_color") range(0, 127, 27, 1, 1) fontColour(255, 210, 31)
rslider bounds(14, 164, 88, 88) channel("hand") range(0, 1, 0, 1, 0.001) text("You play") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(36, 252, 44, 22) channel("cc_hand") range(0, 127, 28, 1, 1) fontColour(255, 210, 31)
rslider bounds(118, 164, 88, 88) channel("far") range(0, 1, 0, 1, 0.001) text("How far out") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(140, 252, 44, 22) channel("cc_far") range(0, 127, 14, 1, 1) fontColour(255, 210, 31)
rslider bounds(222, 164, 88, 88) channel("inst") range(0, 1, 0, 1, 0.001) text("Players") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(244, 252, 44, 22) channel("cc_inst") range(0, 127, 15, 1, 1) fontColour(255, 210, 31)
rslider bounds(326, 164, 88, 88) channel("strum") range(0, 1, 0.167, 1, 0.001) text("Strum") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(348, 252, 44, 22) channel("cc_strum") range(0, 127, 16, 1, 1) fontColour(255, 210, 31)
keyboard bounds(14, 302, 714, 96)
</Cabbage>
<CsoundSynthesizer>
<CsOptions>
-n -d -+rtmidi=NULL -M0
</CsOptions>
<CsInstruments>
; autochord-9.csd: Four players on a stage
; Step 9 of 9: Build an AutoChord. Classic style.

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
ihome     chnget    "home"
gkhome    init      int(ihome*11+.5)
imode     chnget    "mode"
gkmode    init      int(imode*7+.5)
idrop     chnget    "drop"
gkdrop    init      int(idrop*3+.5)
ibass     chnget    "bass"
gkbass    init      ibass
istay     chnget    "stay"
gkstay    init      int(istay*1+.5)
icolor    chnget    "color"
gkcolor   init      int(icolor*4+.5)
ihand     chnget    "hand"
gkhand    init      int(ihand*1+.5)
ifar      chnget    "far"
gkfar     init      7+ifar*5
iinst     chnget    "inst"
gkinst    init      int(iinst*3+.5)
istrum    chnget    "strum"
gkstrum   init      istrum*90

; THE FUNCTION TABLES
gimode    ftgen     20, 0, 64, -2, \
          0, 2, 4, 5, 7, 9, 11, 0, 0, 2, 3, 5, 7, 8, 10, 0, \
          0, 2, 3, 5, 7, 9, 10, 0, 0, 1, 3, 5, 7, 8, 10, 0, \
          0, 2, 4, 6, 7, 9, 11, 0, 0, 2, 4, 5, 7, 9, 10, 0, \
          0, 2, 3, 5, 7, 8, 11, 0, 0, 2, 3, 5, 7, 9, 11, 0 ; EIGHT MODES, IN HALF STEPS
giroot1   init      4                 ; THE ROOT OF THE LAST CHORD
giset     ftgen     21, 0, 32, -2, \
          1, 0, 1, 0, 1, 0, 0, 0, 1, 0, 1, 0, 1, 0, 1, 0, \
          0, 1, 1, 0, 1, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0 ; TRIAD, SEVENTH, NINTH: WHICH STEPS ABOVE THE ROOT
giv1      init      30                ; WHERE THE THREE VOICES WERE LAST TIME
giv2      init      32
giv3      init      34
gilad     ftgen     22, 0, 16, -2, 0, 7, 2, 9, 4, 11, 6, 8, 3, 10, 5, 1 ; FROM INSIDE TO OUTSIDE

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

; FROM A KEY OF THE PIANO TO A STEP OF OUR KEY. A STRANGER BECOMES THE STEP BELOW
          opcode    ToStep, i, i
inote     xin
irel      =         inote-i(gkhome)
ioct      =         int(irel/12)
ipc       =         irel%12
istep     =         0
ix        =         1
          while     ix < 7 do
itone     table     i(gkmode)*8+ix, 20
istep     =         (itone <= ipc ? ix : istep)
ix        =         ix+1
          od
iout      =         ioct*7+istep
          xout      iout
          endop

; AND BACK: FROM A STEP TO A KEY OF THE PIANO
          opcode    ToKey, i, i
istep     xin
ioct      =         int(istep/7)
itone     table     i(gkmode)*8+istep%7, 20
ikey      =         i(gkhome)+ioct*12+itone
          xout      ikey
          endop

; ONE VOICE: A SMALL ELECTRIC PIANO
          opcode    Tine, a, ik
inote, kb xin
kf        =         cpsmidinn(inote)*semitone(kb*2)
kx        expseg    1, .25, .3, 2, .12, 1, .12
amod      poscil    kf*kx*.9, kf
a1        poscil    .8, kf+amod
a2        poscil    kx*.12, kf*4
aout      =         a1+a2
          xout      aout
          endop

; WHICH CHORD? THREE CANDIDATES: YOUR NOTE IS THE ROOT, THE THIRD OR THE FIFTH
          opcode    Choose, i, i
istep     xin
ibest     =         -100
iroot     =         istep
ix        =         0
          while     ix < 3 do
icand     =         istep-ix*2
imove     =         (icand-giroot1+700)%7 ; HOW MANY STEPS UP FROM THE LAST ROOT
ifit      =         (ix == 1 ? 1.6 : (ix == 2 ? 1.2 : 1)) ; A THIRD IS WORTH THE MOST
ik1       ToKey     icand
ik5       ToKey     icand+4
ifit      =         (ik5-ik1 == 6 ? ifit-1.5 : ifit) ; A DIMINISHED CHORD ONLY IF NOTHING ELSE WILL DO
igood     =         (imove == 3 ? 2 : (imove == 1 || imove == 5 ? 1.3 : (imove == 0 ? -.5 : .4))) ; A FOURTH UP IS THE STRONGEST STEP
iroot     =         (ifit+igood > ibest ? icand : iroot)
ibest     =         (ifit+igood > ibest ? ifit+igood : ibest)
ix        =         ix+1
          od
giroot1   =         iroot
          xout      iroot
          endop

; THE NEXT TONE OF THE CHORD BELOW A STEP
          opcode    Under, i, iii
ifrom, iroot, iset xin
istep     =         ifrom
ifound    =         0
          while     ifound == 0 do
istep     =         istep-1
ifound    table     iset*8+(istep-iroot+700)%7, 21
          od
          xout      istep
          endop

; DOES YOUR NOTE FIT INTO THE LAST CHORD?
          opcode    Fits, i, i
istep     xin
iup       =         (istep-giroot1+700)%7
iyes      =         (iup == 0 || iup == 2 || iup == 4 || iup == 6 ? 1 : 0)
          xout      iyes
          endop

; THE SHORTEST WAY TO A TONE OF THE CHORD THAT NOBODY ELSE HAS
          opcode    Near, i, iiiii
iold, iroot, iset, ino1, ino2 xin
ix        =         0
inew      =         iold
ifound    =         0
          while     ifound == 0 do
ix        =         ix+1              ; 0, 1 UP, 1 DOWN, 2 UP, 2 DOWN ...
inew      =         iold+int(ix/2)*(ix%2 == 0 ? 1 : -1)
ifound    table     iset*8+(inew-iroot+700)%7, 21
ifound    =         (inew == ino1 || inew == ino2 ? 0 : ifound)
          od
          xout      inew
          endop

; THE HOME OF THE PARENT SCALE: LYDIAN, AFTER GEORGE RUSSELL
          opcode    Parent, i, i
iroot     xin
ik        ToKey     iroot
i3        ToKey     iroot+2
i5        ToKey     iroot+4
i7        ToKey     iroot+6
iup       =         (i3-ik == 3 ? 3 : (i7-ik == 10 ? 10 : 0)) ; MINOR: A THIRD UP. DOMINANT: A STEP DOWN
iup       =         (i5-ik == 6 ? 6 : iup) ; HALF DIMINISHED: ITS FLAT FIFTH
ihome     =         (ik+iup)%12
          xout      ihome
          endop

; THE NEXT KEY BELOW YOUR NOTE THAT HAS THIS NAME
          opcode    Below, i, ii
inote, ipc xin
idown     =         (inote-ipc+120)%12
ilow      =         inote-(idown == 0 ? 12 : idown)
          xout      ilow
          endop

; FOUR PLAYERS: 0 ELECTRIC PIANO, 1 STRINGS, 2 CHOIR
          opcode    Player, a, iik
iinst, inote, kb xin
          if        iinst == 0 then
aout      Tine      inote, kb
          elseif    iinst == 1 then
kin       linseg    0, .3, 0, .5, 1, 1, 1
kv        poscil    kin*.004, 5.1+inote*.01
kf        =         cpsmidinn(inote)*semitone(kb*2)*(1+kv)
a1        vco2      .34, kf
a2        vco2      .34, kf*1.003
aout      butterlp  a1+a2, 700+cpsmidinn(inote)*3
          else
kin       linseg    0, .2, 0, .6, 1, 1, 1
kv        poscil    kin*.006, 5.4-inote*.008
kf        =         cpsmidinn(inote)*semitone(kb*2)*(1+kv)
asrc      vco2      .5, kf
aw1       butterbp  asrc, 640, 110
aw2       butterbp  asrc, 1080, 120
aw3       butterbp  asrc, 2650, 200
aout      =         asrc*.05+aw1*3+aw2*2.2+aw3*1.2
          endif
          xout      aout
          endop

; EACH PLAYER HAS A PLACE ON THE STAGE, AND A MOMENT TO COME IN
          opcode    Stage, aa, aii
ain, ipan, ilate xin
adel      delay     ain, ilate+.001
aL        =         adel*sqrt(1-ipan)
aR        =         adel*sqrt(ipan)
          xout      aL, aR
          endop

          instr     1                 ; ONE NOTE OF THE KEYBOARD
icps      cpsmidi
iamp      ampmidi   .3
kbend     pchbend                     ; FROM -1 TO 1
kcps      =         icps*semitone(kbend*2) ; TWO SEMITONES UP OR DOWN
inote     =         int(12*(octcps(icps)-8)+60.5)
istep     ToStep    inote
          if        i(gkhand) == 1 then ; YOU PLAY THE BASS
iroot     =         istep
giroot1   =         iroot
iset      =         (i(gkcolor) < 3 ? i(gkcolor) : 1)
is1       Near      giv1, iroot, iset, 0, 0
is2       Near      giv2, iroot, iset, is1, 0
is3       Near      giv3, iroot, iset, is1, is2
giv1      =         (is1 < 26 ? is1+7 : (is1 > 38 ? is1-7 : is1)) ; NOT TOO LOW, NOT TOO HIGH
giv2      =         (is2 < 26 ? is2+7 : (is2 > 38 ? is2-7 : is2))
giv3      =         (is3 < 26 ? is3+7 : (is3 > 38 ? is3-7 : is3))
          else                        ; YOU PLAY THE MELODY
ifits     Fits      istep
          if        i(gkstay) == 1 && ifits == 1 then
iroot     =         giroot1            ; NO NEED FOR A NEW ONE
          else
iroot     Choose    istep
          endif
icol      =         i(gkcolor)
          if        icol < 3 then
is1       Under     istep, iroot, icol
is2       Under     is1, iroot, icol
is3       Under     is2, iroot, icol
          else
igap      =         (icol == 3 ? 3 : 1)
is1       =         istep-igap
is2       =         istep-igap*2
is3       =         istep-igap*3
          endif
idrop     =         (icol < 3 ? i(gkdrop) : 0)
is1       =         (idrop == 1 || idrop == 3 ? is1-7 : is1) ; SEVEN STEPS ARE ONE OCTAVE
is2       =         (idrop == 2 ? is2-7 : is2)
is3       =         (idrop == 3 ? is3-7 : is3)
          endif
i1        ToKey     is1
i2        ToKey     is2
i3        ToKey     is3
          if        i(gkfar) >= 7.5 && i(gkhand) == 0 then ; OUTWARD
ipar      Parent    iroot
ifar      =         int(i(gkfar)+.5)
it1       table     ifar-1, 22        ; THE OUTERMOST TONE, AND ITS NEIGHBOR
it2       table     ifar-2, 22
ithird    ToKey     iroot+2
i1        Below     inote, (ipar+it1)%12
i2        Below     inote, (ipar+it2)%12
i3        Below     inote-7, ithird%12
          endif
ib        ToKey     iroot%7+14
iq        =         i(gkinst)
iq0       =         (iq == 3 ? 0 : iq) ; FOUR SOLOISTS: EVERY VOICE IS SOMEBODY ELSE
iq1       =         (iq == 3 ? 2 : iq)
iq2       =         (iq == 3 ? 1 : iq)
iq3       =         (iq == 3 ? 1 : iq)
a0        Player    iq0, inote, kbend
a1        Player    iq1, i1, kbend
a2        Player    iq2, i2, kbend
a3        Player    iq3, i3, kbend
ab        Tine      ib, kbend
ist       =         i(gkstrum)*.001
aL1, aR1  Stage     a1, .2, ist*2     ; FROM THE LOWEST TO THE HIGHEST
aL2, aR2  Stage     a2, .8, ist
aL3, aR3  Stage     a3, .35, 0
ibass     =         i(gkbass)*(1-i(gkhand))
aenv      madsr     (iq == 0 ? .004 : .07), 1.6, (iq == 0 ? .5 : .85), .3
gaL       =         gaL+(a0*.75+(aL1+aL2+aL3)*.85+ab*ibass*.75)*aenv*iamp*.34
gaR       =         gaR+(a0*.75+(aR1+aR2+aR3)*.85+ab*ibass*.75)*aenv*iamp*.34
          endin

          instr     90                ; READS THE MIDI CONTROLLERS
kstatus, kchan, kdata1, kdata2 midiin
gknewcc   =         (kstatus == 176 ? 1 : 0)
gkcc      =         kdata1
gkccval   =         kdata2
kvolume   Control   "volume", 2
gkvolume  =         kvolume
khome     Control   "home", 3
gkhome    =         int(khome*11+.5)
kmode     Control   "mode", 4
gkmode    =         int(kmode*7+.5)
kdrop     Control   "drop", 6
gkdrop    =         int(kdrop*3+.5)
kbass     Control   "bass", 7
gkbass    =         kbass
kstay     Control   "stay", 8
gkstay    =         int(kstay*1+.5)
kcolor    Control   "color", 9
gkcolor   =         int(kcolor*4+.5)
khand     Control   "hand", 10
gkhand    =         int(khand*1+.5)
kfar      Control   "far", 11
gkfar     =         7+kfar*5
kinst     Control   "inst", 12
gkinst    =         int(kinst*3+.5)
kstrum    Control   "strum", 13
gkstrum   =         kstrum*90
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
