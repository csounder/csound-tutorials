<Cabbage>
form caption("Build tearing paper, cardboard and cloth 3") size(742, 410), colour(20, 22, 42), pluginId("Oi8s")
label bounds(14, 12, 460, 20) text("In both hands") align("left") fontColour(255, 210, 31)
combobox bounds(552, 10, 176, 24) channel("learn") value(1) text("MIDI learn off", "Output Volume", "Material Material", "Hand Time", "Hand Jerks", "Material Size", "Material Rises", "Material Rough", "Hand Hand", "Place Distance", "Place Reverb")
rslider bounds(14, 46, 88, 88) channel("volume") range(0, 1, 0.7, 1, 0.001) text("Volume") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(36, 134, 44, 22) channel("cc_volume") range(0, 127, 1, 1, 1) fontColour(255, 210, 31)
rslider bounds(118, 46, 88, 88) channel("mat") range(0, 1, 0, 1, 0.001) text("Material") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(140, 134, 44, 22) channel("cc_mat") range(0, 127, 21, 1, 1) fontColour(255, 210, 31)
rslider bounds(222, 46, 88, 88) channel("time") range(0, 1, 0.602, 1, 0.001) text("Time") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(244, 134, 44, 22) channel("cc_time") range(0, 127, 22, 1, 1) fontColour(255, 210, 31)
rslider bounds(326, 46, 88, 88) channel("jerk") range(0, 1, 0.3, 1, 0.001) text("Jerks") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(348, 134, 44, 22) channel("cc_jerk") range(0, 127, 23, 1, 1) fontColour(255, 210, 31)
rslider bounds(430, 46, 88, 88) channel("size") range(0, 1, 0.455, 1, 0.001) text("Size") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(452, 134, 44, 22) channel("cc_size") range(0, 127, 24, 1, 1) fontColour(255, 210, 31)
rslider bounds(534, 46, 88, 88) channel("rise") range(0, 1, 0.567, 1, 0.001) text("Rises") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(556, 134, 44, 22) channel("cc_rise") range(0, 127, 25, 1, 1) fontColour(255, 210, 31)
rslider bounds(638, 46, 88, 88) channel("rough") range(0, 1, 0.5, 1, 0.001) text("Rough") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(660, 134, 44, 22) channel("cc_rough") range(0, 127, 26, 1, 1) fontColour(255, 210, 31)
rslider bounds(14, 164, 88, 88) channel("hand") range(0, 1, 0, 1, 0.001) text("Hand") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(36, 252, 44, 22) channel("cc_hand") range(0, 127, 27, 1, 1) fontColour(255, 210, 31)
rslider bounds(118, 164, 88, 88) channel("dist") range(0, 1, 0.15, 1, 0.001) text("Distance") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(140, 252, 44, 22) channel("cc_dist") range(0, 127, 28, 1, 1) fontColour(255, 210, 31)
rslider bounds(222, 164, 88, 88) channel("room") range(0, 1, 0.2, 1, 0.001) text("Reverb") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(244, 252, 44, 22) channel("cc_room") range(0, 127, 14, 1, 1) fontColour(255, 210, 31)
keyboard bounds(14, 302, 714, 96)
</Cabbage>
<CsoundSynthesizer>
<CsOptions>
-n -d -+rtmidi=NULL -M0
</CsOptions>
<CsInstruments>
; tearing-3.csd: In both hands
; Step 3 of 3: Build tearing paper, cardboard and cloth. Classic style.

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
imat      chnget    "mat"
gkmat     init      int(imat*4+.5)
itime     chnget    "time"
gktime    init      0.05*80^itime
ijerk     chnget    "jerk"
gkjerk    init      ijerk
isize     chnget    "size"
gksize    init      0.4*7.5^isize
irise     chnget    "rise"
gkrise    init      -1+irise*3
irough    chnget    "rough"
gkrough   init      irough
ihand     chnget    "hand"
gkhand    init      int(ihand*1+.5)
idist     chnget    "dist"
gkdist    init      idist
iroom     chnget    "room"
gkroom    init      iroom

