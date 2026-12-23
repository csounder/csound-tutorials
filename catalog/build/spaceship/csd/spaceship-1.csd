<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
; spaceship-1.csd: On the bridge
; Step 1 of 3: Build a spaceship and a warp drive. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; THE FIRST VALUES OF THE CONTROLS, AND THEIR CC NUMBERS
          chnset    0.7, "volume"
          chnset    1, "cc_volume"
          chnset    0.465, "size"
          chnset    22, "cc_size"
          chnset    0.5, "power"
          chnset    23, "cc_power"
          chnset    0.4, "sing"
          chnset    24, "cc_sing"
          chnset    0.586, "throb"
          chnset    25, "cc_throb"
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
gksize    init      0.3*13.3333^isize
ipower    chnget    "power"
gkpower   init      ipower
ising     chnget    "sing"
gksing    init      ising
ithrob    chnget    "throb"
gkthrob   init      0.2*60^ithrob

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

          instr     1                 ; ONE NOTE OF THE KEYBOARD
icps      cpsmidi
iamp      ampmidi   .6
kbend     pchbend                     ; FROM -1 TO 1
kcps      =         icps*semitone(kbend*2) ; TWO SEMITONES UP OR DOWN
ashp      Ship      kcps/261.626, gkpower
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
ksize     Control   "size", 4
gksize    =         0.3*13.3333^ksize
kpower    Control   "power", 5
gkpower   =         kpower
ksing     Control   "sing", 6
gksing    =         ksing
kthrob    Control   "throb", 7
gkthrob   =         0.2*60^kthrob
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
