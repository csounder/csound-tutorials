<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
; crash-2.csd: Metal
; Step 2 of 3: Build screeching tires and a car crash. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; THE FIRST VALUES OF THE CONTROLS, AND THEIR CC NUMBERS
          chnset    0.7, "volume"
          chnset    1, "cc_volume"
          chnset    0, "act"
          chnset    21, "cc_act"
          chnset    0.595, "skid"
          chnset    22, "cc_skid"
          chnset    0.7, "squeal"
          chnset    23, "cc_squeal"
          chnset    0.459, "grip"
          chnset    24, "cc_grip"
          chnset    0.35, "mass"
          chnset    25, "cc_mass"
          chnset    0.7, "crunch"
          chnset    26, "cc_crunch"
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
iskid     chnget    "skid"
gkskid    init      0.3*16.6667^iskid
isqueal   chnget    "squeal"
gksqueal  init      isqueal
igrip     chnget    "grip"
gkgrip    init      500*3.6^igrip
imass     chnget    "mass"
gkmass    init      0.5+imass*2
icrunch   chnget    "crunch"
gkcrunch  init      icrunch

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

; TIRES. P4 LEVEL, P5 PITCH
          instr     10
kx        line      0, p3, 1
kslow     =         1-.45*kx*kx       ; THE CAR GETS SLOWER
k1        jspline   .035, 4, 14
k2        jspline   .05, 3, 11
kf        =         p5*kslow*(1+k1)
a1        vco2      .5, kf, 4, .3
a2        vco2      .45, kf*1.127*(1+k2), 4, .35 ; FOUR TIRES, FOUR PITCHES
a3        vco2      .35, kf*.914*(1-k2), 4, .3
anoi      rand      1, 2
asq       =         (a1+a2+a3)*(1+anoi*.35)
asq       butterbp  asq, kf*1.6, kf*2.2
arub      butterbp  anoi, 1400*kslow, 1600
aenv      linseg    0, .05, 1, p3-.13, .8, .08, 0
aout      =         (asq*gksqueal*.9+arub*(1.1-gksqueal)*.7)*aenv*p4
gaL       =         gaL+aout*.8
gaR       =         gaR+aout
          endin

; METAL. P4 LEVEL, P5 WEIGHT
          instr     11
aclk      linseg    0, .001, 1, .006, 0, 1, 0
anoi      rand      1, 2
kden      expon     900, p3, 6
acr       dust2     1, kden           ; IT FOLDS: MANY SMALL HITS, THEN FEWER
aex       =         aclk*(1+anoi)+acr*gkcrunch*.8
a1        mode      aex, 71/p5, 9
a2        mode      aex, 187/p5, 16
a3        mode      aex, 311/p5, 25
a4        mode      aex, 548/p5, 35
a5        mode      aex, 893/p5, 45
a6        mode      aex, 1467/p5, 50
a7        mode      aex, 2310/p5, 60
amet      =         (a1*.5+a2*.8+a3+a4*1.3+a5*1.5+a6*2+a7*2.3)*.012
aenv      expon     1, p3, .003
kcf       expon     7000, p3*.4, 300
abng      butterlp  anoi*aenv, kcf
athud     poscil    aenv, 48/p5^.5
aout      =         tanh((amet*1.6+abng*1.1+athud*.9)*2)*p4
gaL       =         gaL+aout
gaR       =         gaR+aout*.85
          endin

          instr     1                 ; ONE NOTE OF THE KEYBOARD
icps      cpsmidi
iamp      ampmidi   .7
kbend     pchbend                     ; FROM -1 TO 1
kcps      =         icps*semitone(kbend*2) ; TWO SEMITONES UP OR DOWN
isz       =         i(gkmass)*261.626/icps
          if        i(gkact) == 0 || i(gkact) == 2 then
          event_i   "i", 10, 0, i(gkskid), iamp, i(gkgrip)
          endif
ihit      =         (i(gkact) == 2 ? i(gkskid)-.03 : 0)
          if        i(gkact) > 0 then
          event_i   "i", 11, ihit, 1.6, iamp, isz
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
kskid     Control   "skid", 4
gkskid    =         0.3*16.6667^kskid
ksqueal   Control   "squeal", 5
gksqueal  =         ksqueal
kgrip     Control   "grip", 6
gkgrip    =         500*3.6^kgrip
kmass     Control   "mass", 7
gkmass    =         0.5+kmass*2
kcrunch   Control   "crunch", 8
gkcrunch  =         kcrunch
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
