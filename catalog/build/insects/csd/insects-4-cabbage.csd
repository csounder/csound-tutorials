<Cabbage>
form caption("Build bees, crickets and cicadas 4") size(742, 410), colour(20, 22, 42), pluginId("Miy2")
label bounds(14, 12, 460, 20) text("A summer night") align("left") fontColour(255, 210, 31)
combobox bounds(552, 10, 176, 24) channel("learn") value(1) text("MIDI learn off", "Output Volume", "Insect Insect", "Flight Nervous", "Flight Comes and goes", "Song Warm night", "Song Pulses", "Meadow How many", "Place Distance", "Place Reverb")
rslider bounds(14, 46, 88, 88) channel("volume") range(0, 1, 0.7, 1, 0.001) text("Volume") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(36, 134, 44, 22) channel("cc_volume") range(0, 127, 1, 1, 1) fontColour(255, 210, 31)
rslider bounds(118, 46, 88, 88) channel("kind") range(0, 1, 0.75, 1, 0.001) text("Insect") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(140, 134, 44, 22) channel("cc_kind") range(0, 127, 21, 1, 1) fontColour(255, 210, 31)
rslider bounds(222, 46, 88, 88) channel("nerv") range(0, 1, 0.4, 1, 0.001) text("Nervous") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(244, 134, 44, 22) channel("cc_nerv") range(0, 127, 22, 1, 1) fontColour(255, 210, 31)
rslider bounds(326, 46, 88, 88) channel("near") range(0, 1, 0.6, 1, 0.001) text("Comes and goes") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(348, 134, 44, 22) channel("cc_near") range(0, 127, 23, 1, 1) fontColour(255, 210, 31)
rslider bounds(430, 46, 88, 88) channel("temp") range(0, 1, 0.567, 1, 0.001) text("Warm night") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(452, 134, 44, 22) channel("cc_temp") range(0, 127, 24, 1, 1) fontColour(255, 210, 31)
rslider bounds(534, 46, 88, 88) channel("puls") range(0, 1, 0.286, 1, 0.001) text("Pulses") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(556, 134, 44, 22) channel("cc_puls") range(0, 127, 25, 1, 1) fontColour(255, 210, 31)
rslider bounds(638, 46, 88, 88) channel("many") range(0, 1, 0.429, 1, 0.001) text("How many") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(660, 134, 44, 22) channel("cc_many") range(0, 127, 26, 1, 1) fontColour(255, 210, 31)
rslider bounds(14, 164, 88, 88) channel("dist") range(0, 1, 0.15, 1, 0.001) text("Distance") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(36, 252, 44, 22) channel("cc_dist") range(0, 127, 27, 1, 1) fontColour(255, 210, 31)
rslider bounds(118, 164, 88, 88) channel("room") range(0, 1, 0.2, 1, 0.001) text("Reverb") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(140, 252, 44, 22) channel("cc_room") range(0, 127, 28, 1, 1) fontColour(255, 210, 31)
keyboard bounds(14, 302, 714, 96)
</Cabbage>
<CsoundSynthesizer>
<CsOptions>
-n -d -+rtmidi=NULL -M0
</CsOptions>
<CsInstruments>
; insects-4.csd: A summer night
; Step 4 of 4: Build bees, crickets and cicadas. Classic style.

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
inerv     chnget    "nerv"
gknerv    init      inerv
inear     chnget    "near"
gknear    init      inear
itemp     chnget    "temp"
gktemp    init      5+itemp*30
ipuls     chnget    "puls"
gkpuls    init      1+ipuls*7
imany     chnget    "many"
gkmany    init      1+imany*7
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

; WINGS. THE KIND DECIDES HOW FAST THEY BEAT
          opcode    Wings, a, ki
