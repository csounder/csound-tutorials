<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
; water-4.csd: Outside
; Step 4 of 4: Build a brook and the rain. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; THE FIRST VALUES OF THE CONTROLS, AND THEIR CC NUMBERS
          chnset    0.7, "volume"
          chnset    1, "cc_volume"
          chnset    0, "kind"
          chnset    21, "cc_kind"
          chnset    0.731, "flow"
          chnset    22, "cc_flow"
          chnset    0.259, "size"
          chnset    23, "cc_size"
          chnset    0.4, "rise"
          chnset    24, "cc_rise"
          chnset    0.259, "ring"
          chnset    25, "cc_ring"
          chnset    0.3, "hiss"
          chnset    26, "cc_hiss"
          chnset    0.5, "drift"
          chnset    27, "cc_drift"
          chnset    0.54, "rel"
          chnset    28, "cc_rel"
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
iflow     chnget    "flow"
gkflow    init      0.5*400^iflow
isize     chnget    "size"
gksize    init      0.3+isize*2.7
irise     chnget    "rise"
gkrise    init      irise
iring     chnget    "ring"
gkring    init      0.3+iring*2.7
ihiss     chnget    "hiss"
gkhiss    init      ihiss
idrift    chnget    "drift"
gkdrift   init      idrift
irel      chnget    "rel"
gkrel     init      0.05*100^irel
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

; ONE BUBBLE. P4 LEVEL, P5 FREQUENCY, P6 PLACE, P7 RISE
          instr     10
aenv      expon     1, p3, .001
kf        linseg    p5, p3, p5*(1+p7) ; IT COMES CLOSER TO THE SURFACE, AND THE PITCH RISES
aatt      linseg    0, .0015, 1, 1, 1
aout      poscil    aenv*aatt*p4, kf
gaL       =         gaL+aout*sqrt(1-p6)
gaR       =         gaR+aout*sqrt(p6)
          endin

; MANY BUBBLES AT RANDOM TIMES
          opcode    Bubbles, 0, kkkk
krate, klev, ksize, kspread xin
kwait     init      0
kwait     =         kwait-ksmps/sr
          if        kwait <= 0 then
ku        random    .0001, 1
kwait     =         -log(ku)/krate    ; THE PAUSES OF ANYTHING THAT HAPPENS BY CHANCE
ks        random    -1, 1
ksz       =         ksize*powoftwo(ks*kspread)
kv        random    .2, 1
kpan      random    .05, .95
          event     "i", 10, 0, .05*ksz*gkring, klev*kv*kv*sqrt(ksz), 1300/ksz, kpan, gkrise
          endif
          endop

; THE RAIN, AND WHAT IT FALLS ON
          opcode    Rain, a, k
kenv      xin
kmany     =         gkflow*8
adrop     dust      1, kmany
anoi      rand      1, 2
apatt     follow2   adrop, .0005, .006
apatt     =         apatt*anoi
          if        gkkind == 1 then  ; LEAVES: SOFT, WITH LITTLE CLICKS
aout      butterbp  apatt, 3200, 3500
aout      =         aout*1.2
          elseif    gkkind == 2 then  ; A TIN ROOF: EVERY DROP RINGS
a1        reson     adrop, 820, 18, 1
a2        reson     adrop, 1370, 22, 1
a3        reson     adrop, 2210, 30, 1
ah        butterhp  apatt, 2000
aout      =         (a1+a2+a3*.7)*9+ah*.5
          else                        ; A LAKE: A SOFT CARPET
aout      butterbp  apatt, 1500, 1800
aout      =         aout*.9
          endif
abed      butterhp  anoi, 3500
aout      =         (aout+abed*gkhiss*.09*sqrt(gkflow/40))*kenv
          xout      aout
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
kflow     jspline   gkdrift*.7, .2, .9
kenv      madsr     .3, .1, 1, i(gkrel)
ksz       =         gksize*261.626/kcps
          if        gkkind == 0 then
          Bubbles   gkflow*(1+kflow)+.1, iamp*.4*kenv, ksz, 1.1
          elseif    gkkind == 3 then  ; ONLY SOME DROPS MAKE A BUBBLE IN THE LAKE
          Bubbles   gkflow*.7+.1, iamp*.22*kenv, ksz*.6, .5
          elseif    gkkind == 4 then
          Bubbles   gkflow*.03+.1, iamp*.8*kenv, ksz*1.4, .15
          endif
arain     =         0
          if        gkkind > 0 && gkkind < 4 then
arain     Rain      kenv*(1+kflow*.4)
          endif
abrook    pinker
abrook    butterbp  abrook, 700, 900
abrook    =         abrook*gkhiss*.25*kenv*(gkkind == 0 ? 1 : 0)
aran2     =         0
          if        gkkind > 0 && gkkind < 4 then
aran2     Rain      kenv*(1-kflow*.4)
          endif
gaL       =         gaL+arain+abrook*iamp
gaR       =         gaR+aran2+abrook*iamp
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
kflow     Control   "flow", 4
gkflow    =         0.5*400^kflow
ksize     Control   "size", 5
gksize    =         0.3+ksize*2.7
krise     Control   "rise", 6
gkrise    =         krise
kring     Control   "ring", 7
gkring    =         0.3+kring*2.7
khiss     Control   "hiss", 8
gkhiss    =         khiss
kdrift    Control   "drift", 9
gkdrift   =         kdrift
krel      Control   "rel", 10
gkrel     =         0.05*100^krel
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
