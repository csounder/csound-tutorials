<Cabbage>
form caption("Build sirens and alarms 3") size(742, 410), colour(20, 22, 42), pluginId("Pfkk")
label bounds(14, 12, 460, 20) text("It passes") align("left") fontColour(255, 210, 31)
combobox bounds(552, 10, 176, 24) channel("learn") value(1) text("MIDI learn off", "Output Volume", "Siren Siren", "Siren Low", "Siren High", "Siren Speed", "Siren Loudspeaker", "Street Drives past", "Street Time to pass", "Street How close", "Place Distance", "Place Reverb")
rslider bounds(14, 46, 88, 88) channel("volume") range(0, 1, 0.7, 1, 0.001) text("Volume") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(36, 134, 44, 22) channel("cc_volume") range(0, 127, 1, 1, 1) fontColour(255, 210, 31)
rslider bounds(118, 46, 88, 88) channel("kind") range(0, 1, 0, 1, 0.001) text("Siren") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(140, 134, 44, 22) channel("cc_kind") range(0, 127, 21, 1, 1) fontColour(255, 210, 31)
rslider bounds(222, 46, 88, 88) channel("low") range(0, 1, 0.545, 1, 0.001) text("Low") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(244, 134, 44, 22) channel("cc_low") range(0, 127, 22, 1, 1) fontColour(255, 210, 31)
rslider bounds(326, 46, 88, 88) channel("high") range(0, 1, 0.465, 1, 0.001) text("High") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(348, 134, 44, 22) channel("cc_high") range(0, 127, 23, 1, 1) fontColour(255, 210, 31)
rslider bounds(430, 46, 88, 88) channel("rate") range(0, 1, 0.523, 1, 0.001) text("Speed") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(452, 134, 44, 22) channel("cc_rate") range(0, 127, 24, 1, 1) fontColour(255, 210, 31)
rslider bounds(534, 46, 88, 88) channel("horn") range(0, 1, 0.6, 1, 0.001) text("Loudspeaker") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(556, 134, 44, 22) channel("cc_horn") range(0, 127, 25, 1, 1) fontColour(255, 210, 31)
rslider bounds(638, 46, 88, 88) channel("pass") range(0, 1, 0, 1, 0.001) text("Drives past") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(660, 134, 44, 22) channel("cc_pass") range(0, 127, 26, 1, 1) fontColour(255, 210, 31)
rslider bounds(14, 164, 88, 88) channel("time") range(0, 1, 0.622, 1, 0.001) text("Time to pass") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(36, 252, 44, 22) channel("cc_time") range(0, 127, 27, 1, 1) fontColour(255, 210, 31)
rslider bounds(118, 164, 88, 88) channel("fast") range(0, 1, 0.348, 1, 0.001) text("How close") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(140, 252, 44, 22) channel("cc_fast") range(0, 127, 28, 1, 1) fontColour(255, 210, 31)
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
; sirens-3.csd: It passes
; Step 3 of 3: Build sirens and alarms. Classic style.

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
gkkind    init      int(ikind*6+.5)
ilow      chnget    "low"
gklow     init      200*7.5^ilow
ihigh     chnget    "high"
gkhigh    init      600*6.66667^ihigh
irate     chnget    "rate"
gkrate    init      0.3*10^irate
ihorn     chnget    "horn"
gkhorn    init      ihorn
ipass     chnget    "pass"
gkpass    init      int(ipass*1+.5)
itime     chnget    "time"
gktime    init      2*7.5^itime
ifast     chnget    "fast"
gkfast    init      2+ifast*23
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

; SEVEN WAYS TO WAKE YOU
          opcode    Siren, a, k
krel      xin
kt        timeinsts
kt        =         kt*gkrate
klo       =         gklow*krel
khi       =         gkhigh*krel
kamp      =         1
kshp      =         .4
          if        gkkind == 0 then  ; WAIL
kph       =         frac(kt*.22)
kup       =         (kph < .35 ? (kph/.35)^.6 : ((1-kph)/.65)^1.3)
          elseif    gkkind == 1 then  ; YELP
