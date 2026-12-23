<Cabbage>
form caption("Build an axe, a saw and a drill 3") size(742, 410), colour(20, 22, 42), pluginId("Lqg8")
label bounds(14, 12, 460, 20) text("At work") align("left") fontColour(255, 210, 31)
combobox bounds(552, 10, 176, 24) channel("learn") value(1) text("MIDI learn off", "Output Volume", "Tool Tool", "Tool Material", "Tool Size", "Work Force", "Work Speed", "Work Splinters", "Work Goes on", "Place Distance", "Place Reverb")
rslider bounds(14, 46, 88, 88) channel("volume") range(0, 1, 0.7, 1, 0.001) text("Volume") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(36, 134, 44, 22) channel("cc_volume") range(0, 127, 1, 1, 1) fontColour(255, 210, 31)
rslider bounds(118, 46, 88, 88) channel("tool") range(0, 1, 0, 1, 0.001) text("Tool") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(140, 134, 44, 22) channel("cc_tool") range(0, 127, 21, 1, 1) fontColour(255, 210, 31)
rslider bounds(222, 46, 88, 88) channel("mat") range(0, 1, 0, 1, 0.001) text("Material") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(244, 134, 44, 22) channel("cc_mat") range(0, 127, 22, 1, 1) fontColour(255, 210, 31)
rslider bounds(326, 46, 88, 88) channel("size") range(0, 1, 0.455, 1, 0.001) text("Size") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(348, 134, 44, 22) channel("cc_size") range(0, 127, 23, 1, 1) fontColour(255, 210, 31)
rslider bounds(430, 46, 88, 88) channel("force") range(0, 1, 0.6, 1, 0.001) text("Force") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(452, 134, 44, 22) channel("cc_force") range(0, 127, 24, 1, 1) fontColour(255, 210, 31)
rslider bounds(534, 46, 88, 88) channel("speed") range(0, 1, 0.465, 1, 0.001) text("Speed") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(556, 134, 44, 22) channel("cc_speed") range(0, 127, 25, 1, 1) fontColour(255, 210, 31)
rslider bounds(638, 46, 88, 88) channel("chips") range(0, 1, 0.5, 1, 0.001) text("Splinters") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(660, 134, 44, 22) channel("cc_chips") range(0, 127, 26, 1, 1) fontColour(255, 210, 31)
rslider bounds(14, 164, 88, 88) channel("work") range(0, 1, 1, 1, 0.001) text("Goes on") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(36, 252, 44, 22) channel("cc_work") range(0, 127, 27, 1, 1) fontColour(255, 210, 31)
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
; woodshop-3.csd: At work
; Step 3 of 3: Build an axe, a saw and a drill. Classic style.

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
itool     chnget    "tool"
gktool    init      int(itool*3+.5)
imat      chnget    "mat"
gkmat     init      int(imat*1+.5)
isize     chnget    "size"
gksize    init      0.4*7.5^isize
iforce    chnget    "force"
gkforce   init      iforce
ispeed    chnget    "speed"
gkspeed   init      0.3*13.3333^ispeed
ichips    chnget    "chips"
gkchips   init      ichips
iwork     chnget    "work"
gkwork    init      int(iwork*1+.5)
idist     chnget    "dist"
gkdist    init      idist
iroom     chnget    "room"
gkroom    init      iroom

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

; THE AXE. P4 LEVEL, P5 SIZE, P6 PLACE
          instr     10
acl       linseg    0, .0004, 1, .0025, 0, 1, 0
anoi      rand      1, 2
          if        i(gkmat) == 0 then
a1        mode      acl, 118/p5^.6, 9 ; THE TRUNK
a2        mode      acl, 265/p5^.6, 11
a3        mode      acl, 590/p5^.5, 12
a4        mode      acl, 1320/p5^.4, 12
arg       =         (a1*.012+a2*.014+a3*.014+a4*.01)*2
          else
a1        mode      acl, 890/p5^.6, 210
a2        mode      acl, 2370/p5^.6, 260
a3        mode      acl, 4150/p5^.5, 260
arg       =         (a1+a2+a3)*.035
          endif
aen       expon     1, .06, .001
asp       expon     1, .22, .001
acr       dust2     1, 500          ; FIBERS TEAR
acr       =         acr*asp
acr       butterbp  acr, 2300, 2600
aout      =         (arg+acl*anoi*.7+anoi*aen*.12+acr*gkchips*2.2*(1-gkmat))*p4
aout      =         tanh(aout*1.5)
gaL       =         gaL+aout*sqrt(1-p6)
gaR       =         gaR+aout*sqrt(p6)
          endin

; THE HAND SAW. P4 LEVEL, P5 SIZE, P6 PLACE, P7 FORWARD 1 OR BACK 0
          instr     11
