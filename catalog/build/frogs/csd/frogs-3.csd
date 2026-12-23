<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
; frogs-3.csd: The pond
; Step 3 of 3: Build a frog. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; THE FIRST VALUES OF THE CONTROLS, AND THEIR CC NUMBERS
          chnset    0.7, "volume"
          chnset    1, "cc_volume"
          chnset    0.333, "kind"
          chnset    21, "cc_kind"
          chnset    0.569, "croak"
          chnset    22, "cc_croak"
          chnset    0.4, "rise"
          chnset    23, "cc_rise"
          chnset    0.286, "size"
          chnset    24, "cc_size"
          chnset    0.507, "length"
          chnset    25, "cc_length"
          chnset    0.611, "rate"
          chnset    26, "cc_rate"
          chnset    0.6, "answ"
          chnset    27, "cc_answ"
          chnset    0.2, "wat"
          chnset    28, "cc_wat"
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
icroak    chnget    "croak"
gkcroak   init      10*20^icroak
irise     chnget    "rise"
gkrise    init      irise*2
isize     chnget    "size"
gksize    init      0.4+isize*2.1
ilength   chnget    "length"
gklength  init      0.05*30^ilength
irate     chnget    "rate"
gkrate    init      0.1*30^irate
iansw     chnget    "answ"
gkansw    init      iansw
iwat      chnget    "wat"
gkwat     init      iwat
idist     chnget    "dist"
gkdist    init      idist
iroom     chnget    "room"
gkroom    init      iroom

; THE FUNCTION TABLES
; FOUR FROGS: CLICKS, BALLOON IN HZ, WHISTLE
gifrog    ftgen     20, 0, 16, -2, 38, 260, 0, 0, 62, 1150, 0, 0, 120, 2900, 1, 0, 95, 1500, .35, 0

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

; ONE CROAK. P4 LEVEL, P5 SIZE OF THE FROG, P6 PLACE, P7 KIND
          instr     10
iclick    table     p7*4, 20          ; CLICKS IN A SECOND
ifor      table     p7*4+1, 20        ; THE RESONANCE OF THE BALLOON
ipure     table     p7*4+2, 20        ; HOW MUCH OF A WHISTLE IT IS
ktime     linseg    0, p3, 1
kfast     =         iclick*i(gkcroak)/55*(1+i(gkrise)*ktime)*p5
aclick    mpulse    1, 1/kfast
aclick    butterlp  aclick, 5000
kfor      =         ifor*p5*(1+.25*i(gkrise)*ktime)/i(gksize)
a1        reson     aclick, kfor, 70+kfor*.08, 1
a2        reson     aclick, kfor*2.3, 160, 1
a3        poscil    ipure*.4, kfor
aenv      linseg    0, .015, 1, p3-.055, .8, .04, 0
aout      =         ((a1*26+a2*12)*(1-ipure)+a3)*aenv*p4
aout      dcblock2  aout
gaL       =         gaL+aout*sqrt(1-p6)
gaR       =         gaR+aout*sqrt(p6)
          endin

; A FROG THAT WAITS FOR ITS TURN
          opcode    Caller, 0, kkii
klev, ksize, iseat, iwait xin
kwait     init      iwait
kwait     =         kwait-ksmps/sr
          if        kwait <= 0 then
kv        random    .6, 1
ksz       random    .97, 1.03
klen      =         gklength*(gkkind == 3 ? 6 : 1)
          event     "i", 10, 0, klen*.6, klev*kv, ksize*ksz*.88, iseat, gkkind
          if        gkkind < 2 then
          event     "i", 10, klen*.75, klen*.55, klev*kv, ksize*ksz*1.08, iseat, gkkind
          endif
krest     random    .6, 1.7
kwait     =         krest/gkrate+klen
          endif
          endop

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
isize     =         icps/261.626
          Caller    iamp, isize, .5, 0
          Caller    iamp*.7*gkansw, isize*1.12, .12, .55
          Caller    iamp*.55*gkansw, isize*.9, .88, .9
          Caller    iamp*.4*gkansw, isize*1.25, .3, 1.5
ablub     dust      1, 4*gkwat+.001
abub      reson     ablub, randomh:k(400, 1300, 5), 25, 1
kenv      madsr     .01, .1, 1, .1
gaL       =         gaL+abub*14*gkwat*kenv*iamp
gaR       =         gaR+abub*14*gkwat*kenv*iamp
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
kcroak    Control   "croak", 4
gkcroak   =         10*20^kcroak
krise     Control   "rise", 5
gkrise    =         krise*2
ksize     Control   "size", 6
gksize    =         0.4+ksize*2.1
klength   Control   "length", 7
gklength  =         0.05*30^klength
krate     Control   "rate", 8
gkrate    =         0.1*30^krate
kansw     Control   "answ", 9
gkansw    =         kansw
kwat      Control   "wat", 10
gkwat     =         kwat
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
