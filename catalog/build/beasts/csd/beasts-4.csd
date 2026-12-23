<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
; beasts-4.csd: It is coming
; Step 4 of 4: Build a roaring monster. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; THE FIRST VALUES OF THE CONTROLS, AND THEIR CC NUMBERS
          chnset    0.7, "volume"
          chnset    1, "cc_volume"
          chnset    0.667, "kind"
          chnset    21, "cc_kind"
          chnset    0.487, "growl"
          chnset    22, "cc_growl"
          chnset    0.5, "air"
          chnset    23, "cc_air"
          chnset    0.8, "gape"
          chnset    24, "cc_gape"
          chnset    0.5, "rage"
          chnset    25, "cc_rage"
          chnset    0.333, "size"
          chnset    26, "cc_size"
          chnset    0.63, "len"
          chnset    27, "cc_len"
          chnset    0, "steps"
          chnset    28, "cc_steps"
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
ikind     chnget    "kind"
gkkind    init      int(ikind*3+.5)
igrowl    chnget    "growl"
gkgrowl   init      12*7.5^igrowl
iair      chnget    "air"
gkair     init      iair
igape     chnget    "gape"
gkgape    init      igape
irage     chnget    "rage"
gkrage    init      irage
isize     chnget    "size"
gksize    init      0.5+isize*1.5
ilen      chnget    "len"
gklen     init      0.4*15^ilen
isteps    chnget    "steps"
gksteps   init      isteps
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

; ONE STEP OF SOMETHING HEAVY
          instr     10
kf        expon     70, .5, 24
aenv      expon     1, p3, .001
atum      poscil    aenv, kf
anoi      rand      1, 2
agr       butterlp  anoi*aenv, 350
adust     butterbp  anoi*aenv^3, 1800, 1500
aout      =         (atum+agr*1.5+adust*.15)*p4
gaL       =         gaL+aout*sqrt(1-p5)
gaR       =         gaR+aout*sqrt(p5)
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
iamp      ampmidi   .7
kbend     pchbend                     ; FROM -1 TO 1
kcps      =         icps*semitone(kbend*2) ; TWO SEMITONES UP OR DOWN
ilen      =         i(gklen)
kpush     linseg    0, ilen*.12, 1, ilen*.4, .85, ilen*.48, 0, 1, 0 ; THE LUNGS
kjit      jspline   .25, 3, 15
kgrw      =         gkgrowl*kcps/261.626*(.6+.7*kpush)*(1+kjit)
apls      mpulse    1, 1/kgrw
apls      butterlp  apls, 2500
anoi      rand      1, 2
asrc      =         apls*14*(1-gkair*.6)+anoi*gkair*.35
kop       =         kpush*gkgape      ; PRESSURE OPENS THE MOUTH
a1        reson     asrc, (180+420*kop)/gksize, 90, 1
a2        reson     asrc, (520+800*kop)/gksize, 150, 1
a3        reson     asrc, (1500+1200*kop)/gksize, 350, 1
abody     =         a1*1.4+a2+a3*.6
kdr       =         1+gkrage*14
abody     =         tanh(abody*kdr)/(kdr^.35)
          if        gkkind == 1 then  ; DRAGON: THE FIRE IN THE THROAT
acr       dust2     1, 400
afire     butterbp  anoi*.4+acr*2, 900+1800*kop, 1600
abody     =         abody*.6+afire*kpush*1.1
          elseif    gkkind == 2 then  ; DINOSAUR: A SCREAM ON TOP
kscr      =         (420+900*kop)*(1+kjit*.15)*kcps/261.626
ascr      vco2      1, kscr
asc2      vco2      1, kscr*1.063
ascr      butterbp  ascr+asc2, 1700, 1800
abody     =         abody*.8+ascr*kpush*kpush*.55
          elseif    gkkind == 3 then  ; ZOMBIE: A TIRED HUMAN VOICE
kmoan     =         (85+25*kpush)*(1+kjit*.3)*kcps/261.626
amoan     vco2      1, kmoan
am1       reson     amoan, 450+150*kop, 80, 1
am2       reson     amoan, 950, 120, 1
abody     =         abody*.45+(am1+am2)*.9
          endif
aout      =         abody*kpush*.7
kst       metro     .75
kleft     init      0
          if        kst == 1 && gksteps > 0 then
kleft     =         1-kleft
          event     "i", 10, 0, .9, gksteps*iamp*1.1, .3+.4*kleft
          endif
gaL       =         gaL+aout*iamp
gaR       =         gaR+aout*iamp
          endin

          instr     90                ; READS THE MIDI CONTROLLERS
kstatus, kchan, kdata1, kdata2 midiin
gknewcc   =         (kstatus == 176 ? 1 : 0)
gkcc      =         kdata1
gkccval   =         kdata2
kvolume   Control   "volume", 2
gkvolume  =         kvolume
kkind     Control   "kind", 3
gkkind    =         int(kkind*3+.5)
kgrowl    Control   "growl", 4
gkgrowl   =         12*7.5^kgrowl
kair      Control   "air", 5
gkair     =         kair
kgape     Control   "gape", 6
gkgape    =         kgape
krage     Control   "rage", 7
gkrage    =         krage
ksize     Control   "size", 8
gksize    =         0.5+ksize*1.5
klen      Control   "len", 9
gklen     =         0.4*15^klen
ksteps    Control   "steps", 10
gksteps   =         ksteps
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
