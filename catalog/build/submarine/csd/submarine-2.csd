<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
; submarine-2.csd: The diver
; Step 2 of 4: Build sonar, torpedoes, depth charges and scuba. Classic style.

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
          chnset    0.5, "depth"
          chnset    25, "cc_depth"
          chnset    0.5, "bub"
          chnset    27, "cc_bub"
          chnset    0.455, "size"
          chnset    28, "cc_size"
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
idepth    chnget    "depth"
gkdepth   init      idepth
ibub      chnget    "bub"
gkbub     init      ibub
isize     chnget    "size"
gksize    init      0.4*7.5^isize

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

          instr     1                 ; ONE NOTE OF THE KEYBOARD
icps      cpsmidi
iamp      ampmidi   .7
kbend     pchbend                     ; FROM -1 TO 1
kcps      =         icps*semitone(kbend*2) ; TWO SEMITONES UP OR DOWN
          if        i(gkact) == 0 || i(gkact) > 1 then
          event_i   "i", 10, 0, 1.6, iamp, i(gkping)*icps/261.626, .5
          event_i   "i", 10, .9+i(gkdepth)*1.5, 1.4, iamp*i(gkecho)*.35, i(gkping)*icps/261.626*.985, .75
          else
          event_i   "i", 12, 0, 4.4, iamp
          endif
kwait     init      .05
kwait     =         kwait-ksmps/sr
          if        gkact == 1 && kwait <= 0 then
kwait     =         4.7
          event     "i", 12, 4.7, 4.4, iamp
          endif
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
kdepth    Control   "depth", 7
gkdepth   =         kdepth
kbub      Control   "bub", 9
gkbub     =         kbub
ksize     Control   "size", 10
gksize    =         0.4*7.5^ksize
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
