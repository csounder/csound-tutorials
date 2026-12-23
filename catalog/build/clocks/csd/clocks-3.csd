<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
; clocks-3.csd: On the square
; Step 3 of 3: Build clocks and bells. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; THE FIRST VALUES OF THE CONTROLS, AND THEIR CC NUMBERS
          chnset    0.7, "volume"
          chnset    1, "cc_volume"
          chnset    0.5, "kind"
          chnset    21, "cc_kind"
          chnset    0.6, "tick"
          chnset    22, "cc_tick"
          chnset    0.333, "tempo"
          chnset    23, "cc_tempo"
          chnset    0.25, "strike"
          chnset    24, "cc_strike"
          chnset    0.67, "ring"
          chnset    25, "cc_ring"
          chnset    1, "minor"
          chnset    26, "cc_minor"
          chnset    0.5, "beat"
          chnset    27, "cc_beat"
          chnset    0.595, "between"
          chnset    28, "cc_between"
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
gkkind    init      int(ikind*4+.5)
itick     chnget    "tick"
gktick    init      itick
itempo    chnget    "tempo"
gktempo   init      0.5*8^itempo
istrike   chnget    "strike"
gkstrike  init      istrike*12
iring     chnget    "ring"
gkring    init      0.3*66.6667^iring
iminor    chnget    "minor"
gkminor   init      iminor
ibeat     chnget    "beat"
gkbeat    init      ibeat
ibetween  chnget    "between"
gkbetween init      0.3*16.6667^ibetween
idist     chnget    "dist"
gkdist    init      idist
iroom     chnget    "room"
gkroom    init      iroom

; THE FUNCTION TABLES
; FIVE CLOCKS: TICKS IN A SECOND, SIZE OF THE CASE IN HZ, BELL IN HZ, LEVEL OF THE BELL
giclk     ftgen     20, 0, 32, -2, 5, 5200, 0, 0, 2, 1900, 1050, .5, 1, 620, 311, 1, 1.35, 1150, 700, .7, .5, 260, 196, 1.3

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

; ONE TICK. P4 LEVEL, P5 CASE, P6 TICK OR TOCK
          instr     10
acl       linseg    0, .0002, 1, .0008, 0, .004, 0, .0002, .4, .0008, 0, 1, 0 ; THE TOOTH FALLS, AND BOUNCES
ifr       =         p5*(p6 == 1 ? 1 : .86)
a1        mode      acl, ifr, 11
a2        mode      acl, ifr*2.37, 16
a3        mode      acl, ifr*4.1, 20
anoi      rand      1, 2
aout      =         ((a1+a2*.9+a3*.7)*ifr/sr*7+acl*anoi*.3)*p4
gaL       =         gaL+aout*.9
gaR       =         gaR+aout*.8
          endin

; ONE PARTIAL: LEVEL, LENGTH, FREQUENCY
          opcode    Partial, a, iii
ilv, iln, ifr xin
aenv      expon     1, i(gkring)*iln*2, .001
aout      poscil    ilv*aenv, ifr
          xout      aout
          endop

; THE CUCKOO: TWO PIPES AND A BELLOWS. P4 LEVEL, P5 FREQUENCY
          instr     12
aenv      linseg    0, .03, 1, p3-.09, .9, .06, 0
a1        poscil    aenv, p5
a2        poscil    aenv*.1, p5*3
anoi      rand      aenv*.3, 2
abr       reson     anoi, p5, 90, 1
aout      =         (a1+a2+abr)*p4*.4
gaL       =         gaL+aout
gaR       =         gaR+aout
          endin

; A BELL AFTER JEAN-CLAUDE RISSET, 1969. P4 LEVEL, P5 FREQUENCY
          instr     11
idu       =         i(gkring)
ith       =         1.25-.05*i(gkminor) ; THE THIRD OF A CHURCH BELL IS MINOR
ibt       =         i(gkbeat)*1.6
a1        Partial   1, 1, p5*.5
a2        Partial   .67, .9, p5*.5+ibt*.6
a3        Partial   1, .65, p5
a4        Partial   1.6, .55, p5+ibt
a5        Partial   2.2, .32, p5*ith
a6        Partial   1.7, .35, p5*1.5
a7        Partial   1.4, .25, p5*2
a8        Partial   1.3, .2, p5*2.51
a9        Partial   1.1, .15, p5*3.01
a10       Partial   1, .1, p5*4.1
anoi      rand      1, 2
ast       expon     1, .012, .001
aout      =         (a1+a2+a3+a4+a5+a6+a7+a8+a9+a10)*.09+ast*anoi*.12
aout      =         aout*p4
gaL       =         gaL+aout
gaR       =         gaR+aout*.92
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
iamp      ampmidi   .6
kbend     pchbend                     ; FROM -1 TO 1
kcps      =         icps*semitone(kbend*2) ; TWO SEMITONES UP OR DOWN
ikn       =         i(gkkind)
ibl       table     ikn*4+2, 20
ibv       table     ikn*4+3, 20
inm       =         int(i(gkstrike)+.5)
ik        =         0
          while     ik < inm && ibv > 0 do
iwn       =         .3+ik*i(gkbetween)
          if        ikn == 3 then
          event_i   "i", 12, iwn, .26, iamp, 740*icps/261.626
          event_i   "i", 12, iwn+.38, .34, iamp, 587*icps/261.626
          else
          event_i   "i", 11, iwn, i(gkring)*2, iamp*ibv, ibl*icps/261.626
          endif
ik        =         ik+1
          od
krt       table     gkkind*4, 20
kcs       table     gkkind*4+1, 20
ktk       metro     krt*gktempo
ktc       init      0
          if        ktk == 1 then
ktc       =         1-ktc
          event     "i", 10, 0, .15, iamp*gktick, kcs*kcps/261.626, ktc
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
gkkind    =         int(kkind*4+.5)
ktick     Control   "tick", 4
gktick    =         ktick
ktempo    Control   "tempo", 5
gktempo   =         0.5*8^ktempo
kstrike   Control   "strike", 6
gkstrike  =         kstrike*12
kring     Control   "ring", 7
gkring    =         0.3*66.6667^kring
kminor    Control   "minor", 8
gkminor   =         kminor
kbeat     Control   "beat", 9
gkbeat    =         kbeat
kbetween  Control   "between", 10
gkbetween =         0.3*16.6667^kbetween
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
