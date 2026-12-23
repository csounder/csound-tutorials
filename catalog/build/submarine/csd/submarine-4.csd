<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
; submarine-4.csd: Inside the boat
; Step 4 of 4: Build sonar, torpedoes, depth charges and scuba. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; THE FIRST VALUES OF THE CONTROLS, AND THEIR CC NUMBERS
          chnset    0.7, "volume"
          chnset    1, "cc_volume"
          chnset    1, "act"
          chnset    21, "cc_act"
          chnset    0.465, "ping"
          chnset    22, "cc_ping"
          chnset    0.6, "echo"
          chnset    23, "cc_echo"
          chnset    0.517, "every"
          chnset    24, "cc_every"
          chnset    0.5, "depth"
          chnset    25, "cc_depth"
          chnset    0.5, "hull"
          chnset    26, "cc_hull"
          chnset    0.5, "bub"
          chnset    27, "cc_bub"
          chnset    0.455, "size"
          chnset    28, "cc_size"
          chnset    0.5, "room"
          chnset    14, "cc_room"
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
gkact     init      int(iact*4+.5)
iping     chnget    "ping"
gkping    init      500*6^iping
iecho     chnget    "echo"
gkecho    init      iecho
ievery    chnget    "every"
gkevery   init      1.5*6.66667^ievery
idepth    chnget    "depth"
gkdepth   init      idepth
ihull     chnget    "hull"
gkhull    init      ihull
ibub      chnget    "bub"
gkbub     init      ibub
isize     chnget    "size"
gksize    init      0.4*7.5^isize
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

; A PING. P4 LEVEL, P5 FREQUENCY, P6 PLACE
          instr     10
aen       linseg    0, .004, 1, .09, .8, p3-.094, 0
aen       =         aen*aen
kf        linseg    p5*1.004, p3, p5*.996
a1        poscil    aen, kf
a2        poscil    aen*.25, kf*1.007
aout      =         (a1+a2)*p4*.6
gaL       =         gaL+aout*sqrt(1-p6)
gaR       =         gaR+aout*sqrt(p6)
          endin

; ONE BUBBLE. P4 LEVEL, P5 FREQUENCY, P6 PLACE
          instr     11
aen       expon     1, p3, .001
aat       linseg    0, .002, 1, 1, 1
kf        linseg    p5, p3, p5*1.5
aout      poscil    aen*aat*p4, kf
gaL       =         gaL+aout*sqrt(1-p6)
gaR       =         gaR+aout*sqrt(p6)
          endin

; THE DIVER BREATHES IN, AND THEN OUT. P4 LEVEL
          instr     12
iin       =         p3*.4
anoi      rand      1, 2
aei       linseg    0, .06, 1, iin-.16, .9, .1, 0, 1, 0
av1       reson     anoi, 1450, 260, 1
av2       reson     anoi, 2700, 420, 1
av3       reson     anoi, 4600, 700, 1
ahi       =         (av1*.9+av2+av3*.7)*aei*.55 ; THE VALVE OF THE REGULATOR
aeo       linseg    0, iin+.15, 0, .1, 1, p3-iin-.35, .6, .1, 0
alo       butterlp  anoi, 480
ksh       randomi   .3, 1.2, 17, 3
aho       =         alo*aeo*ksh*1.3
aout      =         (ahi+aho)*p4
gaL       =         gaL+aout
gaR       =         gaR+aout*.95
kwt       init      p3*.4+.18
kwt       =         kwt-ksmps/sr
ktm       timeinsts
          if        kwt <= 0 && ktm < p3-.1 then
kfr       random    170, 900
kpl       random    .2, .8
kvv       random    .15, .5
          event     "i", 11, 0, 26/kfr, p4*kvv*gkbub*1.4, kfr/gksize, kpl
ku        random    .02, 1
kwt       =         -log(ku)/32
          endif
          endin

; A TORPEDO. P4 LEVEL, P5 SIZE
          instr     13
kx        line      0, p3, 1
anoi      rand      1, 2
acl       expon     1, .35, .001
aps       butterbp  anoi*acl, 700, 900 ; COMPRESSED AIR THROWS IT OUT
kdi       =         1/(1+kx*7)
kfr       =         (165-25*kx)/p5
ascr      vco2      .5, kfr, 2, .3
as2       vco2      .4, kfr*3.02
kbl       poscil    .4, 23
arn       butterlp  (ascr+as2)*(1+kbl), 900*kdi+120
abb       butterbp  anoi, 1500*kdi+200, 900
aeo       linseg    1, p3-.1, 1, .1, 0
aout      =         (aps*1.7+(arn*.8+abb*.5)*kdi)*aeo*p4
gaL       =         gaL+aout*(.8-kx*.3)
gaR       =         gaR+aout*(.5+kx*.3)
          endin

; AN EXPLOSION UNDER WATER. P4 LEVEL, P5 SIZE, P6 DISTANCE
          instr     14
anoi      rand      1, 2
acl       linseg    0, .001, 1, .006, 0, 1, 0
aen       expon     1, p3*.7, .001
kcf       expon     1500/(1+p6*3), .4, 60
a1        butterlp  anoi*aen, kcf
kbu       =         1+.6*sin(6.28318*2.1/p5^.4*timeinsts:k()) ; THE GAS BUBBLE GROWS AND SHRINKS
kfs       expon     58/p5^.4, p3, 24
asb       poscil    aen, kfs
aout      =         tanh((acl*anoi*(1-p6*.6)+a1*3+asb*1.6*kbu)*2)*p4
gaL       =         gaL+aout
gaR       =         gaR+aout*.92
          endin

