<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
; fight-1.csd: Three layers
; Step 1 of 3: Build a fist fight. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; THE FIRST VALUES OF THE CONTROLS, AND THEIR CC NUMBERS
          chnset    0.7, "volume"
          chnset    1, "cc_volume"
          chnset    0, "act"
          chnset    21, "cc_act"
          chnset    0.6, "hard"
          chnset    22, "cc_hard"
          chnset    0.5, "swing"
          chnset    23, "cc_swing"
          chnset    0.3, "bone"
          chnset    24, "cc_bone"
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
ihard     chnget    "hard"
gkhard    init      ihard
iswing    chnget    "swing"
gkswing   init      iswing
ibone     chnget    "bone"
gkbone    init      ibone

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

; THE HIT. P4 LEVEL, P5 WEIGHT, P6 PLACE, P7 KIND
          instr     10
anoi      rand      1, 2
acl       linseg    0, .0005, 1, .003, 0, 1, 0
kf        expon     (p7 == 2 ? 260 : 150)/p5, .07, (p7 == 2 ? 170 : 52)/p5
aen       expon     1, (p7 == 1 ? .2 : .11)*p5, .001
abd       poscil    aen, kf           ; THE BODY
asm       expon     1, .045*p5, .001
ame       butterbp  anoi*asm, (p7 == 2 ? 1700 : 650)/p5, 900 ; THE LEATHER
adu       expon     1, .07, .001
abn       dust2     1, 260          ; THE CABBAGE
abn       =         abn*adu
abn       butterbp  abn, 1500, 1600
aout      =         (abd*(p7 == 2 ? .3 : 1)+ame*1.8+acl*anoi*(.3+gkhard)+abn*gkbone*3)*p4
aout      =         tanh(aout*(1.2+gkhard*2))
gaL       =         gaL+aout*sqrt(1-p6)
gaR       =         gaR+aout*sqrt(p6)
          endin

; THE SWING BEFORE IT. P4 LEVEL, P5 WEIGHT, P6 PLACE
          instr     11
kx        line      0, p3, 1
ks        =         kx*kx*(1-kx)*6.7
anoi      rand      1, 2
aout      butterbp  anoi, (300+1100*ks)/p5, 450
aout      =         aout*ks*p4
gaL       =         gaL+aout*sqrt(1-p6)
gaR       =         gaR+aout*sqrt(p6)
          endin

          instr     1                 ; ONE NOTE OF THE KEYBOARD
icps      cpsmidi
iamp      ampmidi   .7
kbend     pchbend                     ; FROM -1 TO 1
kcps      =         icps*semitone(kbend*2) ; TWO SEMITONES UP OR DOWN
isz       =         261.626/icps
          event_i   "i", 11, 0, .17, iamp*i(gkswing), isz, .35
          event_i   "i", 10, .13, .5, iamp, isz, .5, (i(gkact) > 2 ? 0 : i(gkact))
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
khard     Control   "hard", 4
gkhard    =         khard
kswing    Control   "swing", 5
gkswing   =         kswing
kbone     Control   "bone", 6
gkbone    =         kbone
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
