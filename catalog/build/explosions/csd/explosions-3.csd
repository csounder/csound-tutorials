<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
; explosions-3.csd: It falls, and the ears ring
; Step 3 of 3: Build explosions and bombs. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; THE FIRST VALUES OF THE CONTROLS, AND THEIR CC NUMBERS
          chnset    0.7, "volume"
          chnset    1, "cc_volume"
          chnset    0.5, "size"
          chnset    21, "cc_size"
          chnset    0.7, "sub"
          chnset    22, "cc_sub"
          chnset    0.5, "fire"
          chnset    23, "cc_fire"
          chnset    0, "suck"
          chnset    24, "cc_suck"
          chnset    0.5, "debris"
          chnset    25, "cc_debris"
          chnset    0, "ring"
          chnset    26, "cc_ring"
          chnset    0, "fall"
          chnset    27, "cc_fall"
          chnset    0.291, "km"
          chnset    28, "cc_km"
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
