<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
; space3d-3.csd: The room
; Step 3 of 3: Build 3D sound with Doppler. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; THE FIRST VALUES OF THE CONTROLS, AND THEIR CC NUMBERS
          chnset    0.7, "volume"
          chnset    1, "cc_volume"
          chnset    0.333, "src"
          chnset    21, "cc_src"
          chnset    1, "mix"
          chnset    22, "cc_mix"
          chnset    0.25, "path"
          chnset    23, "cc_path"
          chnset    0.667, "angle"
          chnset    24, "cc_angle"
          chnset    0.46, "speed"
          chnset    25, "cc_speed"
          chnset    0.383, "near"
          chnset    26, "cc_near"
          chnset    0.469, "far"
          chnset    27, "cc_far"
          chnset    0.5, "dop"
          chnset    28, "cc_dop"
          chnset    0.5, "air"
          chnset    14, "cc_air"
          chnset    0.15, "room"
          chnset    15, "cc_room"
          chnset    1, "learn"        ; 1 = NOT LEARNING

gaL       init      0                 ; EVERY NOTE ADDS ITS SOUND TO THESE TWO
gaR       init      0
gkcc      init      0                 ; THE LAST CONTROLLER THAT CAME IN
gkccval   init      0
gknewcc   init      0
          massign   0, 1              ; ALL MIDI CHANNELS PLAY INSTR 1
ivolume   chnget    "volume"
gkvolume  init      ivolume
isrc      chnget    "src"
gksrc     init      int(isrc*3+.5)
imix      chnget    "mix"
gkmix     init      imix
ipath     chnget    "path"
gkpath    init      int(ipath*4+.5)
iangle    chnget    "angle"
gkangle   init      -180+iangle*360
ispeed    chnget    "speed"
gkspeed   init      0.02*150^ispeed
inear     chnget    "near"
gknear    init      0.3*66.6667^inear
ifar      chnget    "far"
gkfar     init      1*200^ifar
idop      chnget    "dop"
gkdop     init      idop*2
iair      chnget    "air"
gkair     init      iair
iroom     chnget    "room"
gkroom    init      iroom

; THE FUNCTION TABLES
gisrc     ftgen     1, 0, 4, -2, 0, 2, 3, 4 ; THE NUMBERS OF THE RECORDINGS
gidru     ftgen     2, 0, 0, 1, "drumloop.aif", 0, 0, 0
gigui     ftgen     3, 0, 0, 1, "guitar.aif", 0, 0, 0
gispe     ftgen     4, 0, 0, 1, "speech1.aiff", 0, 0, 0
gigan     ftgen     5, 0, 4, -2, 1, 1.1, 1.3, 2.4 ; THEIR LEVELS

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

; FOUR SOUNDS TO WORK WITH. MIDDLE C PLAYS A RECORDING AT ITS OWN SPEED
          opcode    Source, a, k
kcps      xin
isrc      =         i(gksrc)
          if        isrc == 0 then    ; A SYNTHESIZER
a1        vco2      .5, kcps
a2        vco2      .5, kcps*1.004
kcf       expsegr   5000, .5, 900, .3, 300
aout      moogladder a1+a2, kcf, .3
          else                        ; A RECORDING IN A LOOP
ifn       table     isrc, 1
aph       phasor    kcps/261.626*ftsr(ifn)/ftlen(ifn)
aout      table3    aph, ifn, 1
          endif
ilev      table     isrc, 5
aout      =         aout*ilev
          xout      aout
          endop

; TWO EARS. THE ANGLE IS IN DEGREES: 0 IN FRONT, 90 RIGHT, 180 BEHIND
          opcode    Ears, aa, ak