; THE HULL GROANS. P4 LEVEL, P5 PITCH, P6 PLACE
          instr     15
kgl       jspline   .3, .5, 2.5
kst       =         p5*(1+kgl)*22     ; STEEL STICKS AND SLIPS
apl       mpulse    1, 1/(kst+8)
a1        reson     apl, p5*2, 18, 1
a2        reson     apl, p5*3.37, 26, 1
a3        reson     apl, p5*5.9, 40, 1
aen       linseg    0, p3*.3, 1, p3*.4, .7, p3*.3, 0
aout      =         tanh((a1*3+a2*2.4+a3*1.6)*5)*aen*p4*.6
gaL       =         gaL+aout*sqrt(1-p6)
gaR       =         gaR+aout*sqrt(p6)
          endin

; THE OCEAN
          opcode    Sea, aa, aa
aiL, aiR  xin
aL        butterlp  aiL, 14000*(.16^gkdepth)
aR        butterlp  aiR, 14000*(.16^gkdepth)
ae1       vdelay3   aL+aR, 420, 1500
ae2       vdelay3   aL+aR, 690, 1500
arL, arR  reverbsc  aL+ae2*.25, aR+ae1*.25, .94, 2800
aoL       =         aL+arL*gkroom*1.1
aoR       =         aR+arR*gkroom*1.1
          xout      aoL, aoR
          endop

          instr     1                 ; ONE NOTE OF THE KEYBOARD
icps      cpsmidi
iamp      ampmidi   .7
kbend     pchbend                     ; FROM -1 TO 1
kcps      =         icps*semitone(kbend*2) ; TWO SEMITONES UP OR DOWN
          if        i(gkact) == 0 then
          event_i   "i", 10, 0, 1.6, iamp, i(gkping)*icps/261.626, .5
          event_i   "i", 10, .9+i(gkdepth)*1.5, 1.4, iamp*i(gkecho)*.35, i(gkping)*icps/261.626*.985, .75
          elseif    i(gkact) == 1 then
          event_i   "i", 12, 0, 4.4, iamp
          elseif    i(gkact) == 2 then
          event_i   "i", 13, 0, 4+i(gkdepth)*4, iamp, i(gksize)*(261.626/icps)^.5
          event_i   "i", 14, 4.2+i(gkdepth)*4, 3, iamp*.7, i(gksize), .7
          elseif    i(gkact) == 3 then
          event_i   "i", 10, 0, .05, iamp*.8, 3100, .5 ; CLICK: THE FUSE
          event_i   "i", 14, .45, 3.5, iamp, i(gksize)*261.626/icps, i(gkdepth)*.7
          endif
kwait     init      .05
kwait     =         kwait-ksmps/sr
          if        gkact == 1 && kwait <= 0 then
kwait     =         4.7
          event     "i", 12, 4.7, 4.4, iamp
          endif
kw2       init      1
kw2       =         kw2-ksmps/sr
kw3       init      2.5
kw3       =         kw3-ksmps/sr
          if        gkact == 4 && kw2 <= 0 then
          event     "i", 10, 0, 1.8, iamp*.55, gkping, .7
          event     "i", 10, 1.1, 1.4, iamp*.2*gkecho, gkping*.985, .2
kw2       =         gkevery
          endif
          if        gkact == 4 && kw3 <= 0 then
kgf       random    55, 130
kgl       random    1, 2.8
kgp       random    .1, .9
          event     "i", 15, 0, kgl, iamp*gkhull*.8, kgf/gksize^.4, kgp
kr1       random    1.5, 6
kw3       =         kr1
          event     "i", 11, kr1*.4, .05, iamp*.35*gkbub, 1300, .3
          endif
a1        vco2      .3, 49*(kcps/261.626)
a2        vco2      .25, 73.7*(kcps/261.626)
amo       butterlp  a1+a2, 170
apk       pinker
avn       butterbp  apk, 480, 420
kis       =         (gkact == 4 ? 1 : 0)
kenv      linsegr   0, .8, 1, 1, 1, 1, 0
gaL       =         gaL+(amo*.7+avn*.35)*kis*kenv*iamp
gaR       =         gaR+(amo*.7+avn*.35)*kis*kenv*iamp
          endin

          instr     90                ; READS THE MIDI CONTROLLERS
kstatus, kchan, kdata1, kdata2 midiin
gknewcc   =         (kstatus == 176 ? 1 : 0)
gkcc      =         kdata1
gkccval   =         kdata2
kvolume   Control   "volume", 2
gkvolume  =         kvolume
kact      Control   "act", 3
gkact     =         int(kact*4+.5)
kping     Control   "ping", 4
gkping    =         500*6^kping
kecho     Control   "echo", 5
gkecho    =         kecho
kevery    Control   "every", 6
gkevery   =         1.5*6.66667^kevery
kdepth    Control   "depth", 7
gkdepth   =         kdepth
khull     Control   "hull", 8
gkhull    =         khull
kbub      Control   "bub", 9
gkbub     =         kbub
ksize     Control   "size", 10
gksize    =         0.4*7.5^ksize
kroom     Control   "room", 11
gkroom    =         kroom
          endin

          instr     95                ; THE OUTPUT FOR ALL NOTES TOGETHER
aL        =         gaL*gkvolume*gkvolume*2
aR        =         gaR*gkvolume*gkvolume*2
aL, aR    Sea       aL, aR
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
