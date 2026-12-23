<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
; strikes-2.csd: The swing
; Step 2 of 3: Build a home run and a strike. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; THE FIRST VALUES OF THE CONTROLS, AND THEIR CC NUMBERS
          chnset    0.7, "volume"
          chnset    1, "cc_volume"
          chnset    0, "act"
          chnset    21, "cc_act"
          chnset    0.8, "sweet"
          chnset    22, "cc_sweet"
          chnset    0.8, "power"
          chnset    23, "cc_power"
          chnset    0.5, "swing"
          chnset    24, "cc_swing"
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
isweet    chnget    "sweet"
gksweet   init      isweet
ipower    chnget    "power"
gkpower   init      ipower
iswing    chnget    "swing"
gkswing   init      iswing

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

; BAT AND BALL. P4 LEVEL, P5 WOOD 0 OR METAL 1, P6 PLACE
          instr     10
isw       =         i(gksweet)
acl       linseg    0, .0002, 1, .0007+.002*(1-i(gkpower)), 0, 1, 0
anoi      rand      1, 2
ifr       =         (p5 == 0 ? 540 : 1850)
iq        =         (p5 == 0 ? 22 : 320)
a1        mode      acl, 172, (p5 == 0 ? 16 : 40) ; THIS ONE STINGS YOUR HANDS
a2        mode      acl, ifr, iq
a3        mode      acl, ifr*2.27, iq*.9
a4        mode      acl, ifr*3.65, iq*.8
aen       expon     1, .025, .001
aout      =         a1*.02*(1.1-isw)+(a2*1.2+a3+a4*.8)*ifr/sr*2.2*(.35+isw)+acl*anoi*1.2*(.4+isw)+anoi*aen*.25
aout      =         tanh(aout*1.6)*p4
gaL       =         gaL+aout*sqrt(1-p6)
gaR       =         gaR+aout*sqrt(p6)
          endin

; THE SWING. P4 LEVEL, P5 LENGTH, P6 PLACE
          instr     11
kx        line      0, p3, 1
ks        =         sin(kx*3.14159)^3
anoi      rand      1, 2
aout      butterbp  anoi, 250+1300*ks, 300+500*ks
aout      =         aout*ks*p4*1.3
gaL       =         gaL+aout*sqrt(1-p6)
gaR       =         gaR+aout*sqrt(p6)
          endin

          instr     1                 ; ONE NOTE OF THE KEYBOARD
icps      cpsmidi
iamp      ampmidi   .7
kbend     pchbend                     ; FROM -1 TO 1
kcps      =         icps*semitone(kbend*2) ; TWO SEMITONES UP OR DOWN
          if        i(gkact) < 2 then
          event_i   "i", 11, 0, .34, iamp*i(gkswing), 1, .4
          event_i   "i", 10, .17, .8, iamp*i(gkpower), i(gkact), .5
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
gkact     =         int(kact*2+.5)
ksweet    Control   "sweet", 4
gksweet   =         ksweet
kpower    Control   "power", 5
gkpower   =         kpower
kswing    Control   "swing", 6
gkswing   =         kswing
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