ain, kang xin
krad      =         kang*.0174533
ks        =         sin(krad)
kback     =         .5-.5*cos(krad)     ; 1 WHEN IT IS BEHIND YOU
ktL       =         .4+.33*ks         ; UP TO .66 MILLISECONDS LATER ON THE FAR SIDE
ktR       =         .4-.33*ks
aeL       vdelay3   ain, a(ktL), 5
aeR       vdelay3   ain, a(ktR), 5
kcL       =         18000*(.14^limit(ks, 0, 1))*(1-kback*.45) ; THE HEAD THROWS A SHADOW
kcR       =         18000*(.14^limit(-ks, 0, 1))*(1-kback*.45)
aeL       butterlp  aeL, kcL
aeR       butterlp  aeR, kcR
aeL       =         aeL*(1-.35*limit(ks, 0, 1))
aeR       =         aeR*(1-.35*limit(-ks, 0, 1))
          xout      aeL, aeR
          endop

          instr     1                 ; ONE NOTE OF THE KEYBOARD
icps      cpsmidi
iamp      ampmidi   .8
kbend     pchbend                     ; FROM -1 TO 1
kcps      =         icps*semitone(kbend*2) ; TWO SEMITONES UP OR DOWN
asrc      Source    kcps
kenv      madsr     .003, .1, 1, .08
gaL       =         gaL+asrc*kenv*iamp
gaR       =         gaR+asrc*kenv*iamp
          endin

          instr     90                ; READS THE MIDI CONTROLLERS
kstatus, kchan, kdata1, kdata2 midiin
gknewcc   =         (kstatus == 176 ? 1 : 0)
gkcc      =         kdata1
gkccval   =         kdata2
kvolume   Control   "volume", 2
gkvolume  =         kvolume
ksrc      Control   "src", 3
gksrc     =         int(ksrc*3+.5)
kmix      Control   "mix", 4
gkmix     =         kmix
kpath     Control   "path", 5
gkpath    =         int(kpath*4+.5)
kangle    Control   "angle", 6
gkangle   =         -180+kangle*360
kspeed    Control   "speed", 7
gkspeed   =         0.02*150^kspeed
knear     Control   "near", 8
gknear    =         0.3*66.6667^knear
kfar      Control   "far", 9
gkfar     =         1*200^kfar
kdop      Control   "dop", 10
gkdop     =         kdop*2
kair      Control   "air", 11
gkair     =         kair
kroom     Control   "room", 12
gkroom    =         kroom
          endin

          instr     95                ; THE OUTPUT FOR ALL NOTES TOGETHER
aL        =         gaL*gkvolume*gkvolume*2
aR        =         gaR*gkvolume*gkvolume*2
ain       =         (aL+aR)*.5
kph       phasor    gkspeed
          if        gkpath == 0 then
kx        =         sin(gkangle*.0174533)*gknear
ky        =         cos(gkangle*.0174533)*gknear
          elseif    gkpath == 1 then
kx        =         sin(kph*6.28318)*gknear*2
ky        =         cos(kph*6.28318)*gknear*2
          elseif    gkpath == 2 then  ; FROM THE LEFT TO THE RIGHT, PAST YOUR NOSE
kx        =         (kph*2-1)*gkfar
ky        =         gknear
          elseif    gkpath == 3 then  ; A BEE THAT LIKES YOU
kx        jspline   gkfar*.3, gkspeed, gkspeed*5
ky        jspline   gkfar*.3, gkspeed, gkspeed*5
          else
kx        =         sin(kph*6.28318)*gkfar*.5
ky        =         gknear
          endif
kdis      =         sqrt(kx*kx+ky*ky)+.2
kang      =         taninv2(kx, ky)*57.2958
kdl       portk     kdis*2.94*gkdop, .02, 20 ; 2.94 MILLISECONDS FOR EVERY METER
adop      vdelay3   ain, a(kdl), 1500
kcf       =         18000/(1+kdis*gkair*.06)
adop      butterlp  adop, kcf
adop      =         adop*limit(1.5/kdis, 0, 1.6)
awL, awR  Ears      adop, kang
arL, arR  reverbsc  ain*.35, ain*.35, .82, 6500
awL       =         awL+arL*gkroom
awR       =         awR+arR*gkroom
aL        =         aL*(1-gkmix)+awL*gkmix
aR        =         aR*(1-gkmix)+awR*gkmix
          outs      tanh(aL), tanh(aR) ; TANH KEEPS THE PEAKS FROM CLIPPING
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