kx        line      0, p3, 1
kv        =         sin(kx*3.14159)^.7 ; THE SPEED OF THE ARM
kte       =         (60+170*kv)/p5^.3 ; TEETH IN A SECOND
ate       mpulse    1, 1/kte
aev       follow2   ate, .0003, .003
anoi      rand      1, 2
abt       =         aev*(.5+anoi)
a1        reson     abt, 420/p5^.5, 200, 1
a2        reson     abt, 1250/p5^.4, 500, 1
a3        butterbp  anoi*(.3+aev), 3600+1600*kv, 3500
kws       jspline   .04, 3, 9
asg       poscil    .07, (760+420*kv)/p5^.5*(1+kws) ; THE BLADE SINGS
aout      =         ((a1*1.4+a2*1.8)*(1-gkmat*.6)+a3*(.6+gkmat)+asg*(1+gkmat*3))*kv*(.45+p7*.55)*p4*1.3
gaL       =         gaL+aout*sqrt(1-p6)
gaR       =         gaR+aout*sqrt(p6)
          endin

; A MACHINE: CIRCULAR SAW OR DRILL
          opcode    Machine, a, kkk
krel, kpress, khand xin
kld       =         kpress*gkforce    ; UNDER LOAD IT GETS SLOWER
krp       =         (gktool == 2 ? 62 : 28)*gkspeed*krel*(1-kld*.3)*khand
kj        jspline   .02+.05*kld, 5, 20
km        =         krp*(1+kj)
a1        vco2      .3, km*9, 2, .3   ; THE MOTOR
a2        vco2      .25, km*17.3
a3        poscil    .2, km*41         ; THE GEARS
anoi      rand      1, 2
abi       phasor    km*(gktool == 2 ? 24 : 2)
agt       =         (1-abi)^3
          if        gkmat == 0 then
act       butterbp  anoi*agt, 900+1500*kld, 1600
a4        reson     act, 480/gksize^.5, 180, 1
act       =         act*2+a4*1.2
          else                        ; METAL SCREAMS
kch       jspline   .03, 2, 8
as1       vco2      .4, 2350*krel*(1+kch), 4, .3
as2       vco2      .3, 3170*krel*(1-kch), 4, .3
act       butterhp  anoi*agt, 3000
act       =         act*1.4+(as1+as2)*(.4+agt)*.8
          endif
aout      =         (a1+a2+a3)*khand*(1-kld*.25)+act*kld*khand*1.3
aout      =         tanh(aout*1.4)*.7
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
isz       =         261.626/icps
isz       =         isz*i(gksize)
          if        i(gktool) == 0 then
          event_i   "i", 10, 0, .9, iamp*(.4+i(gkforce)*.6), isz, .5
          endif
khd       linsegr   0, .18, 1, 1, 1, .35, 0
kph       phasor    .23*gkspeed^.5
kpr       portk     (kph > .16 && kph < .8 ? 1 : 0), .12
kpr       =         (gkwork == 1 ? kpr : 1)
amc       Machine   (kcps/261.626)^.3, kpr, khd
kis       =         (gktool > 1 ? 1 : 0)
kwait     init      .05
kwait     =         kwait-ksmps/sr
          if        gktool < 2 && kwait <= 0 then
kv        random    .7, 1
kt        random    .93, 1.08
kfw       init      0
kfw       =         1-kfw
          if        gktool == 0 && gkwork == 1 then
kwait     =         1.5/gkspeed*kt
          event     "i", 10, kwait, .9, iamp*kv*(.4+gkforce*.6), isz*kt, .5
          elseif    gktool == 1 then
          event     "i", 11, 0, .42/gkspeed*kt, iamp*kv*(kfw == 1 ? 1 : .8), isz, .5, kfw
kwait     =         .47/gkspeed*kt
          else
kwait     =         .1
          endif
          endif
gaL       =         gaL+amc*kis*khd*iamp
gaR       =         gaR+amc*kis*khd*iamp
          endin

          instr     90                ; READS THE MIDI CONTROLLERS
kstatus, kchan, kdata1, kdata2 midiin
gknewcc   =         (kstatus == 176 ? 1 : 0)
gkcc      =         kdata1
gkccval   =         kdata2
kvolume   Control   "volume", 2
gkvolume  =         kvolume
ktool     Control   "tool", 3
gktool    =         int(ktool*3+.5)
kmat      Control   "mat", 4
gkmat     =         int(kmat*1+.5)
ksize     Control   "size", 5
gksize    =         0.4*7.5^ksize
kforce    Control   "force", 6
gkforce   =         kforce
kspeed    Control   "speed", 7
gkspeed   =         0.3*13.3333^kspeed
kchips    Control   "chips", 8
gkchips   =         kchips
kwork     Control   "work", 9
gkwork    =         int(kwork*1+.5)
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