krel, iseed xin
kbase     =         (gkkind == 1 ? 170 : (gkkind == 2 ? 480 : 225))
kwob      jspline   gknerv*.12, 1, 6
kdrift    jspline   .03, .1, .5
kfrq      =         kbase*krel*(1+kwob+kdrift)*(1+iseed*.03)
aw1       vco2      1, kfrq
aw2       vco2      .6, kfrq*2.01, 2, .3
arough    rand      .25, 2
abuzz     =         (aw1+aw2)*(.85+arough)
aout      resonx    abuzz, kfrq*4, kfrq*4, 1, 1
aout      =         aout*.25+abuzz*.12
          xout      aout
          endop

; IT FLIES AROUND YOUR HEAD
          opcode    Flight, aa, aki
ain, kspd, iph xin
kx        jspline   1, .15, .15+kspd
ky        jspline   1, .15, .15+kspd
kd        =         sqrt(kx*kx+ky*ky)
klev      =         1/(1+gknear*(kd*4+.2))
apan      interp    .5+limit(kx, -1, 1)*.48
adop      vdelay3   ain, a(portk(2+kd*4*gknear, .05)), 30 ; A LITTLE DOPPLER
adop      butterlp  adop, 1500+9000*klev
aoL       =         adop*klev*sqrt(1-apan)
aoR       =         adop*klev*sqrt(apan)
          xout      aoL, aoR
          endop

; ONE CRICKET. ITS CLOCK IS THE TEMPERATURE
          opcode    Cricket, a, ki
krel, iseed xin
kchirp    =         (gktemp+2)/8*(1+iseed*.04) ; CHIRPS IN A SECOND: AMOS DOLBEAR WROTE THIS LAW IN 1897
kph       phasor    kchirp, iseed*.37
kn        =         int(gkpuls+.5)
kin       =         kph/.55
kp        =         frac(kin*kn)
kpul      =         (kin < 1 ? sin(kp*3.14159)^1.5 : 0)
kpul      portk     kpul, .001
kfrq      =         4600*krel*(1+iseed*.017)
kbend     =         kfrq*(1-.02*kp)
a1        poscil    kpul, kbend
a2        poscil    kpul*.12, kbend*2
aout      =         (a1+a2)*.6
          xout      aout
          endop

; ONE CICADA: A DRUM THAT CLICKS 200 TIMES A SECOND
          opcode    Cicada, a, ki
krel, iseed xin
krt       =         210*krel*(1+iseed*.05)
apls      vco2      1, krt, 2, .12
anoi      rand      1, 2
asrc      =         (apls*.5+.5)*anoi
aout      reson     asrc, 5200*krel, 900, 1
aou2      reson     asrc, 7400*krel, 1200, 1
kswell    poscil    .35, .13+iseed*.03
aout      =         (aout+aou2*.5)*(.6+kswell)*.7
          xout      aout
          endop

; A MEADOW: EVERY INSECT CALLS THE NEXT ONE
          opcode    Meadow, aa, ki
krel, inum xin
          if        gkkind < 3 then
abug      Wings     krel, inum
          elseif    gkkind == 3 then
abug      Cricket   krel, inum
          else
abug      Cicada    krel, inum
          endif
kon       limit     gkmany-inum, 0, 1
klev      =         kon/(1+inum*.35)
ipan      =         frac(.5+inum*.382)
aoL       =         abug*klev*sqrt(1-ipan)
aoR       =         abug*klev*sqrt(ipan)
          if        inum < 7 then
anL, anR  Meadow    krel, inum+1
aoL       =         aoL+anL
aoR       =         aoR+anR
          endif
          xout      aoL, aoR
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
aL, aR    Meadow    krel, 0
kenv      madsr     .4, .1, 1, .6
gaL       =         gaL+aL*kenv*.6*iamp
gaR       =         gaR+aR*kenv*.6*iamp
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
knerv     Control   "nerv", 4
gknerv    =         knerv
knear     Control   "near", 5
gknear    =         knear
ktemp     Control   "temp", 6
gktemp    =         5+ktemp*30
kpuls     Control   "puls", 7
gkpuls    =         1+kpuls*7
kmany     Control   "many", 8
gkmany    =         1+kmany*7
kdist     Control   "dist", 9
gkdist    =         kdist
kroom     Control   "room", 10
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