; THE FUNCTION TABLES
; EACH MATERIAL: FIBERS IN A SECOND, PITCH, WIDTH, BODY IN HZ, LEVEL OF THE BODY
gitear    ftgen     20, 0, 64, -2, 2600, 3300, 4200, 900, .25, 0, 0, 0, 700, 1300, 1800, 210, 1, 0, 0, 0, 1300, 1700, 2000, 420, .35, 0, 0, 0, 3600, 4600, 4500, 1900, .5, 0, 0, 0, 420, 3000, 4800, 600, .5, 0, 0, 0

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

; FIBERS BREAK
          opcode    Tear, a, kkk
kv, krise, ksz xin
kden      table     gkmat*8, 20
kfr       table     gkmat*8+1, 20
kwd       table     gkmat*8+2, 20
kbf       table     gkmat*8+3, 20
kbl       table     gkmat*8+4, 20
kup       =         powoftwo(krise)
adu       dust2     1, kden*kv+1
anoi      rand      1, 2
aev       follow2   abs(adu), .0001, .0008+.002*gkrough
abt       =         adu*1.5+anoi*aev*.9
a1        butterbp  abt, limit(kfr*kup/ksz^.4, 80, 15000), kwd
a2        reson     abt, limit(kbf*kup/ksz^.6, 40, 9000), kbf*.5, 1
aout      =         (a1*1.8+a2*kbl*2.4)*(.3+kv*.7)
          xout      aout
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
iamp      ampmidi   .7
kbend     pchbend                     ; FROM -1 TO 1
kcps      =         icps*semitone(kbend*2) ; TWO SEMITONES UP OR DOWN
kx        linseg    0, i(gktime), 1, 1, 1
kj        randomi   0, 1, 5/gktime+3, 3
kjk       =         1-gkjerk+gkjerk*(kj > .45 ? 1.3 : .05) ; THE HAND STOPS AND PULLS AGAIN
          if        gkhand == 0 then
kv        =         (kx < 1 ? sin(kx*3.14159)^.4 : 0)*kjk
kri       =         kx*gkrise
          else
kv        =         kjk*(.6+.4*kj)
kph       phasor    1/gktime
kri       =         kph*gkrise
          endif
kv        portk     kv, .006
kgo       =         (gkhand == 0 ? (kx < 1 ? 1 : 0) : 1)
kgo       portk     kgo, .005
kenv      linsegr   0, .004, 1, 1, 1, .03, 0
atr       Tear      kv, kri, 261.626/kcps*gksize
at2       Tear      kv*.8, kri*.9, 261.626/kcps*gksize*1.1
gaL       =         gaL+(atr*(1-kx*.5)+at2*.3)*kgo*kenv*iamp
gaR       =         gaR+(at2*(1-kx*.5)+atr*.3)*kgo*kenv*iamp
          endin

          instr     90                ; READS THE MIDI CONTROLLERS
kstatus, kchan, kdata1, kdata2 midiin
gknewcc   =         (kstatus == 176 ? 1 : 0)
gkcc      =         kdata1
gkccval   =         kdata2
kvolume   Control   "volume", 2
gkvolume  =         kvolume
kmat      Control   "mat", 3
gkmat     =         int(kmat*4+.5)
ktime     Control   "time", 4
gktime    =         0.05*80^ktime
kjerk     Control   "jerk", 5
gkjerk    =         kjerk
ksize     Control   "size", 6
gksize    =         0.4*7.5^ksize
krise     Control   "rise", 7
gkrise    =         -1+krise*3
krough    Control   "rough", 8
gkrough   =         krough
khand     Control   "hand", 9
gkhand    =         int(khand*1+.5)
kdist     Control   "dist", 10
gkdist    =         kdist
kroom     Control   "room", 11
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
