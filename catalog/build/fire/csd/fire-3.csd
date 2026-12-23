<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
; fire-3.csd: Popcorn
; Step 3 of 3: Build fire, crackle and popcorn. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; THE FIRST VALUES OF THE CONTROLS, AND THEIR CC NUMBERS
          chnset    0.7, "volume"
          chnset    1, "cc_volume"
          chnset    0, "kind"
          chnset    21, "cc_kind"
          chnset    0.465, "size"
          chnset    22, "cc_size"
          chnset    0.595, "crackle"
          chnset    23, "cc_crackle"
          chnset    0.4, "snap"
          chnset    24, "cc_snap"
          chnset    0.5, "flap"
          chnset    25, "cc_flap"
          chnset    0.3, "hiss"
          chnset    26, "cc_hiss"
          chnset    0.5, "pan"
          chnset    27, "cc_pan"
          chnset    0.558, "heat"
          chnset    28, "cc_heat"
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
isize     chnget    "size"
gksize    init      0.3*13.3333^isize
icrackle  chnget    "crackle"
gkcrackle init      0.3*200^icrackle
isnap     chnget    "snap"
gksnap    init      isnap
iflap     chnget    "flap"
gkflap    init      iflap
ihiss     chnget    "hiss"
gkhiss    init      ihiss
ipan      chnget    "pan"
gkpan     init      ipan
iheat     chnget    "heat"
gkheat    init      5*12^iheat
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

; ONE CRACK. P4 LEVEL, P5 PITCH, P6 PLACE
          instr     10
acl       linseg    0, .0002, 1, .0012, 0, 1, 0
anoi      rand      1, 2
aen       expon     1, p3, .001
aex       =         acl+anoi*aen*.35
a1        reson     aex, p5, p5*.25, 1
a2        reson     aex, p5*2.3, p5*.6, 1
aout      =         (aex*.5+a1*5+a2*3)*p4
gaL       =         gaL+aout*sqrt(1-p6)
gaR       =         gaR+aout*sqrt(p6)
          endin

; FLAMES AND HISS
          opcode    Flames, aa, k
ksz       xin
anoi      rand      1, 2
apk       pinker
kf1       jspline   1, 3, 11
kf2       jspline   1, .3, 1.2
kfl       =         limit(.5+.5*kf1+.3*kf2, 0, 2)
alow      butterlp  apk, 160/ksz+240*kfl
alow      butterlp  alow, 500
afl       =         alow*kfl*4
abd       butterbp  apk, 420/ksz^.5, 400
khs       jspline   .5, .4, 2
ahs       butterhp  anoi, 4500
aL        =         afl*gkflap+abd*gkflap*.6*(.7+.3*kf2)+ahs*gkhiss*.05*(.6+khs)
aR        delay     aL, .011
          xout      aL, aR
          endop

; ONE CORN. P4 LEVEL, P5 PITCH, P6 PLACE
          instr     11
kf        expon     p5*1.7, .02, p5
aen       expon     1, .035, .001
a1        poscil    aen, kf
acl       linseg    0, .0003, 1, .002, 0, 1, 0
anoi      rand      1, 2
am1       mode      acl, 1350, 22     ; IT HITS THE LID
am2       mode      acl, 3120, 26
aout      =         (a1*.6+acl*anoi*.7+(am1+am2)*.02*gkpan)*p4
gaL       =         gaL+aout*sqrt(1-p6)
gaR       =         gaR+aout*sqrt(p6)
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
ksz       =         gksize*261.626/kcps
kmy       =         (gkkind == 0 ? 1 : (gkkind == 1 ? 1.6 : 3.5))
kwait     init      0
kwait     =         kwait-ksmps/sr
          if        gkkind < 3 && kwait <= 0 then
ku        random    .001, 1
kv        random    0, 1
kf        random    900, 5200
kp        random    .1, .9
          event     "i", 10, 0, .03, iamp*(.12+kv^5), kf/ksz^.4, kp
kb        random    0, 1
          if        kb > 1-gksnap*.06 then ; A LOG BREAKS
          event     "i", 10, .01, .12, iamp*1.6, 480/ksz^.5, kp
          endif
kwait     =         -log(ku)/(gkcrackle*kmy)*(kb < .35 ? .08 : 1.3)
          endif
afL, afR  Flames    ksz*(gkkind == 2 ? 2 : 1)
kfg       =         (gkkind == 3 ? 0 : (gkkind == 2 ? 1.7 : 1))
kenv      linsegr   0, .4, 1, 1, 1, .6, 0
          if        i(gkkind) == 3 then
inm       =         90
ik        =         0
          while     ik < inm do
i1        random    0, 1
i2        random    0, 1
i3        random    0, 1
iwn       =         (i1+i2+i3)/3*i(gkheat) ; THE SUM OF THREE DICE IS A BELL CURVE
ilv       random    .3, 1
ifr       random    420, 900
ipl       random    .2, .8
          event_i   "i", 11, iwn, .06, iamp*ilv, ifr*icps/261.626, ipl
ik        =         ik+1
          od
          endif
gaL       =         gaL+afL*kfg*kenv*iamp
gaR       =         gaR+afR*kfg*kenv*iamp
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
ksize     Control   "size", 4
gksize    =         0.3*13.3333^ksize
kcrackle  Control   "crackle", 5
gkcrackle =         0.3*200^kcrackle
ksnap     Control   "snap", 6
gksnap    =         ksnap
kflap     Control   "flap", 7
gkflap    =         kflap
khiss     Control   "hiss", 8
gkhiss    =         khiss
kpan      Control   "pan", 9
gkpan     =         kpan
kheat     Control   "heat", 10
gkheat    =         5*12^kheat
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
