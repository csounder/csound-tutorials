<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
; spaceship-3.csd: Warp
; Step 3 of 3: Build a spaceship and a warp drive. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; THE FIRST VALUES OF THE CONTROLS, AND THEIR CC NUMBERS
          chnset    0.7, "volume"
          chnset    1, "cc_volume"
          chnset    0, "act"
          chnset    21, "cc_act"
          chnset    0.465, "size"
          chnset    22, "cc_size"
          chnset    0.5, "power"
          chnset    23, "cc_power"
          chnset    0.4, "sing"
          chnset    24, "cc_sing"
          chnset    0.586, "throb"
          chnset    25, "cc_throb"
          chnset    0.3, "beeps"
          chnset    26, "cc_beeps"
          chnset    0.472, "time"
          chnset    27, "cc_time"
          chnset    0.6, "stars"
          chnset    28, "cc_stars"
          chnset    0.15, "dist"
          chnset    14, "cc_dist"
          chnset    0.2, "room"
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
iact      chnget    "act"
gkact     init      int(iact*2+.5)
isize     chnget    "size"
gksize    init      0.3*13.3333^isize
ipower    chnget    "power"
gkpower   init      ipower
ising     chnget    "sing"
gksing    init      ising
ithrob    chnget    "throb"
gkthrob   init      0.2*60^ithrob
ibeeps    chnget    "beeps"
gkbeeps   init      ibeeps
itime     chnget    "time"
gktime    init      1.5*8^itime
istars    chnget    "stars"
gkstars   init      istars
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

; THE HUM OF A SHIP
          opcode    Ship, a, kk
krel, kpow xin
kf        =         (42+30*kpow)*krel/gksize^.7
kj        jspline   .004, .2, 1
a1        vco2      .4, kf*(1+kj)
a2        vco2      .4, kf*1.503*(1-kj)
a3        vco2      .3, kf*2.007
kth       poscil    .3, gkthrob
asum      =         (a1+a2+a3)*(1+kth)
alow      moogladder asum, 160+900*kpow+120*kth, .35
as1       poscil    .12, kf*24.2*(1+kj*2)
as2       poscil    .1, kf*32.7*(1-kj)
as3       poscil    .07, kf*41.1
kto       jspline   .5, .3, 1.5
anoi      pinker
aair      butterbp  anoi, 700, 700    ; THE VENTILATION
aout      =         alow*1.5+(as1+as2*(.5+kto)+as3)*gksing+aair*.22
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

; IT FLIES PAST. P4 LEVEL, P5 SIZE, P6 PITCH
          instr     10
kph       line      0, p3, 1
anoi      rand      1, 2
kf        =         p6*(70+90*gkpower)/p5^.6
a1        vco2      .5, kf
a2        vco2      .5, kf*1.007
a3        vco2      .4, kf*2.99
asr       =         a1+a2+a3*gksing
aln       poscil    1, 27/p5^.4
ahw       =         asr*(1+.7*aln) ; AN ANIMAL THAT SCREAMS, SLOWED DOWN
ans       butterbp  anoi, 1500/p5^.4, 1800
aeng      =         tanh((ahw*.8+ans*.7)*1.6)
aL, aR    Pass      aeng, kph, 12/p5^.3
aenv      linseg    0, p3*.2, 1, p3*.6, 1, p3*.2, 0
gaL       =         gaL+aL*aenv*p4*1.8
gaR       =         gaR+aR*aenv*p4*1.8
          endin

; COMPUTERS
          opcode    Computers, a, 0
ktk       metro     1+gkbeeps*7
kdo       random    0, 1
kfr       init      1000
kgo       init      0
          if        ktk == 1 then
kgo       =         (kdo < gkbeeps*.7 ? 1 : 0)
kfr       =         600*powoftwo(int(kdo*30)/8)
          endif
kgo       =         kgo*.997^(ksmps/8)
kph       portk     kfr, .001
aout      poscil    kgo*.09, kph
          xout      aout
          endop

; THE WARP DRIVE. P4 LEVEL, P5 PITCH
          instr     11
ich       =         p3*.45            ; IT LOADS
kch       linseg    0, ich, 1, .02, 0, 1, 0
kf        expseg    55, ich, 1300, .04, 5000, p3-ich-.04, 40
a1        vco2      .4, kf*p5
a2        vco2      .4, kf*p5*1.012
a3        poscil    .4, kf*p5*3.02
anoi      rand      1, 2
asw       butterbp  anoi, kf*2, kf*1.5
aenv      linseg    0, ich*.9, .7, ich*.1, 1, .12, .25, p3-ich-.12, 0
aout      =         (a1+a2+a3*gksing+asw)*aenv*.6
abm       linseg    0, ich, 0, .004, 1, .5, .2, p3-ich-.504, 0 ; THE JUMP
asb       poscil    abm, 38
anb       butterlp  anoi*abm, 700
aout      =         tanh((aout+asb*1.6+anb*2)*1.5)
kst       linseg    0, ich, 0, .1, 1, p3-ich-.3, .3, .2, 0
acr       dust2     kst*gkstars, 90   ; THE STARS BECOME LINES
as1       reson     acr, 5200, 60, 1
as2       reson     acr, 7300, 70, 1
kpn       jspline   .45, .5, 3
gaL       =         gaL+(aout+(as1+as2)*9*(.5-kpn))*p4
gaR       =         gaR+(aout+(as1+as2)*9*(.5+kpn))*p4
          endin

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
          if        i(gkact) == 1 then
          event_i   "i", 10, 0, i(gktime), iamp, i(gksize), icps/261.626
          elseif    i(gkact) == 2 then
          event_i   "i", 11, 0, i(gktime)*1.6+1, iamp, icps/261.626/i(gksize)^.4
          endif
          if        i(gkact) == 0 then
ashp      Ship      kcps/261.626, gkpower
acmp      Computers
ashp      =         ashp+acmp*gkbeeps*2
          else
ashp      =         0
          endif
kenv      madsr     .4, .1, 1, .6
gaL       =         gaL+ashp*kenv*iamp
gaR       =         gaR+ashp*kenv*iamp
          endin

          instr     90                ; READS THE MIDI CONTROLLERS
kstatus, kchan, kdata1, kdata2 midiin
gknewcc   =         (kstatus == 176 ? 1 : 0)
gkcc      =         kdata1
gkccval   =         kdata2
kvolume   Control   "volume", 2
gkvolume  =         kvolume
kact      Control   "act", 3
gkact     =         int(kact*2+.5)
ksize     Control   "size", 4
gksize    =         0.3*13.3333^ksize
kpower    Control   "power", 5
gkpower   =         kpower
ksing     Control   "sing", 6
gksing    =         ksing
kthrob    Control   "throb", 7
gkthrob   =         0.2*60^kthrob
kbeeps    Control   "beeps", 8
gkbeeps   =         kbeeps
ktime     Control   "time", 9
gktime    =         1.5*8^ktime
kstars    Control   "stars", 10
gkstars   =         kstars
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
