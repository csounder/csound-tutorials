<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
; fight-2.csd: Uff
; Step 2 of 3: Build a fist fight. Classic style.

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
          chnset    0.333, "who"
          chnset    25, "cc_who"
          chnset    0.5, "pain"
          chnset    26, "cc_pain"
          chnset    0, "kind"
          chnset    27, "cc_kind"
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
iwho      chnget    "who"
gkwho     init      int(iwho*3+.5)
ipain     chnget    "pain"
gkpain    init      ipain
ikind     chnget    "kind"
gkkind    init      int(ikind*2+.5)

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

; A VOICE. P4 LEVEL, P5 WHO, P6 PLACE, P7 GRUNT 0, GROAN 1, SHOUT 2
          instr     12
ifr       =         (p5 == 1 ? 118 : (p5 == 2 ? 215 : 68))
iln       =         (p5 == 1 ? 1 : (p5 == 2 ? .85 : 1.3))
ivr       random    .9, 1.12
ist       =         (p7 == 0 ? 1.35 : (p7 == 1 ? 1.1 : 1.5))
ien       =         (p7 == 0 ? .75 : (p7 == 1 ? .7 : 1.1))
kf        expon     ifr*ist*ivr, p3, ifr*ien
kj        jspline   .04+.1*gkpain, 8, 30
kf        =         kf*(1+kj)
abz       vco2      1, kf, 2, .28     ; THE CORDS SLAM TOGETHER
anoi      rand      1, 2
kbr       linseg    .9, p3*.25, .2, p3*.75, .8
asr       =         abz*(1-kbr*.5)+anoi*kbr*.5
ko        linseg    .2, p3*.25, 1, p3*.75, (p7 == 2 ? 1 : .1)
kf1       =         (420+330*ko)/iln
kf2       =         (950+300*ko)/iln
a1        reson     asr, kf1, 110, 1
a2        reson     asr, kf2, 140, 1
a3        reson     asr, 2500/iln, 260, 1
aen       linseg    0, .015, 1, p3*.35, .7, p3*.65-.015, 0
aou       =         (a1*1.2+a2+a3*.45)*aen
aout      =         tanh(aou*(1.5+gkpain*3))*p4*.6
gaL       =         gaL+aout*sqrt(1-p6)
gaR       =         gaR+aout*sqrt(p6)
          endin

; HE FALLS. P4 LEVEL, P5 WEIGHT
          instr     13
          event_i   "i", 10, 0, .6, p4, p5*1.7, .5, 1
          event_i   "i", 10, .11, .5, p4*.6, p5*1.3, .42, 0
          event_i   "i", 10, .2, .4, p4*.35, p5, .6, 0
          turnoff
          endin

          instr     1                 ; ONE NOTE OF THE KEYBOARD
icps      cpsmidi
iamp      ampmidi   .7
kbend     pchbend                     ; FROM -1 TO 1
kcps      =         icps*semitone(kbend*2) ; TWO SEMITONES UP OR DOWN
isz       =         261.626/icps
iac       =         i(gkact)
          if        iac < 3 then
          event_i   "i", 11, 0, .17, iamp*i(gkswing), isz, .35
          event_i   "i", 10, .13, .5, iamp, isz, .5, iac
          elseif    iac == 3 then
          event_i   "i", 13, .05, .1, iamp, isz
          endif
          if        iac < 4 then
          if        i(gkwho) > 0 then
ivl       =         (i(gkkind) == 0 ? .18+.14*i(gkpain) : (i(gkkind) == 1 ? .7+i(gkpain)*.7 : .5))
          event_i   "i", 12, .17, ivl, iamp*(.35+i(gkpain)*.5), i(gkwho), .55, i(gkkind)
          endif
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
khard     Control   "hard", 4
gkhard    =         khard
kswing    Control   "swing", 5
gkswing   =         kswing
kbone     Control   "bone", 6
gkbone    =         kbone
kwho      Control   "who", 7
gkwho     =         int(kwho*3+.5)
kpain     Control   "pain", 8
gkpain    =         kpain
kkind     Control   "kind", 9
gkkind    =         int(kkind*2+.5)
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