kph       =         frac(kt*3.2)
kup       =         (kph < .5 ? kph*2 : 2-kph*2)
          elseif    gkkind == 2 then  ; HIGH AND LOW, AS IN EUROPE: A FOURTH
kup       =         (frac(kt*.55) < .5 ? 0 : 1)
klo       =         435*krel
khi       =         580*krel
          elseif    gkkind == 3 then  ; AIR RAID: A HEAVY WHEEL
kph       =         frac(kt*.09)
kup       =         (kph < .5 ? 1-exp(-kph*9) : exp(-(kph-.5)*6))
klo       =         150*krel
khi       =         460*krel
          elseif    gkkind == 4 then  ; SMOKE: THREE BEEPS AND A PAUSE
kph       =         frac(kt*.25)*4
kup       =         1
khi       =         3150*krel
kamp      =         (kph < 3 && frac(kph) < .5 ? 1 : 0)
          elseif    gkkind == 5 then  ; ALARM CLOCK: FOUR BEEPS
kph       =         frac(kt)
kup       =         1
khi       =         2048*krel
kamp      =         (kph < .5 && frac(kph*8) < .5 ? 1 : 0)
          else                        ; RED ALERT ON A SPACESHIP
kph       =         frac(kt*.7)
kup       =         kph
klo       =         330*krel
khi       =         880*krel
kamp      =         (kph < .8 ? 1 : 0)
          endif
kf        =         klo*((khi/klo)^kup)
kf        portk     kf, .004, 400
kamp      portk     kamp, .003
a1        vco2      .6, kf, 2, kshp
a2        vco2      .25, kf*2.003, 2, .3
aout      =         (a1+a2*(gkkind == 3 ? 1.4 : .3))*kamp
ahrn      butterbp  aout, 1500, 1700  ; A HORN LOUDSPEAKER ON THE ROOF
ahrn      =         tanh(ahrn*3)*.6
aout      =         aout*(1-gkhorn)+ahrn*gkhorn
          xout      aout
          endop

; SOMETHING PASSES BY. THE PHASE GOES FROM 0 TO 1, AND AT .5 IT IS IN FRONT OF YOU
          opcode    Pass, aa, akk
ain, kph, kfast xin
kx        =         (kph*2-1)*kfast
kdis      =         sqrt(kx*kx+1)
adel      interp    kdis*18+1
aout      vdelay3   ain, adel, 900    ; THE WAY OF THE SOUND GETS SHORTER, THEN LONGER
aout      butterlp  aout, 16000/(1+kdis*.35)
kpan      =         .5+.5*kx/kdis
aoL       =         aout*sqrt(1-kpan)/(.5+kdis*.5)
aoR       =         aout*sqrt(kpan)/(.5+kdis*.5)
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
asir      Siren     kcps/261.626
kenv      madsr     .03, .1, 1, .3
kph       linseg    0, i(gktime), 1, 1, 1
aL, aR    Pass      asir, kph, gkfast
gaL       =         gaL+(aL*gkpass*1.4+asir*(1-gkpass)*.8)*kenv*iamp
gaR       =         gaR+(aR*gkpass*1.4+asir*(1-gkpass)*.8)*kenv*iamp
          endin

          instr     90                ; READS THE MIDI CONTROLLERS
kstatus, kchan, kdata1, kdata2 midiin
gknewcc   =         (kstatus == 176 ? 1 : 0)
gkcc      =         kdata1
gkccval   =         kdata2
kvolume   Control   "volume", 2
gkvolume  =         kvolume
kkind     Control   "kind", 3
gkkind    =         int(kkind*6+.5)
klow      Control   "low", 4
gklow     =         200*7.5^klow
khigh     Control   "high", 5
gkhigh    =         600*6.66667^khigh
krate     Control   "rate", 6
gkrate    =         0.3*10^krate
khorn     Control   "horn", 7
gkhorn    =         khorn
kpass     Control   "pass", 8
gkpass    =         int(kpass*1+.5)
ktime     Control   "time", 9
gktime    =         2*7.5^ktime
kfast     Control   "fast", 10
gkfast    =         2+kfast*23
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
