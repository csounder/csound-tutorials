<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
; whales-4.csd: The song
; Step 4 of 4: Build a whale. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; THE FIRST VALUES OF THE CONTROLS, AND THEIR CC NUMBERS
          chnset    0.7, "volume"
          chnset    1, "cc_volume"
          chnset    0.618, "from"
          chnset    21, "cc_from"
          chnset    0.426, "to"
          chnset    22, "cc_to"
          chnset    0.62, "time"
          chnset    23, "cc_time"
          chnset    0.5, "moan"
          chnset    24, "cc_moan"
          chnset    0.25, "rough"
          chnset    25, "cc_rough"
          chnset    0, "click"
          chnset    26, "cc_click"
          chnset    0.486, "crate"
          chnset    27, "cc_crate"
          chnset    0, "self"
          chnset    28, "cc_self"
          chnset    0.5, "deep"
          chnset    14, "cc_deep"
          chnset    0.6, "room"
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
ifrom     chnget    "from"
gkfrom    init      60*15^ifrom
ito       chnget    "to"
gkto      init      60*15^ito
itime     chnget    "time"
gktime    init      0.5*18^itime
imoan     chnget    "moan"
gkmoan    init      imoan
irough    chnget    "rough"
gkrough   init      irough
iclick    chnget    "click"
gkclick   init      iclick
icrate    chnget    "crate"
gkcrate   init      2*40^icrate
iself     chnget    "self"
gkself    init      int(iself*1+.5)
ideep     chnget    "deep"
gkdeep    init      ideep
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

; A WHALE. P4 LEVEL, P5 TRANSPOSITION, P6 FROM, P7 TO, P8 PLACE
          instr     10
kgl       transeg   p6, p3*.35, 2, p6+(p7-p6)*.3, p3*.65, -2, p7
kwob      jspline   .02+gkmoan*.05, .4, 3
kfrq      =         kgl*p5*(1+kwob)
kmo       =         1+gkmoan*.5*jspline:k(1, .3, 1.5)
aph       phasor    kfrq
asin      =         sin(aph*6.28318)
asat      =         tanh(asin*(1+gkrough*7)+.3*gkrough) ; THE HARMONICS OF A LARGE BODY
apls      poscil    gkrough*.5, 23
a1        =         asat*(1-gkrough*.4+apls)
a2        reson     a1, 420*kmo, 160, 1
a3        reson     a1, 900*kmo, 220, 1
asong     =         a1*.35+a2*1.1+a3*.7
aenv      linseg    0, p3*.2, 1, p3*.45, .8, p3*.35, 0
aclk      mpulse    gkclick, 1/(gkcrate*(1+.4*jspline:k(1, .2, 1)))
aclk      reson     aclk, 1900, 500, 1
aout      =         (asong+aclk*6)*aenv*p4*.8
aout      dcblock2  aout
gaL       =         gaL+aout*sqrt(1-p8)
gaR       =         gaR+aout*sqrt(p8)
          endin

; WATER
          opcode    Ocean, aa, aa
aiL, aiR  xin
aL        butterlp  aiL, 9000*(.12^gkdeep)
aR        butterlp  aiR, 9000*(.12^gkdeep)
aeL       vdelay3   aR, 730, 2000     ; THE SURFACE AND THE BOTTOM SEND IT BACK
aeR       vdelay3   aL, 910, 2000
arL, arR  reverbsc  aL+aeL*.5, aR+aeR*.5, .955, 2600
aoL       =         aL+arL*gkroom
aoR       =         aR+arR*gkroom
          xout      aoL, aoR
          endop

          instr     1                 ; ONE NOTE OF THE KEYBOARD
icps      cpsmidi
iamp      ampmidi   .5
kbend     pchbend                     ; FROM -1 TO 1
kcps      =         icps*semitone(kbend*2) ; TWO SEMITONES UP OR DOWN
irel      =         icps/261.626
          event_i   "i", 10, 0, i(gktime), iamp, irel, i(gkfrom), i(gkto), .5
kwait     init      i(gktime)*1.3
kwait     =         kwait-ksmps/sr
kn        init      0
k1        init      i(gkfrom)
k2        init      i(gkto)
          if        gkself == 1 && kwait <= 0 then
kn        =         kn+1
          if        kn%4 == 0 then    ; A NEW THEME
kr1       random    -1.2, 1
kr2       random    -1.2, 1
k1        =         gkfrom*powoftwo(kr1)
k2        =         gkto*powoftwo(kr2)
          endif
kv        random    .93, 1.07
kl        random    .6, 1.4
kfar      =         (kn%4 == 3 ? 1 : 0)
          event     "i", 10, 0, gktime*kl, iamp*(1-kfar*.75), irel*kv*(1-kfar*.2), k1, k2, .5+kfar*.45
krest     random    .3, 1.5
kwait     =         gktime*kl+krest
          endif
          endin

          instr     90                ; READS THE MIDI CONTROLLERS
kstatus, kchan, kdata1, kdata2 midiin
gknewcc   =         (kstatus == 176 ? 1 : 0)
gkcc      =         kdata1
gkccval   =         kdata2
kvolume   Control   "volume", 2
gkvolume  =         kvolume
kfrom     Control   "from", 3
gkfrom    =         60*15^kfrom
kto       Control   "to", 4
gkto      =         60*15^kto
ktime     Control   "time", 5
gktime    =         0.5*18^ktime
kmoan     Control   "moan", 6
gkmoan    =         kmoan
krough    Control   "rough", 7
gkrough   =         krough
kclick    Control   "click", 8
gkclick   =         kclick
kcrate    Control   "crate", 9
gkcrate   =         2*40^kcrate
kself     Control   "self", 10
gkself    =         int(kself*1+.5)
kdeep     Control   "deep", 11
gkdeep    =         kdeep
kroom     Control   "room", 12
gkroom    =         kroom
          endin

          instr     95                ; THE OUTPUT FOR ALL NOTES TOGETHER
aL        =         gaL*gkvolume*gkvolume*2
aR        =         gaR*gkvolume*gkvolume*2
aL, aR    Ocean     aL, aR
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
