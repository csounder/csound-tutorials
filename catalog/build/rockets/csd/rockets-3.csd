<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
; rockets-3.csd: Launch
; Step 3 of 3: Build a rocket launch. Classic style.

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
          chnset    0.8, "thrust"
          chnset    23, "cc_thrust"
          chnset    0.6, "crackle"
          chnset    24, "cc_crackle"
          chnset    0.771, "build"
          chnset    25, "cc_build"
          chnset    0.683, "burn"
          chnset    26, "cc_burn"
          chnset    0, "count"
          chnset    27, "cc_count"
          chnset    0.5, "bang"
          chnset    28, "cc_bang"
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
gkkind    init      int(ikind*2+.5)
isize     chnget    "size"
gksize    init      0.3*13.3333^isize
ithrust   chnget    "thrust"
gkthrust  init      ithrust
icrackle  chnget    "crackle"
gkcrackle init      icrackle
ibuild    chnget    "build"
gkbuild   init      0.05*120^ibuild
iburn     chnget    "burn"
gkburn    init      1*25^iburn
icount    chnget    "count"
gkcount   init      int(icount*1+.5)
ibang     chnget    "bang"
gkbang    init      ibang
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

; FIRE. P4 LEVEL, P5 SIZE, P6 IGNITION, P7 CLIMB
          instr     10
kup       transeg   0, p6, 2, 1, p7, 0, 1
kaw       linseg    0, p6, 0, p7, 1   ; HOW FAR AWAY IT IS
anoi      rand      1, 2
ano2      pinker
kcf       =         (120+2200*kup*kup)/(1+kaw*7)/p5^.4
alow      butterlp  anoi, kcf
arum      tone      ano2, 60/p5^.5
ksh       randomi   .5, 1.3, 11/p5^.3, 3
abod      =         (alow*2.6+arum*7*ksh)*kup*gkthrust
acr       dust2     1, (260*kup+1)/(1+kaw*3) ; THE WAVE BREAKS
acr       butterlp  acr, 5200/(1+kaw*5)
abod      =         abod+acr*gkcrackle*kup*2.2
abod      =         tanh(abod*1.7)*(1-kaw)^1.4
aend      linseg    1, p3-.3, 1, .3, 0
aout      =         abod*aend*p4
gaL       =         gaL+aout
ars       delay     aout, .007
gaR       =         gaR+ars
          endin

; A MISSILE OR A FIREWORK LEAVES. P4 LEVEL, P5 SIZE, P6 KIND
          instr     11
kx        line      0, p3, 1
anoi      rand      1, 2
acl       linseg    0, .002, 1, .09, 0, 1, 0
kf        expseg    5200, p3*.25, 2600, p3*.75, 500
ajt       butterbp  anoi, kf/p5^.3, kf
kaw       =         1/(1+kx*9)
kwh       =         (p6 == 2 ? 1 : .12)
kfw       expseg    900, p3*.3, 2100, p3*.7, 1500
awh       poscil    kwh*.4, kfw*(1+jspline:k(.02, 5, 15))
aen       linseg    0, .03, 1, p3-.05, 1, .02, 0
aout      =         (tanh(ajt*2.2)*(p6 == 2 ? .35 : 1)+awh)*kaw*aen+acl*anoi*.8
aout      =         aout*p4
kpan      =         .3+.5*kx
gaL       =         gaL+aout*sqrt(1-kpan)
gaR       =         gaR+aout*sqrt(kpan)
          endin

; THE BANG FAR AWAY. P4 LEVEL, P5 KIND
          instr     12
anoi      rand      1, 2
aenv      expon     1, p3, .001
kcf       expon     (p5 == 2 ? 3500 : 1200), .5, 90
abg       butterlp  anoi*aenv, kcf
asb       poscil    aenv, (p5 == 2 ? 70 : 42)
kdn       linseg    0, .35, 0, .05, 500, 1.4, 3, 1, 1
asp       dust2     (p5 == 2 ? .7 : 0), kdn+.01 ; THE STARS OF THE FIREWORK
asp       butterhp  asp, 1800
aout      =         (tanh((abg*2.4+asb)*1.8)+asp)*p4
gaL       =         gaL+aout
gaR       =         gaR+aout*.9
          endin

; A BEEP OF THE COUNTDOWN
          instr     13
aenv      linseg    0, .005, 1, p3-.02, 1, .015, 0
aout      poscil    aenv*p4*.3, p5
gaL       =         gaL+aout
gaR       =         gaR+aout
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
isz       =         i(gksize)*261.626/icps
ibg       =         0
          if        i(gkcount) == 1 then
ik        =         0
          while     ik < 5 do
          event_i   "i", 13, ik, .12, iamp, 880
ik        =         ik+1
          od
          event_i   "i", 13, 5, .7, iamp, 1760
ibg       =         4
          endif
          if        i(gkkind) == 0 then
          event_i   "i", 10, ibg, i(gkbuild)+i(gkburn), iamp, isz, i(gkbuild), i(gkburn)
          else
iln       =         (i(gkkind) == 2 ? 1.3 : i(gkburn)*.3+.6)
          event_i   "i", 11, ibg, iln, iamp, isz, i(gkkind)
          if        i(gkbang) > .02 then
          event_i   "i", 12, ibg+iln+.15, 2.4, iamp*i(gkbang), i(gkkind)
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
kkind     Control   "kind", 3
gkkind    =         int(kkind*2+.5)
ksize     Control   "size", 4
gksize    =         0.3*13.3333^ksize
kthrust   Control   "thrust", 5
gkthrust  =         kthrust
kcrackle  Control   "crackle", 6
gkcrackle =         kcrackle
kbuild    Control   "build", 7
gkbuild   =         0.05*120^kbuild
kburn     Control   "burn", 8
gkburn    =         1*25^kburn
kcount    Control   "count", 9
gkcount   =         int(kcount*1+.5)
kbang     Control   "bang", 10
gkbang    =         kbang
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
